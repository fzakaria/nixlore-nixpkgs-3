From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Fri, 18 Dec 2026 16:03:39 +0000
Message-ID: <545530.rc4979891713@nixpkgs.nixlore.dev>
In-Reply-To: <545530.rc4567594900@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.rc4567594900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r4979891713
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneclient/package.nix b/pkgs/by-name/on/oneclient/package.nix
> @@ -0,0 +1,279 @@
> [...]
> +
> +  env = {
> +    SKIA_SOURCE_DIR =
> +      let
> +        repo = fetchFromGitHub {
> +          owner = "rust-skia";
> +          repo = "skia";
> +          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia

I added a `postPatch` check for this
