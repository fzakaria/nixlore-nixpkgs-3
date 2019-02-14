From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve perl shebang lines by switching to `use lib ...;`
Date: Thu, 14 Feb 2019 21:35:50 +0000
Message-ID: <55786.rc257022051@nixpkgs.nixlore.dev>
In-Reply-To: <55786.patch.313a50d7c008@nixpkgs.nixlore.dev>
References: <55786@nixpkgs.nixlore.dev> <55786.patch.313a50d7c008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55786#discussion_r257022051
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
> @@ -17,7 +19,14 @@ preConfigure() {
>              first=$(dd if="$fn" count=2 bs=1 2> /dev/null)
>              if test "$first" = "#!"; then
>                  echo "patching $fn..."
> -                sed -i "$fn" -e "s|^#\!\(.*[ /]perl.*\)$|#\!\1$perlFlags|"
> +                # TODO, handle this better?
> +                # `perl5.28.1-Test-Simple-1.302141` bakes line numbers into the expected errors in tests
> +                # inserting a "use lib ...;\n" into the file offsets everything and makes the tests fail
> +                if [[ "$name" == *"Test-Simpl"* ]]; then

we're going to have to fix TestSimple before merging this :)
