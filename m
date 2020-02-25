From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Tue, 25 Feb 2020 19:11:53 +0000
Message-ID: <79975.c591018699@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-591018699
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same issue when I was trying to update `pkgs.cargo-make` to [`0.28.0`](https://github.com/sagiegurari/cargo-make/releases/tag/0.28.0) on NixOS. @bhipple do you have an idea how this might be fixed (or have some pointers for me how to debug this)? Unfortunately I didn't have the time yet to take a closer look.

I'd like to mention though that I'm now pretty much against #79981 (backport of the fetchCargo-changes to 20.03) as we keep finding issues and I really think that we should leave this on nixos-unstable until 20.09 for further testing (please don't take this personally, I'm still in favor of the actual idea, I just think we should give it more time to stabilize on nixos-unstable).
