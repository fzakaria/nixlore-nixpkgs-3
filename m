From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Sat, 12 Jan 2019 22:55:10 +0000
Message-ID: <53782.rc247328581@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc247306286@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc247306286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r247328581
X-GitHub-Login: jbaum98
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

You mean the version check? Sorry that was copy-pasted.
