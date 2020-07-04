From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urdfdom, console-bridge: init
Date: Sat, 04 Jul 2020 19:58:31 +0000
Message-ID: <85983.rc449801184@nixpkgs.nixlore.dev>
In-Reply-To: <85983.patch.1fd080cab36c@nixpkgs.nixlore.dev>
References: <85983@nixpkgs.nixlore.dev> <85983.patch.1fd080cab36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85983#discussion_r449801184
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/urdfdom/default.nix b/pkgs/development/libraries/urdfdom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    # Fix CMake saying console-bridge 1.0 is incompatible
> +    (fetchpatch {
> +      url = "https://github.com/ros/urdfdom/commit/6faba176d41cf39114785a3e029013f941ed5a0e.patch";
> +      sha256 = "1pn9hcg5wkkc7y28sbkxvffqxgvazzsp3g1xmz6h055v4f9ikjbs";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
