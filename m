From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Mon, 07 Jun 2021 01:07:16 +0000
Message-ID: <77868.rc646216463@nixpkgs.nixlore.dev>
In-Reply-To: <77868.rc396097337@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.rc396097337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r646216463
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  '';
> +  postPatch = ''
> +    substituteInPlace dracut.sh \
> +      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
> +    substituteInPlace lsinitrd.sh \
> +      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
> +  '';
> +  postFixup = ''

I think the derivation should be as pure as possible to ensure that if I package `dracut` in a docker container it should have everything.
