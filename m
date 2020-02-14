From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fixed QT problem
Date: Fri, 14 Feb 2020 23:35:32 +0000
Message-ID: <80144.rc379689767@nixpkgs.nixlore.dev>
In-Reply-To: <80144.patch.3f488a76df4c@nixpkgs.nixlore.dev>
References: <80144@nixpkgs.nixlore.dev> <80144.patch.3f488a76df4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80144#discussion_r379689767
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/inspectrum/default.nix b/pkgs/applications/radio/inspectrum/default.nix
> @@ -19,7 +21,7 @@ stdenv.mkDerivation {
>      sha256 = "1fvnr8gca25i6s9mg9b2hyqs0zzr4jicw13mimc9dhrgxklrr1yv";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ pkgconfig wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ pkgconfig ];
```

is automatically added
