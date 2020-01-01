From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix static building for ocaml-ng
Date: Wed, 01 Jan 2020 04:07:47 +0000
Message-ID: <73820.c570019041@nixpkgs.nixlore.dev>
In-Reply-To: <73820@nixpkgs.nixlore.dev>
References: <73820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73820#issuecomment-570019041
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft commit 7263951cc87a9cd0bd377cef83c9241d0dffb665 mentions it fixes the static build of OCaml for versions <= 4.07. I got OCaml 4.08 and 4.09 going under musl with the following (I think they switched the build to autoconf since 4.08):
```nix
(_: super:
    {
      ocaml = super.ocaml.overrideDerivation (o: {
        preConfigure = ''
          configureFlagsArray+=("CC=$CC" "AS=$AS" "PARTIALLD=$LD -r")
        '';
        configureFlags = (lib.remove "--no-shared-libs" o.configureFlags) ++ [
          "--disable-shared"
           "--host ${o.stdenv.hostPlatform.config}"
          "--target ${o.stdenv.targetPlatform.config}"
        ];
      });
    })
```
Ideally this would make it upstream to nixpkgs -- I'm looking for pointers on how to add these flags conditionally based on the OCaml version.
