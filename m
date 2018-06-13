From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: fix the build
Date: Wed, 13 Jun 2018 09:59:21 +0000
Message-ID: <41907.rc195023909@nixpkgs.nixlore.dev>
In-Reply-To: <41907.rc194981757@nixpkgs.nixlore.dev>
References: <41907@nixpkgs.nixlore.dev> <41907.rc194981757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41907#discussion_r195023909
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ autoPatchelfHook makeWrapper ];
> -  propagatedBuildInputs = [ libunwind libuuid icu curl cacert less openssl ];
> +  propagatedBuildInputs = [ cacert less ] ++ libraries;

Nix figures out runtime dependencies by inspecting what files are referenced by a derivation.
Sometimes it cannot do this if for example an program do PATH search to run a different program.
In this case we use for example makeWrapper to extend the programs PATH.
`propagatedBuildInputs` will only be pulled if it this package is used as an build input for a different package. 
This is also the case for nix-shell by accident, which is why people sometimes think `propagatedBuildInputs` affect the runtime dependencies. Python is an exception to this rule since it uses `propagatedBuildInputs` in its own wrapper to extend the PYTHONPATH to contain all required python libraries used in an python script.
