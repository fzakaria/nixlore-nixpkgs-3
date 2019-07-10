From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Wed, 10 Jul 2019 21:45:05 +0000
Message-ID: <64565.rc302285527@nixpkgs.nixlore.dev>
In-Reply-To: <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r302285527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "LukeSmithxyz";
> +    repo = "${name}";
> +    rev = "f6e6f639b135414659179b09a5fdec4ad8add40e";
> +    sha256 = "1yn91v8rsfdsd8p1bfx3v54cvyzwg5mka3inzdkc60k8dahfq8g5";
> +  };
> +
> +  builder = ./builder.sh;

You should be able to use the Makefile they provide, just pass it the right makeFlags
```suggestion
  makeFlags = [
    "PREFIX=$(out)"
  ];
```
should be able to remove your custom builder.sh :)
