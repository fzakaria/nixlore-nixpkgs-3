From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-qt: wrap in separate derivation
Date: Sat, 05 Jan 2019 14:55:40 +0000
Message-ID: <53447.rc245479767@nixpkgs.nixlore.dev>
In-Reply-To: <53447.rc245479484@nixpkgs.nixlore.dev>
References: <53447@nixpkgs.nixlore.dev> <53447.rc245479484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53447#discussion_r245479767
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -1,62 +1,71 @@
> [...]
> +    preferLocalBuild = true;
> +
> +    nativeBuildInputs = [
> +      makeWrapper
> +    ];
> +    passthru = {
> +      inherit unwrapped;
> +    };

Right, fixed.
