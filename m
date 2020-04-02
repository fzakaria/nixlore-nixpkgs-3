From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Thu, 02 Apr 2020 20:11:17 +0000
Message-ID: <84008.rc402582345@nixpkgs.nixlore.dev>
In-Reply-To: <84008.patch.b6f6fd8d00cb@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev> <84008.patch.b6f6fd8d00cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#discussion_r402582345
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

Is  this invoked during build, or made a runtime reference? If the former is the case, it'd need to be in `nativeBuildInputs`.
