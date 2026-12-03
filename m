From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 22:58:59 +0000
Message-ID: <595036.rc4792757324@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4792757324
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203225859._h4f_b_laOs2V52flRj-MAZUBgtiggqiOr-bE1T7eOc@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    "-DBUILD_TESTING=OFF"
> +  ];
> +
> +  postInstall = ''
> +    rm $out/bin/mocktail
> +    makeWrapper $out/lib/mocktail/mocktail $out/bin/mocktail \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
> +      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"

```suggestion
      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
      
      ln -s $out/bin/mocktail $out/bin/nightcap
```

to match the pname
