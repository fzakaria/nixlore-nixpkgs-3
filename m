From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 20:54:43 +0000
Message-ID: <66415.rc684499488@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc684011876@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc684011876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684499488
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
> +  nativeBuildInputs = [autoconf automake libtool flex perl check pkg-config python2];

At the time I wrote this, python3 support was still in the early planning stages. It looks like may be at least partially supported now, but I'm hesitant to change too much considering how long this has been in flight; I'd rather commit it in its known-working state and then do a followup PR that updates crossfire-server-latest to 2021 and, if possible, updates the python dep to py3.
