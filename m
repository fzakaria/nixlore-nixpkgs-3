From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 12:00:18 +0000
Message-ID: <81033.rc384448584@nixpkgs.nixlore.dev>
In-Reply-To: <81033.rc384407883@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.rc384407883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384448584
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/common.nix b/pkgs/development/tools/build-managers/bazel/common.nix
> @@ -0,0 +1,563 @@
> [...]
> +      srcs.io_bazel_skydoc
> +      srcs.bazel_skylib
> +      srcs.io_bazel_rules_sass
> +      srcs.platforms
> +      (if stdenv.hostPlatform.isDarwin
> +       then srcs."java_tools_javac11_darwin-${javac11}.zip"
> +       else srcs."java_tools_javac11_linux-${javac11}.zip")
> +      srcs."coverage_output_generator-v2.0.zip"

Ok, so my approach would be to add an argument to the common function that takes a function that can be used to filter the dependencies.

e.g. add something like this to the `common.nix`:
```
let
  mkSrcs = srcSpec: srcsFn:
    let
       toFetchurl = d: lib.attrsets.nameValuePair d.name (fetchurl {
           urls = d.urls;
           sha256 = d.sha256;
       });
      srcs = (builtins.fromJSON (builtins.readFile srcSpec));
      selectedSrcs = depsFn srcs;
    in
      in builtins.listToAttrs (map (dep: toFetchurl) selectedSrcs)):
in
…
srcDepsSet = mkSrcs srcDepsJson srcDepsSelector;
…
```

and in the `default.nix`:
```
in {
	bazel_23 = common {
	  srcDepsJson = ./src-deps.json;
	  srcDepsSelector = srcs:
	  [
	    (if stdenv.hostPlatform.isDarwin then
	      srcs."java_tools_javac11_darwin-v4.0.zip"
	    else
	      srcs.""java_tools_javac11_linux-v4.0.zip")

	    srcs."coverage_output_generator-v1.0.zip"
	    srcs."android_tools_pkg-0.8.tar.gz"
	    srcs."0.27.1.tar.gz"
	    srcs.rules_pkg
	    srcs.rules_cc
	    srcs.rules_java
	  ]
	};
}

```
