From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmfd: init at 1.1.3
Date: Wed, 10 Apr 2019 02:39:40 +0000
Message-ID: <52948.rc273771488@nixpkgs.nixlore.dev>
In-Reply-To: <52948.patch.c0217d79fbac@nixpkgs.nixlore.dev>
References: <52948@nixpkgs.nixlore.dev> <52948.patch.c0217d79fbac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52948#discussion_r273771488
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nmfd/default.nix b/pkgs/tools/misc/nmfd/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Ameliorate";
> +    repo = "nmfd";
> +    rev = "v${version}";
> +    sha256 = "1gk3kz9m8547yn9w7cr4a3nlg5pq7z86mksv2ayrmvcicm6m0ifc";
> +  };
> +
> +  makeFlags = [ "INSTALL_PATH=$(out)/bin/" "MANUAL_PATH=$(out)/share/man/man1" ];

```suggestion
  makeFlags = [ "INSTALL_PATH=${placeholder ''out''}/bin/" "MANUAL_PATH=${placeholder ''out''}/share/man/man1" ];
```
