From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Wed, 07 Aug 2019 15:02:32 +0000
Message-ID: <65247.rc311604378@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.ded7ec067fa4@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.ded7ec067fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r311604378
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
> @@ -32,8 +32,9 @@ def generate_sources(release, assets):
>          if asset["openjdk_impl"] not in impls: continue
>          if asset["heap_size"] != "normal": continue
>          if asset["architecture"] not in arch_to_nixos: continue
> +        print(asset)
>  
> -        version, build = RE_RELEASE_NAME.match(asset["release_name"]).groups()
> +        version, build = asset["version_data"]["semver"].split("+")

I'd keep the comment mentioning "jdk-11.0.1+13" as an example name, makes it easier to understand what is going on here.
