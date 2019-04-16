From: "rencire" <rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base16-shell-preview: init at 0.3.0
Date: Tue, 16 Apr 2019 04:02:32 +0000
Message-ID: <59547.rc275622389@nixpkgs.nixlore.dev>
In-Reply-To: <59547.rc275343242@nixpkgs.nixlore.dev>
References: <59547@nixpkgs.nixlore.dev> <59547.rc275343242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59547#discussion_r275622389
X-GitHub-Login: rencire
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

yep, and it seems I'm able to install it successfully with explicitly setting the HOME to some other value.  But in any case, since there's no tests, its better to just revert to disabling the check?
