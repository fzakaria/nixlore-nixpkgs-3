From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Grub Update
Date: Fri, 02 May 2014 10:06:28 +0000
Message-ID: <2449.c42012594@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-42012594
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is pretty much in working order. I've added tests for nixos/release.nix within the installer test group. The tests verify that it works in a variety of configurations, using labels, uuids, multiple partition layouts, btrfs plainly, btrfs with subvolumes. I'm only missing zfs tests at this point(maybe related to NixOS/nixos#246). I haven't added these to nixos/release-combined.nix as required dependencies, but this could be added trivially in the future.

@shlevy Could you test if this works for your btrfs setup which relied upon #2456?
