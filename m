From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mba6x_bl: init at 2016-02-12
Date: Sun, 06 Mar 2016 20:31:07 +0000
Message-ID: <13688.c192983364@nixpkgs.nixlore.dev>
In-Reply-To: <13688@nixpkgs.nixlore.dev>
References: <13688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13688#issuecomment-192983364
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something like:
> 
> hardware.backlight.enable # enable generic backlight control
> hardware.backlight.macbookAir6xSupport # enables specific device drivers
> hardware.backlight.samsungWhateverSupport # or workarounds

It would be nice to have a general framework for these kind of hardware specific packages. Another alternative is to leave the actual driver be in nixpkgs, but drop the module support. The use of the driver could then be documented in something like [https://github.com/ehmry/nixos-hardware](https://github.com/ehmry/nixos-hardware).
