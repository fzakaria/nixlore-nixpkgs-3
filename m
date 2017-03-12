From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: install man-page
Date: Sun, 12 Mar 2017 23:02:35 +0000
Message-ID: <23694.rc105571812@nixpkgs.nixlore.dev>
In-Reply-To: <23694.rc105564359@nixpkgs.nixlore.dev>
References: <23694@nixpkgs.nixlore.dev> <23694.rc105564359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23694#discussion_r105571812
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -15,6 +15,11 @@ buildRustPackage rec {
>  
>    depsSha256 = "0q68qyl2h6i0qsz82z840myxlnjay8p1w5z7hfyr8fqp7wgwa9cx";
>  
> +  preFixup = ''
> +    mkdir -p "$out/man/man1"

I noted that the `fixup` phase ["moves the man/, doc/ and info/ subdirectories of $out to share/"][1], and assumed that meant that `$out/man` is where the system wants me to put man-pages.

[1]: <https://nixos.org/nixpkgs/manual/#ssec-fixup-phase>
