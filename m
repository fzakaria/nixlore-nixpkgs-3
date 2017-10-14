From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: minor cleanup changes
Date: Sat, 14 Oct 2017 16:33:40 +0000
Message-ID: <30401.rc144697725@nixpkgs.nixlore.dev>
In-Reply-To: <30401.rc144690130@nixpkgs.nixlore.dev>
References: <30401@nixpkgs.nixlore.dev> <30401.rc144690130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30401#discussion_r144697725
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -47,9 +51,9 @@ stdenv.mkDerivation rec {
>    # like pgpring, pgpewrap, ...
>    NIX_LDFLAGS = "-lidn";
>  
> -  configureScript = "./prepare";
> -
> -  enableParallelBuilding = true;
> +  postInstall = ''
> +    ln -s $out/bin/neomutt $out/bin/mutt

Archlinux now has a [package](https://www.archlinux.org/packages/community-testing/x86_64/neomutt/) in community-testing (before, only a PKGBUILD in AUR).
They also don't add a symlink or wrapper for `bin/mutt` there.

I'd agree a wrapper issuing a deprecation warning might be something useful for 17.09, but simply a symlink is not enough IMHO, as users don't know they need to upgrade to the new name.
