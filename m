From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Tue, 09 May 2023 08:47:52 +0000
Message-ID: <80142.c1539708264@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-1539708264
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps to others, I use following command for deployment using no-standard SSH port:
```
NIX_SSHOPTS="-p <SSH-PORT>" nixos-rebuild switch --use-remote-sudo --fast --flake .#<HOST-NAME> --target-host <USER>@<HOST>
```
`<USER>` must exist in `nix.settings.trusted-users = [ <USER> <@GROUP> ];` on target host.

Using NixOS 22.11
