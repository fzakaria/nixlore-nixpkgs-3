From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:14:52 +0000
Message-ID: <603760.rc5022575498@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993915697@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993915697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5022575498
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
> @@ -28,17 +46,49 @@
> [...]
> +                  dest: _:
> +                  let
> +                    archive = archivePath dest;
> +                    target = targetPath dest;
> +                  in
> +                  # bash
> +                  ''
> +                    if [ -e ${lib.escapeShellArg archive} ]; then

I think having a new implementation allow us to be more correct and robust than the previous impl, so I would recommend doing as much as reasonable things we can, here it is one.
