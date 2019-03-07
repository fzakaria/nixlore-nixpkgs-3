From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Thu, 07 Mar 2019 19:54:21 +0000
Message-ID: <56988.rc263542285@nixpkgs.nixlore.dev>
In-Reply-To: <56988.rc263218857@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev> <56988.rc263218857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#discussion_r263542285
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -37,32 +37,6 @@ in
> [...]
>      (mkIf (xcfg.enable && cfg.enable) {
> -      services.xserver.desktopManager.session = singleton {
> -        name = "plasma5";
> -        bgSupport = true;
> -        start = ''
> -          # Load PulseAudio module for routing support.
> -          # See http://colin.guthr.ie/2009/10/so-how-does-the-kde-pulseaudio-support-work-anyway/
> -          ${optionalString config.hardware.pulseaudio.enable ''

I think we can drop this, if you look here: https://bugs.freedesktop.org/show_bug.cgi?id=95104
