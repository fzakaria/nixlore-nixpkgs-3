From: "ggian00" <ggian00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS sshd_config and/or PAM(?) breaks this config
Date: Sun, 17 Nov 2024 19:29:51 +0000
Message-ID: <18503.c2481455968@nixpkgs.nixlore.dev>
In-Reply-To: <18503@nixpkgs.nixlore.dev>
References: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503#issuecomment-2481455968
X-GitHub-Login: ggian00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS disables `unixAuth` in pam for ssh when `passwordAuthentication = false`.

Just force enable it with:
```
{ config, pkgs, lib, ... }

{
  # ...
  security.pam.services.sshd.unixAuth = lib.mkForce true;
}
```

More info: https://github.com/NixOS/nixpkgs/issues/12867#issuecomment-2481439345
