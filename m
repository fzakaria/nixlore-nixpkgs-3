From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Wed, 22 Jan 2020 21:19:19 +0000
Message-ID: <78189.rc369808878@nixpkgs.nixlore.dev>
In-Reply-To: <78189.rc369551076@nixpkgs.nixlore.dev>
References: <78189@nixpkgs.nixlore.dev> <78189.rc369551076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189#discussion_r369808878
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rar2fs/default.nix b/pkgs/tools/filesystems/rar2fs/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [ fuse ];
> +
> +  configureFlags = [
> +    "--with-unrar=/build/unrar/"
> +    "--with-unrar-lib=/build/unrar/"
> +  ];
> +
> +  src = fetchurl {

When introducing 
```
  src = fetchFromGitHub {
    owner = "hasse69";
    repo = "rar2fs";
    rev = "b6d1d42952d8ec7153bc1c859de88b288cf6b5d6";
    sha256 = "0fmdqrs5yvn89ngc26vj5ggnalpwrdm8pdcfszw1wflh78hvd8kb";
  };
```
 it seems the working dir is `/build/source` instead of `/build/rar2fs-1.28.0` and it can't find the configure script
```
configuring
no configure script, doing nothing
```
as opposed to
```
configuring
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/wbwmdlmqys0gv311iylwifjq6wd5wiy0-rar2fs-1.28.0 --with-unrar=/build/unrar/ --with-unrar-lib=/build/unrar/
```

Any thoughts?
