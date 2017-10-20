From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 2.0 -> 2.12.1
Date: Fri, 20 Oct 2017 15:58:07 +0000
Message-ID: <30408.rc146002142@nixpkgs.nixlore.dev>
In-Reply-To: <30408.patch.750f006ca7ee@nixpkgs.nixlore.dev>
References: <30408@nixpkgs.nixlore.dev> <30408.patch.750f006ca7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30408#discussion_r146002142
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -1,27 +1,27 @@
> [...]
>      chmod +w ./scripts/gen-offsets.sh
>      substituteInPlace ./scripts/gen-offsets.sh --replace hexdump ${utillinux}/bin/hexdump
>      substituteInPlace ./Documentation/Makefile --replace "2>/dev/null" ""
> -    substituteInPlace ./Documentation/Makefile --replace "--skip-validation" "--skip-validation -x ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
> +    substituteInPlace ./Documentation/Makefile --replace "-m custom.xsl" "-m custom.xsl --skip-validation -x ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
>      substituteInPlace ./criu/Makefile --replace "-I/usr/include/libnl3" "-I${libnl.dev}/include/libnl3"
> -    substituteInPlace ./Makefile --replace "tar-name := $(shell git tag -l v$(CRIU_VERSION))" "tar-name = 2.0" # --replace "-Werror" ""
> +    substituteInPlace ./Makefile --replace "head-name := \$(shell git tag -l v\$(CRIU_VERSION))" "head-name = ${version}.0" # --replace "-Werror" ""

I wonder, why not hard-code this to `${version}` instead?
