From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: add missing deps for filter-branch etc
Date: Tue, 11 Jul 2017 10:25:01 +0000
Message-ID: <27221.rc126650951@nixpkgs.nixlore.dev>
In-Reply-To: <27221.rc126539819@nixpkgs.nixlore.dev>
References: <27221@nixpkgs.nixlore.dev> <27221.rc126539819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27221#discussion_r126650951
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -104,11 +105,14 @@ stdenv.mkDerivation {
> [...]
> -      # in the patterns is important.
> -      sed -i -e 's|	perl -ne|	${perl}/bin/perl -ne|g' \
> -             -e 's|	perl -e|	${perl}/bin/perl -e|g' \
> -             $out/libexec/git-core/{git-am,git-submodule}
> +      # Fix references to the perl, sed, awk and various coreutil binaries used by
> +      # shell scripts that git calls (e.g. filter-branch)
> +      perl -0777 -i -pe \
> +"BEGIN{@a=('${perl}/bin/perl', '${gnugrep}/bin/grep', '${gnused}/bin/sed', '${gawk}/bin/awk',"\

@aschmolck nix strips the prefix on multi-line strings.

I pushed a change to make it a bit more readable in c6322fa. Needs testing
