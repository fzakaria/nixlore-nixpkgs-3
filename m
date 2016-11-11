From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subsurface init at 4.5.6 and dependencies (libdivecomputer, libmarble-ssrf, libgit2 @ 0.23.2)
Date: Fri, 11 Nov 2016 14:25:38 +0000
Message-ID: <20311.rc87595031@nixpkgs.nixlore.dev>
In-Reply-To: <20311.rc87488259@nixpkgs.nixlore.dev>
References: <20311@nixpkgs.nixlore.dev> <20311.rc87488259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20311#discussion_r87595031
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7029,6 +7039,7 @@ in
>    );
>  
>    libgit2_0_21 = callPackage ../development/libraries/git2/0.21.nix { };

I did not touch this since I only wanted subsurface related commits in this PR.
But in general, `libgit` had a lot of breaking API changes in the past. I had to use 0.23.x for that reason. 

Example (search 'git_merge_tree_flag_t'): https://github.com/libgit2/libgit2/releases/tag/v0.24.0
