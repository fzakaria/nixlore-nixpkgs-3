From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: fix qt wrapper
Date: Mon, 09 Sep 2019 14:14:12 +0000
Message-ID: <68309.rc322265598@nixpkgs.nixlore.dev>
In-Reply-To: <68309.rc322014033@nixpkgs.nixlore.dev>
References: <68309@nixpkgs.nixlore.dev> <68309.rc322014033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68309#discussion_r322265598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -30,6 +30,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0gi4a73szaa8iz5q1gxgpsnyvhhghcfqm6bfwwxbix4m5csbfgh9";
>    };
>  
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook ];

> Unfortunately the wrapQtAppsHook only wraps ELF files and $out/bin/sonic-pi is a shell script. So I still had to manually wrap the "binary" with in fixup.

Correct, and I actually updated the docs to mention this.https://github.com/NixOS/nixpkgs/commit/d10639517127cee2c9bf96f899b3db77edbfd9c3. Think the link I gave was an old build of the unstable manual.
