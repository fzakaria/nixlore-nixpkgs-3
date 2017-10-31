From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce: delay package selection for pulseaudio volume to nixos modules
Date: Tue, 31 Oct 2017 05:30:13 +0000
Message-ID: <23382.c340664319@nixpkgs.nixlore.dev>
In-Reply-To: <23382@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382#issuecomment-340664319
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add something to effect of `config.nixpkgs.pulseaudio = lib.mkDefault config.hardware.pulseaudio.enable;` to NixOS configuration, that'd ensure reverse compatibility. It's true that without proper care, PulseAudio is broken on Xfce desktops by default.
