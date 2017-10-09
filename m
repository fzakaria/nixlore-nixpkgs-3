From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Mon, 09 Oct 2017 16:50:08 +0000
Message-ID: <29954.rc143522472@nixpkgs.nixlore.dev>
In-Reply-To: <29954.rc143519703@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev> <29954.rc143519703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#discussion_r143522472
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -213,15 +241,24 @@ let
> [...]
>      name = "lua-iconv-${version}";
>      version = "7";
> +
>      src = fetchFromGitHub {
>        owner = "ittner";
>        repo = "lua-iconv";
> -      rev = "e8d34024a6b185a759733915f116cc5588550261";
> +      rev = name;

Since the commit hash was tagged with that, it's simpler to just use the tag name instead. This is the usual case with most other nix package expressions, since the upstream authors usually follow the same pattern for naming new releases and tags, updating a package is usually a simple change to `version` and the `src.sha256`. Usually tags never move so it's fine. Does that explain?

If you want I could revert this but it would be irregular. In fact I'm surprised I didn't pick this up when reviewing https://github.com/NixOS/nixpkgs/pull/29949.
