From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diffoscope: 29 -> 44
Date: Sat, 02 Jan 2016 03:50:14 +0000
Message-ID: <11992.c168361738@nixpkgs.nixlore.dev>
In-Reply-To: <11992@nixpkgs.nixlore.dev>
References: <11992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11992#issuecomment-168361738
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it's not currently even depending on everything that it could be (since a bunch aren't packaged in NixOS)! Most of the dependencies are optional though, so you could just comment out/override to `null` anything you don't need in `propagatedBuildInputs`. In fact, maybe it'd be useful to add a `diffoscope-full` (i.e. what it currently is) and then make the plain `diffoscope` depend only on say, those tools that are only needed to diff the NixOS LiveCD images or the `nixos.closures.*` derivations in `release.nix'
