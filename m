From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Wed, 05 Aug 2020 05:11:28 +0000
Message-ID: <79068.rc465476611@nixpkgs.nixlore.dev>
In-Reply-To: <79068.patch.b9f98778d950@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev> <79068.patch.b9f98778d950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#discussion_r465476611
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  CXXFLAGS = flags;
> +
> +  nativeBuildInputs = [ cmake ninja ];
> +  buildInputs = [
> +    SDL2 SDL2_mixer
> +  ] + stdenv.lib.optionalPlatform stdenv.lib.platforms.darwin [ Foundation ];
> +
> +    sourceRoot = "source/desktop_version";

```suggestion
  sourceRoot = "source/desktop_version";
```
