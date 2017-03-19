From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cleanup maintainer script gnome.sh
Date: Sun, 19 Mar 2017 14:04:53 +0000
Message-ID: <23750.rc106807323@nixpkgs.nixlore.dev>
In-Reply-To: <23750.rc106787720@nixpkgs.nixlore.dev>
References: <23750@nixpkgs.nixlore.dev> <23750.rc106787720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23750#discussion_r106807323
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/gnome.sh b/maintainers/scripts/gnome.sh
> @@ -170,23 +170,23 @@ if [ "$action" == "update-all" ]; then
> [...]
> -  if [ "$action" == "show" ]; then
> -    show_project $project $majorVersion
> -  elif [ "$action" == "update" ]; then
> -    update_project $project $majorVersion
> +  if [ "$action" = show ]; then
> +    show_project "$project" "$majorVersion"
> +  elif [ "$action" = update ]; then
> +    update_project "$project" "$majorVersion"

Indeed, this allows a project to be of the form 'my helloworld project', exactly as intended.
