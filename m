From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix Python support
Date: Sun, 22 Sep 2019 08:36:51 +0000
Message-ID: <69234.rc326889690@nixpkgs.nixlore.dev>
In-Reply-To: <69234.patch.8d090821da5c@nixpkgs.nixlore.dev>
References: <69234@nixpkgs.nixlore.dev> <69234.patch.8d090821da5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69234#discussion_r326889690
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -12,14 +12,14 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
>      patchShebangs pylibfdt/
>    '';
>  
> -  makeFlags = lib.optionals (!pythonSupport) [ "NO_PYTHON=1" ];
> +  makeFlags = [ "PYTHON=python" ];
>    installFlags = [ "INSTALL=install" "PREFIX=$(out)" "SETUP_PREFIX=$(out)" ];

I know you didnt change it, but now would be the time
```suggestion
  installFlags = [ "INSTALL=install" "PREFIX=${placeholder "out"}" "SETUP_PREFIX=${placeholder "out"}" ];
```
