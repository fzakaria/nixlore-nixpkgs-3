From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:18:00 +0000
Message-ID: <82993.rc398141976@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398141976
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
> @@ -41,7 +41,7 @@ let src = fetchFromGitHub {
>      pname = "ppx_tools";
>      meta = with stdenv.lib; {
>        description = "Tools for authors of ppx rewriters";
> -      homepage = http://www.lexifi.com/ppx_tools;
> +      homepage = https://www.lexifi.com/ppx_tools;

```suggestion
      homepage = "https://www.lexifi.com/ppx_tools";
```
