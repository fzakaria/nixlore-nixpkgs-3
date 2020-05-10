From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sun, 10 May 2020 19:42:29 +0000
Message-ID: <85463.rc422690318@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc421686932@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc421686932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422690318
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
> +  buildInputs = [ zlib bzip2 ] ++ modules;
> +  propagatedBuildInputs = [ guile ];
> +
> +  GUILE_LOAD_PATH = let
> +    guilePath = [
> +      "\${out}/share/guile/site"

Maybe `placeholder "out"` would be better. At least that way its more obvious.
