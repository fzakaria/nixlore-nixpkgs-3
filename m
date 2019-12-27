From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Fri, 27 Dec 2019 21:46:55 +0000
Message-ID: <76180.rc361750986@nixpkgs.nixlore.dev>
In-Reply-To: <76180.rc360721354@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev> <76180.rc360721354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#discussion_r361750986
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      libglvnd
> +      stdenv.cc.cc.lib
> +      ];
> +  in ''
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}" \
> +      $out/bin/Pentablet_Driver

Could you try?
