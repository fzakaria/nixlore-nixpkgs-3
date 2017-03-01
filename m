From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager_dmenu: init at unstable-2017-04-13
Date: Wed, 01 Mar 2017 08:19:40 +0000
Message-ID: <23321.rc103630531@nixpkgs.nixlore.dev>
In-Reply-To: <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
References: <23321@nixpkgs.nixlore.dev> <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23321#discussion_r103630531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager_dmenu/default.nix b/pkgs/tools/networking/networkmanager_dmenu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  phases = "unpackPhase installPhase";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp networkmanager_dmenu $out/bin/
> +    wrapProgram $out/bin/networkmanager_dmenu \
> +      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
> +      --prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${pygobject3})"

`pythonPackages.wrapPython` is usually preferred here: you can take a look at `pkgs/tools/bluetooth/blueman/default.nix` on how to use it.
