From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 17:02:15 +0000
Message-ID: <29989.rc142034899@nixpkgs.nixlore.dev>
In-Reply-To: <29989.patch.717e6ac0c55a@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev> <29989.patch.717e6ac0c55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#discussion_r142034899
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kore/default.nix b/pkgs/development/web/kore/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +let
> +  source = callPackage ./source.nix { };
> +in
> +stdenv.mkDerivation {
> +  name = "kore-${source.version}";
> +
> +  src = source.src;

Why did you put `src` in a separate file?
