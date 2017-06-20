From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Tue, 20 Jun 2017 17:15:48 +0000
Message-ID: <26165.c309826896@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-309826896
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem... I think the second case is ok but the first one has a problem of `nix-env -p "$profile" --set "$pathToConfig"` being executed whether or not `$pathToConfig/bin/switch-to-configuration boot` succeeds. So if you have:
- `nixos-rebuild switch` which runs out of space on `/boot` (but still mark the new system in the active profile)
- `nix-collect-garbage -d`
- `nixos-rebuild switch` which now as the very first step nukes all the kernels
