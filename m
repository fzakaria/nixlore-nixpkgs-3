From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Thu, 31 Jan 2019 05:52:16 +0000
Message-ID: <44047.rc252542590@nixpkgs.nixlore.dev>
In-Reply-To: <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev> <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#discussion_r252542590
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -62,3 +62,59 @@ postPatchMkspecs() {
>  if [ -z "$dontPatchMkspecs" ]; then
>      postPhases="${postPhases}${postPhases:+ }postPatchMkspecs"
>  fi
> +
> +_Qt_sortless_uniq() {
> +	# `uniq`, but keeps initial order.
> +	# This is to remove risks of combinatorial explosion of plugin paths.
> +	cat -n | sort -uk2 | sort -nk1 | cut -f2-

Looks to exist at https://stackoverflow.com/a/20639730 - Stackoverflow links are sometimes worthwhile comments
