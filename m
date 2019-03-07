From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Thu, 07 Mar 2019 02:42:14 +0000
Message-ID: <56988.rc263218857@nixpkgs.nixlore.dev>
In-Reply-To: <56988.patch.763b75b2ca02@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev> <56988.patch.763b75b2ca02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#discussion_r263218857
X-GitHub-Login: worldofpeace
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

Are all the extra things in here not needed?

If not you can maybe do something like https://github.com/NixOS/nixpkgs/blob/1a66e1dd276940e9666ff5fee1f1a739f3a55736/nixos/modules/services/x11/desktop-managers/pantheon.nix#L80
