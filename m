From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix unsafe concatenation of $LD_LIBRARY_PATH
Date: Thu, 02 Jan 2020 00:55:28 +0000
Message-ID: <76804.rc362353398@nixpkgs.nixlore.dev>
In-Reply-To: <76804.patch.b0c846bdfd0c@nixpkgs.nixlore.dev>
References: <76804@nixpkgs.nixlore.dev> <76804.patch.b0c846bdfd0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76804#discussion_r362353398
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -105,7 +105,7 @@ let
>      path = "${cudatoolkit}/lib/stubs/libcuda.so";
>    }];
>    cudaStubEnv = lib.optionalString cudaSupport
> -    "LD_LIBRARY_PATH=${cudaStub}\${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH} ";
> +    "LD_LIBRARY_PATH=${cudaStub}\${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH ";

(This one is a no-op just to match the more common style, so that real problems can be found more reliably by grepping for `:$LD_LIBRARY_PATH` and `$LD_LIBRARY_PATH:`.)
