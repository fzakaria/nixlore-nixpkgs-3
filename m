From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 27 Aug 2021 14:48:16 +0000
Message-ID: <66415.rc697502297@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc696459127@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc696459127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r697502297
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-server.nix b/pkgs/games/crossfire/crossfire-server.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchsvn {
> +    url = "http://svn.code.sf.net/p/crossfire/code/server/trunk/";
> +    sha256 = sha256;
> +    rev = rev;
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake libtool flex perl check pkg-config python2 ];

-stable does require py2. -latest had experimental support for py3 when I originally wrote this patch, and it looks like in the intervening years py3 support has stabilized and py2 dropped entirely.

After kicking it around for a while this morning, I've settled on dropping support for -stable entirely and updating -latest to r22111, and updating the dependency to python3. Hopefully no-one wants to host a 1.71.x server on NixOS.
