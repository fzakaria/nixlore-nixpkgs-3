From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-utax: init at 20140115
Date: Tue, 08 May 2018 07:03:02 +0000
Message-ID: <40152.rc186633719@nixpkgs.nixlore.dev>
In-Reply-To: <40152.patch.98501d065883@nixpkgs.nixlore.dev>
References: <40152@nixpkgs.nixlore.dev> <40152.patch.98501d065883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40152#discussion_r186633719
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/utax/default.nix b/pkgs/misc/cups/drivers/utax/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  archdir = if stdenv.hostPlatform.system == "x86_64-linux" then "64bit"
> +       else if stdenv.hostPlatform.system == "i686-linux"   then "32bit"
> +       else throw "Error: Platform '${stdenv.hostPlatform.system}' not supported, currently Linux i686/x86_64 only";
> +
> +  buildPhase = ''
> +    # patch kyofilter_B
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "LP 3335_LP 4335 series/$archdir/EU/English/kyofilter_B"
> +    patchelf --set-rpath ${cups.lib}/lib "LP 3335_LP 4335 series/$archdir/EU/English/kyofilter_B"

`autoPatchelfHook` might also work here.
