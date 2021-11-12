From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vbam: add wxWidgets GUI
Date: Fri, 12 Nov 2021 16:50:10 +0000
Message-ID: <76617.rc748438711@nixpkgs.nixlore.dev>
In-Reply-To: <76617.patch.ec36525c4ca1@nixpkgs.nixlore.dev>
References: <76617@nixpkgs.nixlore.dev> <76617.patch.ec36525c4ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76617#discussion_r748438711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
> @@ -35,23 +41,25 @@ stdenv.mkDerivation rec {
> [...]
> -    "-DENABLE_WX='false'"
> -    "-DENABLE_SDL='true'"
> -  ];
> +  ] ++ (if !enableWx
> +        then [ "-DENABLE_WX='false'"
> +               "-DENABLE_SDL='true'"
> +             ]
> +        else [ "-DENABLE_WX='true'" ]);

```suggestion
  ] ++ (if !enableWx
    then [ "-DENABLE_WX='false'"
      "-DENABLE_SDL='true'"
    ] else [
      "-DENABLE_WX='true'" 
    ]);
```
