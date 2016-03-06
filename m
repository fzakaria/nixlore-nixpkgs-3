From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mba6x_bl: init at 2016-02-12
Date: Sun, 06 Mar 2016 20:22:52 +0000
Message-ID: <13688.c192982040@nixpkgs.nixlore.dev>
In-Reply-To: <13688@nixpkgs.nixlore.dev>
References: <13688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13688#issuecomment-192982040
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm that was my second idea. This option shouldn't be placed in services.

@simonvandel yes you are right. I fast fired. Technically it does not refer to the light program at all. I just like the idea of having it somewhere where it belongs instead of adding another top level option for a specific device that might be unnecessary in future. Something like:

`hardware.backlight.enable` # enable generic backlight control
`hardware.backlight.macbookAir6xSupport` # enables specific device drivers
`hardware.backlight.samsungWhateverSupport` # or workarounds
...

`programs.light` seemed natural to me because it is our only backlight control related option in nixos and might be the right backend for a more general backlight option.
