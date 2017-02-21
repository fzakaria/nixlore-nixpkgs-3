From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Tue, 21 Feb 2017 11:49:15 +0000
Message-ID: <22497.rc102189889@nixpkgs.nixlore.dev>
In-Reply-To: <22497.rc101301301@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev> <22497.rc101301301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#discussion_r102189889
X-GitHub-Login: andsild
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

done!
