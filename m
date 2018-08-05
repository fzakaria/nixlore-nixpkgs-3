From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackpoint: Make the device name configurable
Date: Sun, 05 Aug 2018 21:39:04 +0000
Message-ID: <44058.rc207749203@nixpkgs.nixlore.dev>
In-Reply-To: <44058.rc207748428@nixpkgs.nixlore.dev>
References: <44058@nixpkgs.nixlore.dev> <44058.rc207748428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44058#discussion_r207749203
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
> @@ -68,20 +77,20 @@ with lib;
> [...]
>      })
>  
>      (mkIf (cfg.emulateWheel) {
>        services.xserver.inputClassSections =
>          [''
>          Identifier "Trackpoint Wheel Emulation"
> -          MatchProduct "${if cfg.fakeButtons then "PS/2 Generic Mouse" else "ETPS/2 Elantech TrackPoint|Elantech PS/2 TrackPoint|TPPS/2 IBM TrackPoint|DualPoint Stick|Synaptics Inc. Composite TouchPad / TrackPoint|ThinkPad USB Keyboard with TrackPoint|USB Trackpoint pointing device|Composite TouchPad / TrackPoint"}"
> +          MatchProduct "${if cfg.fakeButtons then "PS/2 Generic Mouse" else "ETPS/2 Elantech TrackPoint|Elantech PS/2 TrackPoint|${cfg.device}|DualPoint Stick|Synaptics Inc. Composite TouchPad / TrackPoint|ThinkPad USB Keyboard with TrackPoint|USB Trackpoint pointing device|Composite TouchPad / TrackPoint"}"

Hmm alright, but then I think it would make more sense to *append* cfg.device to this list instead of replacing the previously fixed entry. Then the old entry will surely always still be there, which makes sense, because it's compatible, even if cfg.device is set differently.
