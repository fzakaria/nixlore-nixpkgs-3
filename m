From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *-wrapper; Switch from `infixSalt` to `suffixSalt`
Date: Mon, 11 May 2020 01:54:33 +0000
Message-ID: <86166.c626430710@nixpkgs.nixlore.dev>
In-Reply-To: <86166@nixpkgs.nixlore.dev>
References: <86166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86166#issuecomment-626430710
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK Linux stdenv builds, but on Darwin building Perl package `Locale-gettext` fails with:
```
t/bind.t ....... Can't load '/private/tmp/nix-build-perl5.30.2-gettext-1.07.drv-1/Locale-gettext-1.07/blib/arch/auto/Locale/gettext/gettext.bundle' for module Locale::gettext: dlopen(/private/tmp/nix-build-perl5.30.2-gettext-1.07.drv-1/Locale-gettext-1.07/blib/arch/auto/Locale/gettext/gettext.bundle, 2): Symbol not found: _libintl_bind_textdomain_codeset
  Referenced from: /private/tmp/nix-build-perl5.30.2-gettext-1.07.drv-1/Locale-gettext-1.07/blib/arch/auto/Locale/gettext/gettext.bundle
  Expected in: flat namespace
 in /private/tmp/nix-build-perl5.30.2-gettext-1.07.drv-1/Locale-gettext-1.07/blib/arch/auto/Locale/gettext/gettext.bundle at /nix/store/qjr1xvby7aa4mvy4vqr1lyr8hiwy41b6-perl-5.30.2/lib/perl5/5.30.2/darwin-thread-multi-2level/DynaLoader.pm line 197.
 at t/bind.t line 6.
```
