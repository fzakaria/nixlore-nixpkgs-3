From: "dmeijboom" <dmeijboom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/update and fix pulumi
Date: Fri, 06 Mar 2020 17:49:29 +0000
Message-ID: <81879.rc389051106@nixpkgs.nixlore.dev>
In-Reply-To: <81879.rc389037055@nixpkgs.nixlore.dev>
References: <81879@nixpkgs.nixlore.dev> <81879.rc389037055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81879#discussion_r389051106
X-GitHub-Login: dmeijboom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -17,9 +17,10 @@ in stdenv.mkDerivation {
>    installPhase = ''
>      mkdir -p $out/bin
>      cp * $out/bin/
> +    wrapProgram $out/bin/pulumi --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib"

I tried that but it didn't work. Maybe I was doing something wrong but when I ran "ldd" against the binary it didn't show libstdc++. The error happened at runtime while running it against a python project. It looked like it was trying to load the library at that stage. Not sure though, no expert on Nix nor Pulumi 😅
