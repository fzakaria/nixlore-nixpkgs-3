From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Thu, 12 Oct 2017 13:35:25 +0000
Message-ID: <30289.c336139021@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-336139021
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, @NeQuissimus - enable and no live restore. Here is what I have approximately:

```nix
docker = {
  enable = true;
  enableOnBoot = true;
  liveRestore = false;
  logDriver = "json-file";
  listenOptions = [ "/var/run/docker.sock" "0.0.0.0:2375" ];
  extraOptions = ''
    --log-opt max-size=1M --log-opt max-file=1
  '';
};
```
