From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.4.0 -> unstable-2020-01-05
Date: Wed, 08 Jan 2020 01:57:48 +0000
Message-ID: <75413.rc364035150@nixpkgs.nixlore.dev>
In-Reply-To: <75413.rc357459947@nixpkgs.nixlore.dev>
References: <75413@nixpkgs.nixlore.dev> <75413.rc357459947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75413#discussion_r364035150
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20577,7 +20578,9 @@ in
>      ffmpeg = ffmpeg_2;
>    };
>  
> -  pcsx2 = pkgsi686Linux.callPackage ../misc/emulators/pcsx2 { };
> +  pcsx2 = pkgsi686Linux.callPackage ../misc/emulators/pcsx2 {

```
CMake Error at cmake/BuildParameters.cmake:176 (message):


          The code for x86_64 support is not ready yet.
          For now compile with -DCMAKE_TOOLCHAIN_FILE=cmake/linux-compiler-i386-multilib.cmake
          or with
          --cross-multilib passed to build.sh
```

Doesn't look like it.
