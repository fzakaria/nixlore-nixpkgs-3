From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Fri, 03 Apr 2020 15:57:54 +0000
Message-ID: <84008.rc403105656@nixpkgs.nixlore.dev>
In-Reply-To: <84008.rc402582345@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev> <84008.rc402582345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#discussion_r403105656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -25,15 +26,20 @@ stdenv.mkDerivation rec {
> [...]
> +    gnupg                     # undefined dependencies
>      xapian gmime talloc zlib  # dependencies described in INSTALL
> -    doxygen perl  # (optional) api docs
> -    pythonPackages.sphinx pythonPackages.python  # (optional) documentation -> doc/INSTALL
> -    bash-completion  # (optional) dependency to install bash completion
> -    emacs  # (optional) to byte compile emacs code, also needed for tests
> -    ruby  # (optional) ruby bindings
> +    bash-completion           # (optional) dependency to install bash completion

Meh, I quickly tried by cross-compiling neomutt to aarch64, but this failed, as `talloc` required for `notmuch` currently fails to cross-compile.

I assume this is fine, we can always fix it up later.
