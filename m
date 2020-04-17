From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: cleanup
Date: Fri, 17 Apr 2020 07:35:20 +0000
Message-ID: <85414.rc410044583@nixpkgs.nixlore.dev>
In-Reply-To: <85414.rc410032352@nixpkgs.nixlore.dev>
References: <85414@nixpkgs.nixlore.dev> <85414.rc410032352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85414#discussion_r410044583
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
> @@ -28,28 +25,26 @@ let
> [...]
> +  vendorPath = "${goPackagePath}/vendor/github.com/containers/image/v5";
> +
>  in
>  buildGoPackage {
>    pname = "skopeo";
>    inherit version;
> -  inherit src goPackagePath;
> +  inherit src goPackagePath vendorPath;

Fixed.
