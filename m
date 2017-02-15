From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Wed, 15 Feb 2017 15:22:06 +0000
Message-ID: <22497.rc101301301@nixpkgs.nixlore.dev>
In-Reply-To: <22497.patch.88b8f38e71d9@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev> <22497.patch.88b8f38e71d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#discussion_r101301301
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vim-vint/default.nix b/pkgs/development/tools/vim-vint/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  # The acceptance tests check for stdout and location of binary files, which fails in nix-build.
> +  checkPhase = ''
> +    py.test -k "not acceptance"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast and Highly Extensible Vim script Language Lint implemented by Python.";

Remove dot at the end please.
