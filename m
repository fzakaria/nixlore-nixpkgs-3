From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 20:40:38 +0000
Message-ID: <16540.rc87481041@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87396071@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87396071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87481041
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,170 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "nixpkgs.platform";
> +  buildInputs = [ xcbuild ];
> +  buildCommand = ''
> +    mkdir -p $out/
> +    cd $out/
> +
> +    plutil -convert xml1 -o Info.plist ${writeText "Info.plist" (builtins.toJSON Info)}

That sounds like a good idea!
