From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adoptopenjdk-bin: 11.0.3 -> 11.0.5, 8.0.222 -> 8.0.232 [Security fixes]
Date: Sat, 23 Nov 2019 05:03:51 +0000
Message-ID: <70176.rc349858789@nixpkgs.nixlore.dev>
In-Reply-To: <70176.patch.c8d1c8712c9a@nixpkgs.nixlore.dev>
References: <70176@nixpkgs.nixlore.dev> <70176.patch.c8d1c8712c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70176#discussion_r349858789
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
> @@ -28,9 +28,6 @@ let cpuName = stdenv.hostPlatform.parsed.cpu.name;
>      # Remove some broken manpages.
>      rm -rf $out/Home/man/ja*
>  
> -    # for backward compatibility
> -    ln -s $out/Contents/Home $out/jre
> -

Why is this not needed anymore?
