From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: add tests
Date: Sat, 07 Dec 2019 16:08:35 +0000
Message-ID: <75117.rc355129572@nixpkgs.nixlore.dev>
In-Reply-To: <75117.rc355068091@nixpkgs.nixlore.dev>
References: <75117@nixpkgs.nixlore.dev> <75117.rc355068091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117#discussion_r355129572
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phoronix-test-suite/default.nix b/pkgs/tools/misc/phoronix-test-suite/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
>      --prefix PATH : ${stdenv.lib.makeBinPath [ gnumake gcc ]}
>    '';
>  
> +  passthru.tests = {
> +    tests = callPackage ./tests.nix { };

yes, that's more explicit. but also longer...

can the file still be "tests.nix" when it's the only tests file? then you see directly which file are the tests in the directory
