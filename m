From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.1.1
Date: Wed, 13 May 2020 15:39:01 +0000
Message-ID: <86694.rc424537102@nixpkgs.nixlore.dev>
In-Reply-To: <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
References: <86694@nixpkgs.nixlore.dev> <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86694#discussion_r424537102
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +          opencascade 
> +          podofo
> +          python3
> +          sqlite
> +          zeromq 
> +        ];
> +
> +	nativeBuildInputs = [ pkgconfig wrapGAppsHook coreutils ];

No need for `coreutils` here. It's implicitly present for every build, and you don't need to reference things in the build inputs to refer to them directly with a `${coreutils}/...` path like in the `installPhase`; Nix tracks the dependencies automatically.

```diff
-	nativeBuildInputs = [ pkgconfig wrapGAppsHook coreutils ];
+  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
```
