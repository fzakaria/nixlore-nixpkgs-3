From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: include libiconv on darwin
Date: Sat, 30 Sep 2017 17:17:46 +0000
Message-ID: <29938.rc142010711@nixpkgs.nixlore.dev>
In-Reply-To: <29938.patch.859a4c30cf96@nixpkgs.nixlore.dev>
References: <29938@nixpkgs.nixlore.dev> <29938.patch.859a4c30cf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29938#discussion_r142010711
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
> @@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pythonPackages.docutils ];
> -  buildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = [ autoreconfHook pkgconfig ] ++

`autoreconfHook` and `pkgconfig` should be native build inputs. I fixed this on staging so doing it here might just help us avoid a merge conflict.
