From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo-updater: init at 0.5
Date: Sun, 26 May 2019 03:21:44 +0000
Message-ID: <61266.rc287580454@nixpkgs.nixlore.dev>
In-Reply-To: <61266.patch.329731f231e1@nixpkgs.nixlore.dev>
References: <61266@nixpkgs.nixlore.dev> <61266.patch.329731f231e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61266#discussion_r287580454
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -756,6 +756,8 @@ in
>  
>    git-fire = callPackage ../tools/misc/git-fire { };
>  
> +  git-repo-updater = python37Packages.callPackage ../development/tools/git-repo-updater { };

```suggestion
  git-repo-updater = python3Packages.callPackage ../development/tools/git-repo-updater { };
```
Actually it's probably better to just say `python3Packages` because it works with all Python3 Versions. Otherwise we'd probably forget updating it when a new Python version comes out. `python3Packages` is `python37Packages` anyway.
