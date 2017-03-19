From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cleanup maintainer script gnome.sh
Date: Sun, 19 Mar 2017 19:35:37 +0000
Message-ID: <23750.rc106816055@nixpkgs.nixlore.dev>
In-Reply-To: <23750.rc106787708@nixpkgs.nixlore.dev>
References: <23750@nixpkgs.nixlore.dev> <23750.rc106787708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23750#discussion_r106816055
X-GitHub-Login: butterflya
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

You meant everywhere instead of anywhere? It's your opinion that this is bad style. All you need to do is understand the rules. If the style is that correctness is the most important quality combined with a minimum number of characters under the condition that variables can contain spaces (the general rule is more complicated), then my style (which happens to coincide with the style of experts) is the one to follow. 

In the past few years some silly megacorporations have written style guides, which contradict this style in order to save a few dollars on staffing costs (because ignorant people are cheaper). In many cases the style guides have been written by people who themselves don't know what they are doing. I'd prefer it if we did not have people touching code who have to be explained this. 

To be honest, I think it's a bit silly to waste my time on even explaining this stuff. My version is more correct that the original version. Why don't you just merge the commit instead of starting a non-productive discussion?
