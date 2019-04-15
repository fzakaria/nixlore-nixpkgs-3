From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base16-shell-preview: init at 0.3.0
Date: Mon, 15 Apr 2019 12:49:31 +0000
Message-ID: <59547.rc275343242@nixpkgs.nixlore.dev>
In-Reply-To: <59547.patch.89e22fcca80d@nixpkgs.nixlore.dev>
References: <59547@nixpkgs.nixlore.dev> <59547.patch.89e22fcca80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59547#discussion_r275343242
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/base16-shell-preview/default.nix b/pkgs/misc/base16-shell-preview/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = python3Packages.fetchPypi {
> +    inherit version;
> +    pname = "base16_shell_preview";
> +    sha256 = "0x2fbicrcqgf2dl7dqzm14dz08vjjziabaaw33wah3v9wv4rw7jq";
> +  };
> +
> +  # Added to prevent test from failing due to using "/homeless-shelter" as HOME
> +  checkPhase = "HOME=$TMPDIR";

I've looked in the tarball and repo, and I'm not seeing any tests.

Currently by doing this, the `checkPhase` just sets `HOME` and exits.
