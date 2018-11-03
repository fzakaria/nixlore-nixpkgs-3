From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] polar-bookshelf: init at 1.0.11
Date: Sat, 03 Nov 2018 17:33:58 +0000
Message-ID: <48610.rc230561991@nixpkgs.nixlore.dev>
In-Reply-To: <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev> <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610#discussion_r230561991
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  nativeBuildInputs = [ 
> +    wrapGAppsHook
> +    autoPatchelfHook
> +    makeWrapper 
> +    dpkg
> +  ];
> +
> +  runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl nghttp2 ];

```suggestion
  runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl libnghttp2 ];
```

You only need the lib and not nghttp2 tools
(for context `libnghttp2 = nghttp2.lib` )
