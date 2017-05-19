From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Fri, 19 May 2017 11:59:56 +0000
Message-ID: <25898.rc117464541@nixpkgs.nixlore.dev>
In-Reply-To: <25898.rc117307570@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev> <25898.rc117307570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#discussion_r117464541
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4453,7 +4453,7 @@ in {
>  
>      propagatedBuildInputs = with self; [
>        six keystoneclient prettytable oslo-utils oslo-i18n lxml httplib2 cliff
> -      dogpile_cache appdirs anyjson pbr openstackclient
> +      dogpile_cache appdirs anyjson pbr pkgs.openstackclient

`openstackclient` brings python modules that are required by `ironicclient`. So, it had to be in `propagatedBuildInputs`. But `ironicclient` is currently broken because `cliff` is. I will simply mark ironicclient as broken and explain why in a commen.

In fact, `ironicclient` should be removed and added to the `openstaclient` one... but I personally really don't need it.
