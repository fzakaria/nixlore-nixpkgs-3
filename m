From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Thu, 18 May 2017 17:31:41 +0000
Message-ID: <25898.rc117307570@nixpkgs.nixlore.dev>
In-Reply-To: <25898.patch.6a883f82ce90@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev> <25898.patch.6a883f82ce90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#discussion_r117307570
X-GitHub-Login: FRidh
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

This is going to cause trouble. What will happen is that all the `propagatedBuildInputs` of `openstackclient` will also be added to the `PYTHONPATH` of this package. Is your intention that it should have `openstackclient` on `PATH`?
