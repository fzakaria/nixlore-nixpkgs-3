From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Mon, 01 Jun 2020 17:53:09 +0000
Message-ID: <88012.rc433393135@nixpkgs.nixlore.dev>
In-Reply-To: <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r433393135
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    export MOZ_NOSPAM=1
> +    export HOME=$PWD # Needed by ccache
> +
> +    cp $src/doc/mozconfig.example $MOZCONFIG
> +    # Need to modify it
> +    chmod 644 $MOZCONFIG
> +
> +    substituteInPlace $MOZCONFIG

Missed a newline escape.
```suggestion
    substituteInPlace $MOZCONFIG \
```
