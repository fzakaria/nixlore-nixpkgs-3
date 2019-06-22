From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: add fixed output test case
Date: Sat, 22 Jun 2019 19:24:46 +0000
Message-ID: <63645.rc296454996@nixpkgs.nixlore.dev>
In-Reply-To: <63645.patch.aba1bdd06481@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev> <63645.patch.aba1bdd06481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645#discussion_r296454996
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -173,6 +175,12 @@ stdenv.mkDerivation rec {
>  
>        pythonBinPathWithNixHacks = callPackage ./python-bin-path-test.nix{ inherit runLocal bazelTest; bazel = bazelWithNixHacks; };
>        bashToolsWithNixHacks = callPackage ./bash-tools-test.nix { inherit runLocal bazelTest; bazel = bazelWithNixHacks; };
> +
> +      # downstream packages using buildBazelPackage (this tests that the fixed output derivation hashes have not changed)
> +      downstream = {
> +        dm-sonnet = python.pkgs.dm-sonnet;
> +        bazel-watcher = bazel-watcher;

```suggestion
        inherit bazel-watcher;
```
