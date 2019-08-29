From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Thu, 29 Aug 2019 16:39:00 +0000
Message-ID: <66600.rc319166642@nixpkgs.nixlore.dev>
In-Reply-To: <66600.rc317423459@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.rc317423459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r319166642
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  installFlags = "INSTALL_DIR=\${out}/bin";
> +
> +  makeFlags = [ "XZ_SUPPORT=1" ]
> +    ++ stdenv.lib.optional lz4Support "LZ4_SUPPORT=1";
> +
> +  meta = {

Arch seems to think [GPL](https://aur.archlinux.org/packages/sasquatch/) for some reason... but I don't see any justification for that :confused: Maybe you could ask upstream to clarify?
