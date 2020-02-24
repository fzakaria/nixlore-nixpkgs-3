From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Mon, 24 Feb 2020 17:30:14 +0000
Message-ID: <80913.rc383407626@nixpkgs.nixlore.dev>
In-Reply-To: <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383407626
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  outputs = [ "out" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A bitmap programming font optimized for coziness.";
> +    homepage = "https://github.com/slavfox/cozette";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ brettlyons ];

Just to ensure my edit above didn't get lost to the void:

You should add yourself to the `maintainers` list in the same commit you init the package, and adding yourself to the `maintainers` file should its own commit, touching only that file (just to make it easier to `git blame`), with a message of `maintainers: add brettlyons` (because "myself" doesn't mean anything to anybody but you).
