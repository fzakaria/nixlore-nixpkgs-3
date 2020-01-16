From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topgrade: fix, add darwin Foundation framework
Date: Thu, 16 Jan 2020 13:50:49 +0000
Message-ID: <77700.rc367426808@nixpkgs.nixlore.dev>
In-Reply-To: <77700.patch.212e7ea2f181@nixpkgs.nixlore.dev>
References: <77700@nixpkgs.nixlore.dev> <77700.patch.212e7ea2f181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77700#discussion_r367426808
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -13,11 +13,15 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "1y85hl7xl60vsj3ivm6pyd6bvk39wqg25bqxfx00r9myha94iqmd";
>  
> +  buildInputs = stdenv.lib.optionals stdenv.isDarwin [

Nit: an we use `lib.optional` to make this a bit shorter?

```diff
-  buildInputs = stdenv.lib.optionals stdenv.isDarwin [
-    Foundation
-  ];
+  buildInputs = stdenv.lib.optional stdenv.isDarwin Foundation;
```
