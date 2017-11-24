From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Load libinput xorg config correctly
Date: Fri, 24 Nov 2017 01:14:56 +0000
Message-ID: <31995.rc152884927@nixpkgs.nixlore.dev>
In-Reply-To: <31995.patch.ed9dc1f18780@nixpkgs.nixlore.dev>
References: <31995@nixpkgs.nixlore.dev> <31995.patch.ed9dc1f18780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31995#discussion_r152884927
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -198,6 +198,13 @@ in {
>  
>      environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
>  
> +    environment.etc = [
> +      (let cfgPath = "/X11/xorg.conf.d/40-libinput.conf"; in {
> +        source = pkgs.xorg.xf86inputlibinput.out + "/share" + cfgPath;
> +        target = cfgPath;

This works, but `target` is not expected to start with `/`.
