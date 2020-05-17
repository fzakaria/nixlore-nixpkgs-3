From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 17:02:10 +0000
Message-ID: <75435.rc426282729@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426282729
X-GitHub-Login: jtojnar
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

This will super-likely lead to a python mismatch. Add it to `python-packages.nix` as `pypamtest` and override the python there, see for example:

https://github.com/NixOS/nixpkgs/blob/28c2c0156da98dbe553490f904da92ed436df134/pkgs/top-level/python-packages.nix#L3059-L3075
