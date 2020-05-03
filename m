From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: added patch for fixing path `/usr/share/misc/usb.ids`
Date: Sun, 03 May 2020 23:32:08 +0000
Message-ID: <86660.rc419174891@nixpkgs.nixlore.dev>
In-Reply-To: <86660.rc419168566@nixpkgs.nixlore.dev>
References: <86660@nixpkgs.nixlore.dev> <86660.rc419168566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86660#discussion_r419174891
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -19,6 +19,11 @@ buildGoPackage rec {
>      sha256 = "0sxkyjayn7yyiy9kvbdlpkl58lwsl2rhlxnncg628f2kad2zgkdx";
>    };
>  
> +  patchPhase = ''

usually it's better not to override the whole `patchPhase` because it may conflict with `patches`
