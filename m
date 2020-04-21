From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Apr 2020 13:41:28 +0000
Message-ID: <76653.rc412194551@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc412192812@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc412192812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r412194551
X-GitHub-Login: turion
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

That would put the file in a directory, solving the problem as well.
