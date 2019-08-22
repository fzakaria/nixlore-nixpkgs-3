From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dolphin-emu fixes and updates
Date: Thu, 22 Aug 2019 07:12:38 +0000
Message-ID: <67235.rc316526777@nixpkgs.nixlore.dev>
In-Reply-To: <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
References: <67235@nixpkgs.nixlore.dev> <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67235#discussion_r316526777
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -50,14 +50,14 @@ in stdenv.mkDerivation rec {
> [...]
>      "-DDOLPHIN_WC_BRANCH=master"
> -  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +  ] ++ lib.optionals stdenv.isDarwin [
>      "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
>    ];
>  
>    # - Allow Dolphin to use nix-provided libraries instead of building them
>    preConfigure = ''

```suggestion
  postPatch = ''
```

this is technically patching the code
