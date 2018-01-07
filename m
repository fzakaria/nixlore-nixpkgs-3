From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: use perl-cross to enable cross-compilation (native build unchanged)
Date: Sun, 07 Jan 2018 20:25:24 +0000
Message-ID: <33578.rc160059282@nixpkgs.nixlore.dev>
In-Reply-To: <33578@nixpkgs.nixlore.dev>
References: <33578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33578#discussion_r160059282
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl-cross/default.nix b/pkgs/development/interpreters/perl-cross/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    enableParallelBuilding = false;
> +
> +    passthru.libPrefix = "lib/perl5/site_perl";
> +
> +    meta = {
> +      homepage = https://arsv.github.io/perl-cross;
> +      description = "Cross-compilation standard implementation of the Perl 5 programmming language";

This makes it sound like a separate implementation of Perl. But it's only a configure script + Makefiles to be used with standard Perl.

How about this, taken from the their github page: "Configure and build perl with a cross-compiling toolchain".
