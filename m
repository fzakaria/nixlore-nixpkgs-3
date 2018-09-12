From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: add $dev output
Date: Wed, 12 Sep 2018 10:08:52 +0000
Message-ID: <46558.rc216972067@nixpkgs.nixlore.dev>
In-Reply-To: <46558.patch.7e5434a4ebdc@nixpkgs.nixlore.dev>
References: <46558@nixpkgs.nixlore.dev> <46558.patch.7e5434a4ebdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46558#discussion_r216972067
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
> @@ -16,14 +16,16 @@ stdenv.mkDerivation rec {
> [...]
>      "DESTDIR="
>      "LIBDIR=$(out)/lib"
>      "SBINDIR=$(out)/sbin"
>      "MANDIR=$(out)/share/man"
>      "BASH_COMPDIR=$(out)/share/bash-completion/completions"
>      "DOCDIR=$(TMPDIR)/share/doc/${name}" # Don't install docs
> -    "HDRDIR=$(TMPDIR)/include/iproute2" # Don't install headers
> +    "HDRDIR=$(dev)/include/iproute2" # Don't install headers

nitpick: the comment "don't install headers" doesn't really fit anymore :smile:
