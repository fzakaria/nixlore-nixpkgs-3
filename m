From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix darwin build
Date: Sun, 29 Jul 2018 18:30:25 +0000
Message-ID: <44200.rc205983197@nixpkgs.nixlore.dev>
In-Reply-To: <44200.rc205979792@nixpkgs.nixlore.dev>
References: <44200@nixpkgs.nixlore.dev> <44200.rc205979792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44200#discussion_r205983197
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256="0g29kyz4ykasdcrb0zmbrp2jqs9kv1wz9swx849i2d1ncknbzln4";
>    };
>  
> -  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
> +  outputs = [ "out" "doc" "man" "dev" "lib" ];

Well that's just how all the other multiple-output packages currently work. In retrospect, it would have been good to be able to say e.g. `outputs = [ "bin" "doc" "man" "dev" "lib" ];` i.e. no `out` anywhere, but this is how things are now.

Typically you don't need to know the name of the default output (except your `nix-build` example), because `${jq}/bin/jq` and `buildInputs = [ jq ];` both work.
