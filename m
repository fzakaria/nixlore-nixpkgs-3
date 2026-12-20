From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 16:30:25 +0000
Message-ID: <603760.rc4993915697@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4993915697
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220163025.0A2rrLJd3qHgRAmrch2A0n-_tfQlWDCeVL1bmlyKYiM@z>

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

Why absence of the archive do not lead to a louder error?
