From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 18:34:05 +0000
Message-ID: <603760.rc4994410680@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993915697@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993915697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4994410680
X-GitHub-Login: Naxdy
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

The idea was to maintain similar behavior as the previous implementation, which just does a `find` over `/.initrd-secrets` and therefore also doesn't fail on missing secrets. I don't have an opinion either way tho, failing is also fine for me.
