From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.0
Date: Thu, 10 Dec 2026 12:36:39 +0000
Message-ID: <411219.rc4872384005@nixpkgs.nixlore.dev>
In-Reply-To: <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev> <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#discussion_r4872384005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210123639.WTuktp3jb9k6cl4Wvp4SoqvJ3LBZQwBKG315n9Xnxho@z>

> diff --git a/pkgs/by-name/mo/mongoc/generic.nix b/pkgs/by-name/mo/mongoc/generic.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "-DENABLE_UNINSTALL=OFF"
> +    "-DENABLE_AUTOMATIC_INIT_AND_CLEANUP=OFF"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +  ];
> +
> +  # remove forbidden reference to $TMPDIR
> +  preFixup = ''
> +    rm -rf src/{libmongoc,libbson}

```suggestion
    rm -r src/{libmongoc,libbson}
```
we want to notice when they are done
