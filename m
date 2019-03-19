From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpapp: init at 1.0
Date: Tue, 19 Mar 2019 08:03:14 +0000
Message-ID: <57893.rc266766160@nixpkgs.nixlore.dev>
In-Reply-To: <57893.patch.428644141f8b@nixpkgs.nixlore.dev>
References: <57893@nixpkgs.nixlore.dev> <57893.patch.428644141f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57893#discussion_r266766160
X-GitHub-Login: danbst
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

what about this approach?
```
  nativeBuildInputs = [ pandoc perl ];
  buildInputs = [ xdotool wmctrl xprop nettools ];
  postFixup = let
    runtimePath = lib.makeBinPath buildInputs;
  in ...
```

This way script will be launchable from `nix-shell`, for, e.g., script development purposes.
