From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35, python36: fix reading large files on darwin
Date: Sat, 28 Apr 2018 11:06:02 +0000
Message-ID: <39627.rc184849894@nixpkgs.nixlore.dev>
In-Reply-To: <39627.patch.b8917dc0f3d8@nixpkgs.nixlore.dev>
References: <39627@nixpkgs.nixlore.dev> <39627.patch.b8917dc0f3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39627#discussion_r184849894
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
> @@ -67,6 +67,12 @@ in stdenv.mkDerivation {
>    patches = [
>      ./no-ldconfig.patch
>      ./ld_library_path.patch
> +  ] ++ optionals stdenv.isDarwin [
> +    # Fix for https://bugs.python.org/issue24658
> +    (fetchpatch {
> +      url = "https://bugs.python.org/file45178/issue24658-3-3.6.diff";

Is this url stable? I mean, is it likely that the author will update it?
