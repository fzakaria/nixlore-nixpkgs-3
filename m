From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: enable qtwayland
Date: Tue, 06 Nov 2018 01:29:44 +0000
Message-ID: <49806.rc230974649@nixpkgs.nixlore.dev>
In-Reply-To: <49806.patch.4d26a57d50d8@nixpkgs.nixlore.dev>
References: <49806@nixpkgs.nixlore.dev> <49806.patch.4d26a57d50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49806#discussion_r230974649
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
> @@ -21,9 +24,9 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libpthreadstubs libxcb libXdmcp
> +    qtsvg qttools qtwebengine qtx11extras
>      kwallet
> -    qtsvg qtwebengine qtx11extras
> -  ];
> +  ] ++ lib.optional stdenv.isLinux [ qtwayland ];

```suggestion
  ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
```

or 

```suggestion
  ] ++ lib.optional stdenv.isLinux qtwayland;
```
