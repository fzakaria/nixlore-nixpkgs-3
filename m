From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Mon, 24 Feb 2020 17:01:03 +0000
Message-ID: <80913.rc383391461@nixpkgs.nixlore.dev>
In-Reply-To: <80913.rc383048989@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.rc383048989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383391461
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A bitmap programming font optimized for coziness.";
> +    homepage = "https://github.com/slavfox/cozette";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ];

Just a slight nitpick: commit title for adding a maintainer should start with `maintainers:`, since that's the file being modified, not the module you're becoming the maintainer for ;)

EDIT: So adding yourself to the maintainers file should be its own commit and not touch any other file, and the actual init commit for Cozette should have your name in the array, and not have it added to the array by the `maintainers` commit
