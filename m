From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coz: init at 0.2.0
Date: Wed, 02 Oct 2019 19:39:46 +0000
Message-ID: <68981.rc330734541@nixpkgs.nixlore.dev>
In-Reply-To: <68981.patch.22871453f3b9@nixpkgs.nixlore.dev>
References: <68981@nixpkgs.nixlore.dev> <68981.patch.22871453f3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68981#discussion_r330734541
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/coz/default.nix b/pkgs/development/tools/analysis/coz/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    nodejs
> +    libelfin
> +    ncurses
> +    python3
> +    python3Packages.docutils

These 2 don't show up in `nix-store -q --references `, they should be moved to `propagatedBuildInputs`.
