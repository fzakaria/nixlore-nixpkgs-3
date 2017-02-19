From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix search paths in suid processes
Date: Sun, 19 Feb 2017 21:43:59 +0000
Message-ID: <23003.c280951745@nixpkgs.nixlore.dev>
In-Reply-To: <23003@nixpkgs.nixlore.dev>
References: <23003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23003#issuecomment-280951745
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break nix-built packages that use Vulkan and run on non-NixOS in situations where the XDG vars are unset of unavailable for security reasons. This is a corner case of a corner case that we already don't support very well, so IMO it shouldn't block, but if anyone knows an easy way to omit the second element of cmakeFlags on non-NixOS, that would be an improvement.
