From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:28:33 +0000
Message-ID: <66415.rc684011876@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.5e65827139f1@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.5e65827139f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684011876
X-GitHub-Login: SuperSandro2000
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

```suggestion
  nativeBuildInputs = [ autoconf automake libtool flex perl check pkg-config python2 ];
```
can we use python3?
