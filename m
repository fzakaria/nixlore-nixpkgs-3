From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Tue, 14 Jan 2020 19:45:02 +0000
Message-ID: <76180.rc366537544@nixpkgs.nixlore.dev>
In-Reply-To: <76180.rc360721354@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev> <76180.rc360721354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#discussion_r366537544
X-GitHub-Login: IvarWithoutBones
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

Should now all be working with `autoPatchelfHook`.
