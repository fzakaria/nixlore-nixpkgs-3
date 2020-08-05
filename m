From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Wed, 05 Aug 2020 05:19:59 +0000
Message-ID: <79068.rc465478978@nixpkgs.nixlore.dev>
In-Reply-To: <79068.patch.b9f98778d950@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev> <79068.patch.b9f98778d950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#discussion_r465478978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    # the data file for the free Make and Play edition
> +    url = https://thelettervsixtim.es/makeandplay/data.zip;
> +    name = "mapdata.zip";
> +    sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";
> +  };
> +
> +  # if the user does not own the full game, build the Make and Play edition
> +  flags = if fullGame then [] else [ "-DMAKEANDPLAY" ];

```suggestion
  flags = lib.optionals fullGame [ "-DMAKEANDPLAY" ];
```
