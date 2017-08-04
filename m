From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Fri, 04 Aug 2017 00:11:49 +0000
Message-ID: <27672.rc131288223@nixpkgs.nixlore.dev>
In-Reply-To: <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r131288223
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -1,7 +1,13 @@
> [...]
> +set -e -o pipefail
> +shopt -s nullglob
> +
>  path_backup="$PATH"
> -if [ -n "@coreutils_bin@" ]; then
> -  PATH="@coreutils_bin@/bin:@gnugrep_bin@/bin"
> +
> +# phase separation makes this look useless

can you add some more info to this comment as to what it means, for future archeologists?
