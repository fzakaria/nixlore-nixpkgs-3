From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Thu, 14 Mar 2019 21:29:23 +0000
Message-ID: <21268.rc265773895@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r265773895
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7350,27 +7280,37 @@ with pkgs;
> [...]
> -  # We can choose:
> -  libcCrossChooser = name: if name == "glibc" then glibcCross
> -    else if name == "uclibc" then uclibcCross
> -    else if name == "msvcrt" then windows.mingw_w64
> -    else if name == "libSystem" then darwin.xcode
> -    else throw "Unknown libc";
> +  libc =
> +    if crossSystem != null

We shouldn't need crossSystem here. Why not just use stdenv.hostPlatform.libc? libc should come from pkgsTargetTarget right?
