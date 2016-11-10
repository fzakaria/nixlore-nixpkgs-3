From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:50:30 +0000
Message-ID: <16540.rc87396503@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87328918@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87328918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87396503
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
> @@ -0,0 +1,64 @@
> [...]
> +  xcconfig = writeText "nix.xcconfig" ''
> +SDKROOT=${sdkName}
> +  '';
> +
> +in
> +
> +stdenv.mkDerivation {
> +  name = "xcbuild-wrapper";

I wouldn't bother 😄
