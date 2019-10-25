From: "rencire" <rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argbash: init at 2.8.1
Date: Fri, 25 Oct 2019 04:23:30 +0000
Message-ID: <70489.rc338881356@nixpkgs.nixlore.dev>
In-Reply-To: <70489.rc333682737@nixpkgs.nixlore.dev>
References: <70489@nixpkgs.nixlore.dev> <70489.rc333682737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70489#discussion_r338881356
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "matejak";
> +    repo = "argbash";
> +    rev = "${version}";
> +    sha256 = "0jzfr2w5pza33mvw6hq6rm1vjgrfy95dp4421403jnji3ziwgf0w";
> +  };
> +
> +  sourceRoot = "${src}/resources";

Tried `./resources` and `resources` and it didn't work.  Seems like `${src}` is required?
