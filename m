From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 20150326.981b7bc1 -> 0.3.1
Date: Wed, 21 Sep 2016 17:43:32 +0000
Message-ID: <18809.rc79891191@nixpkgs.nixlore.dev>
In-Reply-To: <18809.rc79826263@nixpkgs.nixlore.dev>
References: <18809@nixpkgs.nixlore.dev> <18809.rc79826263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18809#discussion_r79891191
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +    rev = version;
> +    sha256 = "1cm8zjxf8y3ai6h9wndxvflfsijjqhg87fll9ar7ff0hbbbdf6l5";
>    };
>  
> -  buildInputs = [ pkgconfig protobuf2_5 zlib zip jdk libarchive unzip which makeWrapper ];
> +  buildInputs = [ pkgconfig protobuf3_0 zlib zip libarchive unzip which makeWrapper jdk ];
> +
> +  phases = "unpackPhase patchPhase buildPhase installPhase";

OK - removed.
