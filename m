From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: don't propagate Python bindings
Date: Sat, 11 Jan 2020 11:26:08 +0000
Message-ID: <77474.rc365515736@nixpkgs.nixlore.dev>
In-Reply-To: <77474.patch.2cc841283bdc@nixpkgs.nixlore.dev>
References: <77474@nixpkgs.nixlore.dev> <77474.patch.2cc841283bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77474#discussion_r365515736
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "bin" "dev" "out" "man" "doc" ]
>      ++ lib.optional pythonSupport "py"
>      ++ lib.optional (enableStatic && enableShared) "static";
> -  propagatedBuildOutputs = [ "out" "bin" ] ++ lib.optional pythonSupport "py";
> +  propagatedBuildOutputs = [ "out" "bin" ];

If the [docs](https://nixos.org/nixpkgs/manual/#sec-multiple-outputs-using-split-packages) are correct, we should not need this line at all:

> `propagatedBuildOutputs` of that package which by default contain `$outputBin` and `$outputLib`
