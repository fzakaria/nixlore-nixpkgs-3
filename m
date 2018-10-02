From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP emby: 3.5.2.0 -> 3.5.3.0 and migration from mono to dotnet
Date: Tue, 02 Oct 2018 20:01:47 +0000
Message-ID: <47659.rc222092248@nixpkgs.nixlore.dev>
In-Reply-To: <47659.rc221981681@nixpkgs.nixlore.dev>
References: <47659@nixpkgs.nixlore.dev> <47659.rc221981681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659#discussion_r222092248
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -21,26 +21,22 @@ stdenv.mkDerivation rec {
> [...]
> +    rm -rf {electron,runtimes}
>    '';
>  
>    installPhase = ''
> -    mkdir -p "$out/bin"
> -    cp -r * "$out/bin"
> +    install -dm 755 "$out/usr/lib/emby-server"
> +    cp -r * "$out/usr/lib/emby-server"

I have tested the build and there are no unwanted files in the result directory.
It seams I have misunderstood the origin of the problem in the other issue:
I assumed that the env-vars file is created as part of the setup for every build, but it is not. Also it seams to be not required, that an archive contains a directory for the files first. I will have to look at why it is again.
So I am sorry for adding this confusion.
Edit: :man_facepalming:  Found my stupid mistake: The new zip file is organized in the expected manner. There is only one subdirectory named `system`, so everything works out.
