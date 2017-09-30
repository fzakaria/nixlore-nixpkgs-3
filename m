From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 11:47:41 +0000
Message-ID: <29949.rc142004523@nixpkgs.nixlore.dev>
In-Reply-To: <29949.rc142004387@nixpkgs.nixlore.dev>
References: <29949@nixpkgs.nixlore.dev> <29949.rc142004387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142004523
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -215,6 +215,30 @@ let
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ittner";
> +      repo = "lua-iconv";
> +      rev = "e8d34024a6b185a759733915f116cc5588550261";
> +      sha256 = "0rd76966qlxfp8ypkyrbif76nxnm1acclqwfs45wz3972jsk654i";
> +    };
> +
> +    buildInputs = [];

If you need ~~this and the latter~~ `preBuild` to override `buildLuaPackage` defaults, just don't use `buildLuaPackage`.
