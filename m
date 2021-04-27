From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Tue, 27 Apr 2021 01:28:01 +0000
Message-ID: <87054.rc620771334@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r620771334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +
> +  buildInputs = [ python3 ] ++ (with python3.pkgs; [
> +    pygobject3
> +  ]) ++ [
> +    gettext gtk3 gobject-introspection hicolor-icon-theme
> +  ];

```suggestion
  buildInputs = [ python3 gettext gtk3 gobject-introspection hicolor-icon-theme ]
    ++ (with python3.pkgs; [ pygobject3 ]);
```
