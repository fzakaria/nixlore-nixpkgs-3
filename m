From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair: force use of pytest_3
Date: Sun, 28 Apr 2019 09:56:37 +0000
Message-ID: <60326.rc279186577@nixpkgs.nixlore.dev>
In-Reply-To: <60326.patch.83e01aa5e48a@nixpkgs.nixlore.dev>
References: <60326@nixpkgs.nixlore.dev> <60326.patch.83e01aa5e48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60326#discussion_r279186577
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpair/default.nix b/pkgs/development/python-modules/fastpair/default.nix
> @@ -11,9 +11,9 @@ buildPythonPackage {
>      sha256 = "1pv9sxycxdk567s5gs947rhlqngrb9nn9yh4dhdvg1ix1i8dca71";
>    };
>  
> -  buildInputs = [ pytestrunner ];
> +  buildInputs = [ (pytestrunner.override { pytest = pytest_3; }) ];

I think this is in `setup_requires` so this typically would be a `nativeBuildInputs`.

> [Nixpkgs manual Python](https://nixos.org/nixpkgs/manual/#reference)
> nativeBuildInputs ? []: Build-time only dependencies. Typically executables as well as the items listed in setup_requires.
