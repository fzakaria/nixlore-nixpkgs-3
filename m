From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] glib-networking: clean up & add installed tests
Date: Tue, 03 Sep 2019 02:01:56 +0000
Message-ID: <67957.rc320068576@nixpkgs.nixlore.dev>
In-Reply-To: <67957.rc320067653@nixpkgs.nixlore.dev>
References: <67957@nixpkgs.nixlore.dev> <67957.rc320067653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67957#discussion_r320068576
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
> @@ -1,49 +1,93 @@
> [...]
> +    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
> +  ];
> +
> +  postFixup = ''
> +    find "$installedTests/libexec" -type f -executable -print0 \
> +      | while IFS= read -r -d "" file; do
> +      echo "Wrapping program '$file'"
> +      wrapProgram "$file" --prefix GIO_EXTRA_MODULES : "$out/lib/gio/modules"

Can we fix the assumptions about `wrapGAppsHook` instead? It even has apps in the name.

I really need to finish https://github.com/NixOS/nixpkgs/pull/43150
