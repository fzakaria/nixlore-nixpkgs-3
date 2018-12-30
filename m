From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sun, 30 Dec 2018 03:37:45 +0000
Message-ID: <52989.rc244523481@nixpkgs.nixlore.dev>
In-Reply-To: <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244523481
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +  version = "unstable-2018-12-18";
> +in buildEnv rec {
> +  name = "frogatto-${version}";
> +
> +  buildInputs = [ makeWrapper ];
> +  paths = [ engine data desktopItem ];
> +  pathsToLink = [ "/bin" "/share/frogatto/data" "/share/frogatto/images" "/share/frogatto/modules" ];

I just remembered that since we're sticking with using `buildEnv` that we can just add
```suggestion
  pathsToLink = [ "/bin" "/share/applications" "/share/frogatto/data" "/share/frogatto/images" "/share/frogatto/modules" ];
```
to link the `desktopItem` when it's in `paths` and we can remove the thing in `postBuild`.
