From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #65430 from pasqui23/zbd
Date: Thu, 16 Jan 2020 16:09:21 +0000
Message-ID: <65430.rc367508062@nixpkgs.nixlore.dev>
In-Reply-To: <65430.patch.341097c8cf55@nixpkgs.nixlore.dev>
References: <65430@nixpkgs.nixlore.dev> <65430.patch.341097c8cf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65430#discussion_r367508062
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-bd/default.nix b/pkgs/shells/zsh/zsh-bd/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Tarrasch";
> +    repo = pname;
> +    rev = "d4a55e661b4c9ef6ae4568c6abeff48bdf1b1af7";
> +    sha256 = "020f8nq86g96cps64hwrskppbh2dapfw2m9np1qbs5pgh16z4fcb";
> +  };
> +
> +  phases = ["installPhase"];

Don't set this directly, use `dontBuild = true` instead to prevent it trying to build
