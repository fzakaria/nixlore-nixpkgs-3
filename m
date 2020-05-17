From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 19:29:00 +0000
Message-ID: <75435.rc426295848@nixpkgs.nixlore.dev>
In-Reply-To: <75435.rc426282729@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.rc426282729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426295848
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,42 +1,70 @@
> [...]
>    ];
>  
> +  pythonPath = with python37Packages; [
> +    python-dbusmock
> +    dbus-python
> +    pygobject3
> +    pycairo
> +    libpam-wrapper

Noted, should I simply do an override like:

```nix
  pypamtest = pkgs.libpam-wrapper.override {
    enablePython = true;
    inherit python;
  };
```

Or should I split the output with a `py` one and add the whole `pipe` like `libselinux` ? I may have to patch/substitute some CMake files on `libpam-wrapper` because they always prefix the output path for python with the `CMAKE_INSTALL_PREFIX`.
