From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 14:07:24 +0000
Message-ID: <39534.rc184402450@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184397121@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184397121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184402450
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -1,47 +1,101 @@
> [...]
> +    poppler
> +    taglib
> +    upower
>    ];
>  
> -  LANG = "en_US.UTF-8"; # for running tests
> -
> -  doCheck = true;

Actually, adding
```basj
    for f in tests/functional-tests/*.py; do
      patchShebangs "$f"
    done
```

to `postPatch` might be enough. We need to force python2, though.
