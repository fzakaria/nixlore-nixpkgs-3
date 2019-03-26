From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add suspend-then-hibernate
Date: Tue, 26 Mar 2019 23:32:05 +0000
Message-ID: <58404.c476894705@nixpkgs.nixlore.dev>
In-Reply-To: <58404@nixpkgs.nixlore.dev>
References: <58404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58404#issuecomment-476894705
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My another objection is that `services.sleep.hibernateDelaySec` seems to be in wrong place, and has wrong namespace. Maybe something like `powerManagement.suspendHibernateDelaySec` (how to shorten this name?)
```
  services.sleep.extraConfig = mkIf (config,powerManagement.suspendHibernateDelaySec != null) ''
    HibernateDelaySec=${toString config.powerManagement.suspendHibernateDelaySec}
  '';
```
The `services.sleep.extraConfig` seems to be in correct place.

I look forward for this PR, as I was once interested in this feature!
