From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_25: fix build with clang 23
Date: Sun, 27 Dec 2026 13:48:42 +0000
Message-ID: <607855.rc5066595400@nixpkgs.nixlore.dev>
In-Reply-To: <607855.patch.bdf5663cc3da@nixpkgs.nixlore.dev>
References: <607855@nixpkgs.nixlore.dev> <607855.patch.bdf5663cc3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607855#discussion_r5066595400
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -69,6 +69,16 @@ stdenv.mkDerivation (finalAttrs: {
>          hash = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
>        })
>      ]
> +    ++ lib.optionals (lib.versions.major version == "25") [

v25.0–v32.1 contain this test; v32.1 still fails with clang 22+. protocolbuffers/protobuf@5acc4899205ca70eea650c9b40f0bbbeaa901596 was first released in 33.0. The trigger is clang 22+ rejecting `&*nullptr` in constant evaluation (CWG 2823, LLVM llvm/llvm-project#143667/llvm/llvm-project#149648), which nixpkgs picked up with the default llvmPackages bump in #562683 (21 → 23). The patch applies cleanly to 25.9, 27.5, 29.6, 30.2, 31.1 and 32.1.

```suggestion
    ++ lib.optionals ((lib.versionAtLeast version "25") && (lib.versionOlder version "33")) [
```
