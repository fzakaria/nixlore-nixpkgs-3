From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Apr 2020 13:43:16 +0000
Message-ID: <76653.rc412195984@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc412192812@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc412192812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r412195984
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/agda.nix b/nixos/tests/agda.nix
> @@ -0,0 +1,63 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +
> +let
> +  testfile = pkgs.writeText "TestModule.agda" ''
> +    module TestModule where
> +  '';
> +  # Make sure this does not get put in the nix store as an agda-lib file
> +  mylibFile = pkgs.writeText "agda-lib-file" ''

It put's it in a directory but calls the directory `hash-mylib.agda-lib` so still breaks
