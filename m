From: "adamdicarlo" <adamdicarlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Mon, 21 Dec 2026 18:37:47 +0000
Message-ID: <23926.c7922642669@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-7922642669
X-GitHub-Login: adamdicarlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Just last night I hit this and I had to manually clear out some of the oldest initrds and kernel images in `/boot` -- _just_ setting `boot.loader.systemd-boot.configurationLimit = 10;` did not work, because there were 0 bytes left on the (1GB) boot partition.

(I'm on `nixos-unstable` fwiw)
