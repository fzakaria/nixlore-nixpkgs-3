From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.16.1 -> 2.22.1
Date: Thu, 29 Jun 2017 00:09:59 +0000
Message-ID: <26929.rc124686707@nixpkgs.nixlore.dev>
In-Reply-To: <26929.rc124679255@nixpkgs.nixlore.dev>
References: <26929@nixpkgs.nixlore.dev> <26929.rc124679255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26929#discussion_r124686707
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
> @@ -1,18 +1,19 @@
> [...]
>    # not using fetchFromGitHub because of changelog being built with git log
>    src = fetchgit {
>      url = "https://github.com/trapexit/mergerfs";
>      rev = "refs/tags/${version}";
> -    sha256 = "12fqgk54fnnibqiq82p4g2k6qnw3iy6dd64csmlf73yi67za5iwf";
> +    sha256 = "1rw9jxzryn687ivfis44aaflqhk77arm71q8hzlrs8lnjk83fn20";
>      deepClone = true;
> +    leaveDotGit = true;

In fetchgit `leaveDotGit` is implied by `deepClone` anyway. I've added this line to remind me to set this flag when using `nix-prefetch-git` which does not behave the same way.

The different sha256 are probably because I was using `nix-prefetch-git` from 17.03. I've updated the hash using the latest unstable.
