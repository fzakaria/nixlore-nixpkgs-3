From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix search paths in suid processes
Date: Sun, 19 Feb 2017 22:12:07 +0000
Message-ID: <23003.c280953686@nixpkgs.nixlore.dev>
In-Reply-To: <23003@nixpkgs.nixlore.dev>
References: <23003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23003#issuecomment-280953686
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change specifically disables the fallback search of `/usr/share`. AFAIK every distribution sets `XDG_DATA_DIRS` such that this will not be an issue most of the time, but the fallback is outright *wrong* on non-NixOS. Maybe that's a case for making such distinguishing possible.
