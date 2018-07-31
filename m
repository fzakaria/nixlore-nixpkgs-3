From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 00:20:40 +0000
Message-ID: <44217.rc206362182@nixpkgs.nixlore.dev>
In-Reply-To: <44217.rc206351503@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.rc206351503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206362182
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    gobjectIntrospection
> +    meson
> +    ninja
> +    pkgconfig
> +
> +    appstream-glib
> +    desktop-file-utils
> +  ];

Validating the appstream files requires connecting to the internet (?!) so that test will definitely fail under Nix, and we probably just shouldn't install `appstream-glib`. Several other tests fail with this message:

```
00:06:10.0290                           ide-application[ 26893]:  WARNING: Cannot enable Python 3 plugins: Typelib file for namespace 'Vte', version '2.91' not found
```

(I know that says it's only a warning, but it's the only output reported from the failing tests.)

I'm confused because gnome3.vte is already in `buildInputs`, and according to the test suite's dump of the environment for failing tests, `GI_TYPELIB_PATH` lists several other packages that are in `buildInputs`.
