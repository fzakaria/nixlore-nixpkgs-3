From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Sat, 04 Feb 2017 22:04:29 +0000
Message-ID: <22285.rc99476213@nixpkgs.nixlore.dev>
In-Reply-To: <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99476213
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/glee/default.nix b/pkgs/tools/graphics/glee/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  preInstall = ''
> +    sed -i 's/readme/Readme/' cmake_install.cmake
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "GL Easy Extension Library.";

Descriptions should not end with a period.
