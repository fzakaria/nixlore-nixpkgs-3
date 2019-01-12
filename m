From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Sat, 12 Jan 2019 08:16:26 +0000
Message-ID: <53782.rc247306286@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.bc820fa1e4d8@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.bc820fa1e4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r247306286
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    src = python3.pkgs.fetchPypi {
> +      pname = "click";
> +      inherit version;
> +      sha256 = "02qkfpykbq35id8glfgwc38yc430427yd05z1wc5cnld8zgicmgi";
> +    };
> +
> +    patches = lib.optional (lib.versionAtLeast version "6.7") (substituteAll {

This is in the click package already for the exact purpose of overriding it to `6.7`. Any reason why it's here?
