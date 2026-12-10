From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 20:52:51 +0000
Message-ID: <600199.rc4879055936@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879055936
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210205251.IgG2XdnqTgP4V7uCIuP-qcr3K1G3gDuPBHBNebbFYU8@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pname = "dedalus";
> +  inherit version;
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DedalusProject";
> +    repo = "dedalus";
> +    rev = "v${version}";

When I say that you should write `tag` there, you write `tag`. A `rev` would point to a specific commit, and that’s not what this is. This is a release tag, which is why it says `tag`. Period.
