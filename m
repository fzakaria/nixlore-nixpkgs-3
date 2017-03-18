From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cleanup maintainer script gnome.sh
Date: Sat, 18 Mar 2017 18:26:01 +0000
Message-ID: <23750.rc106787708@nixpkgs.nixlore.dev>
In-Reply-To: <23750.patch.318189f26feb@nixpkgs.nixlore.dev>
References: <23750@nixpkgs.nixlore.dev> <23750.patch.318189f26feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23750#discussion_r106787708
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/gnome.sh b/maintainers/scripts/gnome.sh
> @@ -170,23 +170,23 @@ if [ "$action" == "update-all" ]; then
> [...]
> +      update_project "$project" "$majorVersion"
>        echo >&2
>      fi
>    done
>  else
> -  project="$2"
> -  majorVersion="$3"
> +  project=$2

This assumes that `$project` will be one shell word…
