From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Thu, 19 Dec 2019 12:10:52 +0000
Message-ID: <75435.rc359829229@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r359829229
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,40 +1,38 @@
> [...]
>    pname = "fprintd";
> -  version = "0.9.0";
> +  version = "1.90";
>  
> -  src = fetchurl {
> -    url = "https://gitlab.freedesktop.org/libfprint/fprintd/uploads/9dec4b63d1f00e637070be1477ce63c0/fprintd-${version}.tar.xz";
> -    sha256 = "182gcnwb6zjwmk0dn562rjmpbk7ac7dhipbfdhfic2sn1jzis49p";
> +  src = fetchgit {

You can use `fetchFromGitLab`.
