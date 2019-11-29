From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: android licenses
Date: Fri, 29 Nov 2019 11:11:49 +0000
Message-ID: <67661.rc352087169@nixpkgs.nixlore.dev>
In-Reply-To: <67661.rc352049042@nixpkgs.nixlore.dev>
References: <67661@nixpkgs.nixlore.dev> <67661.rc352049042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67661#discussion_r352087169
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -254,6 +257,10 @@ rec {
>        do
>            ln -s $i $out/bin
>        done
> +
> +      # create license files in top sdk path
> +      mkdir $out/licenses
> +      ${builtins.concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (k: v: "echo -e '\n${v}' > $out/licenses/${k}") licenses))}

@dicearr I didn't manage to work my react-native with that, but I found adding this license stuff just progressed me a little further so wanted to share. I didn't try accept_licnese though.

Would you mind sharing your setup for local dev / emulator and releasing process? Currently I'm using docker with openjdk to provide this environments as I didn't mange to do it in Nix, I emulator from nix though. 
If you have this working I would be happy to document it and put in NixOS docs as this stuff is not very well described.
