From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Tue, 03 Jul 2018 14:11:06 +0000
Message-ID: <42103.rc199821705@nixpkgs.nixlore.dev>
In-Reply-To: <42103.patch.2ec495e943bc@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev> <42103.patch.2ec495e943bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#discussion_r199821705
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/glava/default.nix b/pkgs/applications/misc/glava/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "1zfw8samrzxxbny709rcdz1z77cw1cd46wlfnf7my02kipmqn0nr";
> +    };
> +
> +    buildInputs = [
> +      libX11
> +      libXext
> +      python3

python should be in `nativeBuildInputs` (it's only used during the build afaik)
