From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 05:54:06 +0000
Message-ID: <88127.rc427045934@nixpkgs.nixlore.dev>
In-Reply-To: <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev> <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#discussion_r427045934
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -30,35 +30,62 @@
> [...]
> +    substituteInPlace libhb/module.defs \
> +      --replace /usr/include/libxml2 ${libxml2.dev}/include/libxml2
> +
> +    # Force using nixpkgs dependencies
> +    sed -i '/MODULES += contrib/d' make/include/main.defs
> +    sed -e 's/^[[:space:]]*\(meson\|ninja\|nasm\)[[:space:]]*= ToolProbe.*$//g' \
> +        -e '/    ## Additional library and tool checks/,/    ## MinGW specific library and tool checks/d' \
> +        -i make/configure.py

This is hard to read. Can we have this as patches instead?
