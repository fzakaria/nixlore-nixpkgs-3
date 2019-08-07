From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Wed, 07 Aug 2019 15:01:18 +0000
Message-ID: <65247.rc311603714@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.ded7ec067fa4@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.ded7ec067fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r311603714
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

Is that a debugging leftover?
