From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Wed, 04 Nov 2026 09:16:08 +0000
Message-ID: <565511.rc4465770685@nixpkgs.nixlore.dev>
In-Reply-To: <565511.rc4458463985@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev> <565511.rc4458463985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#discussion_r4465770685
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104091608.b8Ftv2XaLFmuAj-xT98wGOSQHFVdF3SzwsAMAZfAzQg@z>

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -128,6 +128,16 @@ lib.warnIf (withDocs != null)
> [...]
> +      # The bundled gettext overrides setlocale() on Darwin so that it consults
> +      # CFLocaleCopyPreferredLanguages, which links CoreFoundation into bash.
> +      # CoreFoundation is not fork-safe, so any `VAR=value cmd` temporary
> +      # assignment evaluated in a forked-but-not-exec'd subshell re-enters
> +      # setlocale() on teardown and faults inside CFPreferences. stdenv's
> +      # isELF/isMachO/isScript do exactly that (`LANG=C read ...`) from the
> +      # `find | while` loops that fixup hooks use, so builds segfault at random.
> +      "--disable-nls"

Good catch! I applied it!
