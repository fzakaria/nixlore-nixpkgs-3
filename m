From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aenum: make tests pass
Date: Sun, 14 Jan 2018 19:56:58 +0000
Message-ID: <33805.rc161408157@nixpkgs.nixlore.dev>
In-Reply-To: <33805.rc161369525@nixpkgs.nixlore.dev>
References: <33805@nixpkgs.nixlore.dev> <33805.rc161369525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33805#discussion_r161408157
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aenum/default.nix b/pkgs/development/python-modules/aenum/default.nix
> @@ -10,12 +10,17 @@ buildPythonPackage rec {
> [...]
> -  # test_convert_value_lookup_priority (aenum.test.TestIntEnumConvert)
> +  # For Python 3, locale has to be set to en_US.UTF-8 for
> +  # tests to pass
> +  buildInputs = if isPy3k then [ glibcLocales ] else [];
> +
> +  checkPhase = ''
> +  runHook preCheck
> +  ${if isPy3k then "export LC_ALL=en_US.UTF-8" else ""}

Yeah, I get that. The reason to do it this way was to be more indicative of the fact that this tweak is ONLY necessary on Python 3 and avoid signalling that *maybe* Python 2 requires that, too.
