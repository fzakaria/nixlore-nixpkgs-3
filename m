From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Tue, 03 Nov 2026 17:51:54 +0000
Message-ID: <565511.rc4458463985@nixpkgs.nixlore.dev>
In-Reply-To: <565511.patch.2d2bc0195d42@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev> <565511.patch.2d2bc0195d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#discussion_r4458463985
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103175154.Lrvvij8aTUIsXQn-3me-ZxsNczwfsjHn7c2CMR8zOyk@z>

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

This is a little bit hard measure as it turns off the internationalization for the bash completely on darwin. What I would suggest instead is to put here autotools cache variables, that just disable the CoreFoundation usage but leave the gettext on, like this:
```
++ lib.optionals stdenv.hostPlatform.isDarwin [
    "gt_cv_func_CFLocaleCopyPreferredLanguages=no"
    "gt_cv_func_CFPreferencesCopyAppValue=no"
]
```
