From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 06:55:48 +0000
Message-ID: <85463.rc422461112@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc421686932@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc421686932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422461112
X-GitHub-Login: bqv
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

No, it falls through to be evaluated while creating the wrappers in installPhase. There may be a better way of quoting them, though, I'm not sure
