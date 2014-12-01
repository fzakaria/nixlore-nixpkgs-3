From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transient failure in nixos installer tests: swap.target unit fails to start
Date: Mon, 01 Dec 2014 08:49:56 +0000
Message-ID: <5193.c65035024@nixpkgs.nixlore.dev>
In-Reply-To: <5193@nixpkgs.nixlore.dev>
References: <5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5193#issuecomment-65035024
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually has nothing to do with btrfs, and all to do with the swap startup unit failing. This happens for all of the installer tests somewhat randomly. I have absolutely no idea why swap would sometimes not come up at boot. From what I can tell, it looks like it is trying to mount the swap partition before the device is available.
