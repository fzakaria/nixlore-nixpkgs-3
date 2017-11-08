From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add support for default routing
Date: Wed, 08 Nov 2017 04:50:24 +0000
Message-ID: <31250.rc149575200@nixpkgs.nixlore.dev>
In-Reply-To: <31250.patch.822521334809@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev> <31250.patch.822521334809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250#discussion_r149575200
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -63,6 +63,8 @@ let
>      postInstall = ''
>        substituteInPlace $out/lib/systemd/system/wg-quick@.service \
>          --replace /usr/bin $out/bin
> +      substituteAll ${./wg-default.sh} "$out"/bin/wg-default
> +      chmod a+x "$out"/bin/wg-default

`wg-default` is not appropriate as a name. See earlier comment.
