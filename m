From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpapp: init at 1.0
Date: Tue, 19 Mar 2019 08:14:12 +0000
Message-ID: <57893.rc266769082@nixpkgs.nixlore.dev>
In-Reply-To: <57893.rc266766160@nixpkgs.nixlore.dev>
References: <57893@nixpkgs.nixlore.dev> <57893.rc266766160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57893#discussion_r266769082
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/jumpapp/default.nix b/pkgs/tools/X11/jumpapp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "11ibh51q4vcjkz9fqyw5dy9qrkqxm42hpdccas1s6h2dk9z62kfb";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  buildInputs = [ perl pandoc ];
> +  postFixup = let
> +    runtimePath = lib.makeSearchPath "bin" [ xdotool wmctrl xprop nettools perl ];

Neat, didn't realize that `nativeBuildInputs` can be used in this way. `perl` is both run-time and build-time dependency, so I've added it to both lists
