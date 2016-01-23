From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d -> No space left on device
Date: Sat, 23 Jan 2016 10:23:43 +0000
Message-ID: <12559.c174168696@nixpkgs.nixlore.dev>
In-Reply-To: <12559@nixpkgs.nixlore.dev>
References: <12559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12559#issuecomment-174168696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The disk usage is rather case-by-case. Unlike other distros, we don't really have a "default desktop configuration.nix" or something like that. We could post some examples of disk requirements, though. We do have the up-to-date data on Hydra:
- KDE: http://hydra.nixos.org/job/nixos/release-15.09/nixos.closures.kde.x86_64-linux/latest#tabs-details
- Xfce: http://hydra.nixos.org/job/nixos/release-15.09/nixos.closures.xfce.x86_64-linux/latest#tabs-details

IMO 20 GB _is_ enough if one doesn't keep many generations but that depends on personal preference. (I personally use ~115 GB partition for /nix even while I test mass-rebuild changes and keep some old generations.)
