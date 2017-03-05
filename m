From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quote paths in makeWrapper
Date: Sun, 05 Mar 2017 17:48:30 +0000
Message-ID: <23511.rc104318838@nixpkgs.nixlore.dev>
In-Reply-To: <23511.patch.47af8cee5192@nixpkgs.nixlore.dev>
References: <23511@nixpkgs.nixlore.dev> <23511.patch.47af8cee5192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23511#discussion_r104318838
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -129,6 +129,6 @@ filterExisting() {
>  wrapProgram() {
>      local prog="$1"
>      local hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
> -    mv $prog $hidden
> -    makeWrapper $hidden $prog --argv0 '"$0"' "$@"
> +    mv "$prog" "$hidden"
> +    makeWrapper "$hidden" "$prog" --argv0 '$0' "$@"

Why remove the `""` around `$0` here? Doesn’t that change the expansion in some cases?
