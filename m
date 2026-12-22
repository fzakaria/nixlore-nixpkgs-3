From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: enable structuredAttrs
Date: Tue, 22 Dec 2026 16:31:23 +0000
Message-ID: <603257.rc5020435722@nixpkgs.nixlore.dev>
In-Reply-To: <603257.patch.874c0e20de2f@nixpkgs.nixlore.dev>
References: <603257@nixpkgs.nixlore.dev> <603257.patch.874c0e20de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603257#discussion_r5020435722
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -124,8 +124,10 @@ stdenv.mkDerivation (
>        ]
>        ++ optional (stdenv.hostPlatform.isStatic && (lib.versionOlder version "4.08")) "-no-shared-libs"
>        ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && lib.versionOlder version "4.08") [

The oldest `ocaml` version in nixpkgs seems to be `4_09`, so maybe there's a bunch of stuff that can be cleaned up here.
