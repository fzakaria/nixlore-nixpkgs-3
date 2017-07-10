From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: add missing deps for filter-branch etc
Date: Mon, 10 Jul 2017 21:18:53 +0000
Message-ID: <27221.rc126539819@nixpkgs.nixlore.dev>
In-Reply-To: <27221.patch.10ff8437d7db@nixpkgs.nixlore.dev>
References: <27221@nixpkgs.nixlore.dev> <27221.patch.10ff8437d7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27221#discussion_r126539819
X-GitHub-Login: copumpkin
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

Odd indentation here. Is there a reason for that?
