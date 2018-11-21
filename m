From: "daniels" <daniels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsv: Add darwin.Security as dependency on MacOS
Date: Wed, 21 Nov 2018 19:13:36 +0000
Message-ID: <50836.rc235510495@nixpkgs.nixlore.dev>
In-Reply-To: <50836.rc235203610@nixpkgs.nixlore.dev>
References: <50836@nixpkgs.nixlore.dev> <50836.rc235203610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50836#discussion_r235510495
X-GitHub-Login: daniels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xsv/default.nix b/pkgs/tools/text/xsv/default.nix
> @@ -13,6 +13,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "1qk5wkjm3d4dz5fldlq7rjlm602v0l04hxrbar2j6vhcz9w2r4n6";
>  
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin pkgs.darwin.Security;

Thanks, it should be fixed now. Especially nice with a template to follow, I assumed I should pass it from somewhere, but had no idea where. (Also probably would have been surprised by the need for a different attribute path?)
