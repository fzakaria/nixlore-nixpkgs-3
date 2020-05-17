From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 19:41:48 +0000
Message-ID: <75435.rc426297037@nixpkgs.nixlore.dev>
In-Reply-To: <75435.rc426282729@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.rc426282729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426297037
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

`libpam-wrapper` is made for testing only. I will try to split it later if that's not a blocker :)
