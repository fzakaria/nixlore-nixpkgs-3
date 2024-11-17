From: "ggian00" <ggian00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Toggling PasswordAuthentication via Match config doesn't work.
Date: Sun, 17 Nov 2024 19:24:17 +0000
Message-ID: <12867.c2481439345@nixpkgs.nixlore.dev>
In-Reply-To: <12867@nixpkgs.nixlore.dev>
References: <12867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12867#issuecomment-2481439345
X-GitHub-Login: ggian00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS disables `unixAuth` in pam for ssh when `passwordAuthentication = false`. That's why you can't login when enabling `PasswordAuthentication` inside a `Match` block. 

The solution for now is to force enable it:
```
{ config, pkgs, lib, ... }

{
  # ...
  security.pam.services.sshd.unixAuth = lib.mkForce true;
  # ...
}
```

Ideally, the SSH wiki should be updated with this notice or a special option to be added in the configuration for this use case.

The culprit:
https://github.com/NixOS/nixpkgs/blob/a41e0a31092d0df083fa8a1f61ceba969e3c12cb/nixos/modules/services/networking/ssh/sshd.nix#L648-L655

Inspired by:
- https://github.com/NixOS/nixpkgs/issues/119710
- https://github.com/NixOS/nixpkgs/pull/289363
