From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 20 Oct 2016 13:01:32 +0000
Message-ID: <16540.rc84276460@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r84276460
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -564,12 +564,12 @@ stdenv.mkDerivation {
>      mkdir -p $out/
>      cd $out/
>  
> -    /usr/bin/plutil -convert xml1 -o Info.plist ${writeText "Info.plist" (builtins.toJSON Info)}
> -    /usr/bin/plutil -convert xml1 -o version.plist ${writeText "version.plist" (builtins.toJSON Version)}
> +    plutil -convert xml1 -o Info.plist ${writeText "Info.plist" (builtins.toJSON Info)}

How does this work? I thought the xcbuild one didn't support JSON yet?
