From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_68: fix build on armv7l
Date: Mon, 18 Jan 2021 12:07:41 +0000
Message-ID: <86532.rc559521272@nixpkgs.nixlore.dev>
In-Reply-To: <86532.patch.13286a1bfb48@nixpkgs.nixlore.dev>
References: <86532@nixpkgs.nixlore.dev> <86532.patch.13286a1bfb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86532#discussion_r559521272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/68.nix b/pkgs/development/interpreters/spidermonkey/68.nix
> @@ -17,6 +17,13 @@ in stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>    setOutputFlags = false; # Configure script only understands --includedir
>  
> +  patches = optionals stdenv.isAarch32 [

Applying patches conditionally is an anti pattern because they bit rot.
