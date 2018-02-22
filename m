From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulseaudio by default, if sound is enabled
Date: Thu, 22 Feb 2018 02:42:08 +0000
Message-ID: <35292.c367549108@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367549108
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we're at the sound topic: I wonder if it's better to disable sound by default but enable it in the template configuration.nix from nixos-generate-config. This will be a breaking change and hard to detect however, so it could make some desktop users angry that don't explicitly enable sound.

@fpletz We should enable sound if `config.services.xserver.enable` is `true`.
That would be a pretty smooth transition for most people who want sound.
