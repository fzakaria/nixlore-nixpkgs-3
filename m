From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-big-picture: init at 0.9.0
Date: Fri, 07 Jul 2017 13:49:01 +0000
Message-ID: <27206.rc126150764@nixpkgs.nixlore.dev>
In-Reply-To: <27206.patch.4ae629dd9191@nixpkgs.nixlore.dev>
References: <27206@nixpkgs.nixlore.dev> <27206.patch.4ae629dd9191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27206#discussion_r126150764
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +    src = fetchgit {
> +      url = "https://github.com/esc/${pname}.git";
> +      rev = "fbe3b9504e255da859067fd58e90d849d63e5381";
> +      sha256 = "1h283gzs4nx8lrarmr454zza52cilmnbdrqn1n33v3cn1rayl3c9";
> +    };
> +
> +  propagatedBuildInputs = [ git graphviz ];

You want these to be available during runtime, not propagate them to packages depending on this package.

You'll want to wrap binaries created by this package and put `git` and `graphviz` on `PATH`. Check `makeBinPath`.

(I think I know why you add them as `propagatedBuildInputs` because that's what we do with Python packages for run-time dependencies. Its not the same.)
