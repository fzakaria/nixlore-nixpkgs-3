From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce: delay package selection for pulseaudio volume to nixos modules
Date: Tue, 31 Oct 2017 05:32:30 +0000
Message-ID: <23382.c340664625@nixpkgs.nixlore.dev>
In-Reply-To: <23382@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382#issuecomment-340664625
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PulseAudio is a per-user daemon, so it's a bad idea to *only* use `config.hardware.pulseaudio.enable` to decide this. Making it a default if `config.hardware.libinput.enable` is on is a good idea, though.
