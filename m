From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes control-plane-online won't start... again
Date: Sun, 19 May 2019 01:10:12 +0000
Message-ID: <60687.c493718547@nixpkgs.nixlore.dev>
In-Reply-To: <60687@nixpkgs.nixlore.dev>
References: <60687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60687#issuecomment-493718547
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert put this in your module:
```
# Temporary off-nixpkgs tree fix, see
# https://github.com/NixOS/nixpkgs/issues/60687
systemd.services.kube-control-plane-online.preStart =
  let
    cfg = config.services.kubernetes;
  in lib.mkForce ''
    until curl -k -Ssf ${cfg.apiserverAddress}/healthz; do
      echo curl -k -Ssf ${cfg.apiserverAddress}/healthz: exit status $?
      sleep 3
    done
'';
```
