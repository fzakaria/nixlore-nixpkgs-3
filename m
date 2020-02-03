From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcint: init at 3.0.19
Date: Mon, 03 Feb 2020 21:50:51 +0000
Message-ID: <78871.rc374361237@nixpkgs.nixlore.dev>
In-Reply-To: <78871.rc374314087@nixpkgs.nixlore.dev>
References: <78871@nixpkgs.nixlore.dev> <78871.rc374314087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78871#discussion_r374361237
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, cmake
> +, openblas
> +, python

It builds with py2.7-numpy-1.16.5, and this is just for a test input.

Actually, on closer look the tests actually require python2 due to their print statement handling. https://github.com/sunqm/libcint/blob/c9b675d681cd50bea5e3b1b52867b4b6ee2504de/testsuite/test_cint.py#L163
