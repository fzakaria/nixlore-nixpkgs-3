From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Plasma 5] Reverse/natural scrolling doesn't stick
Date: Thu, 31 Jan 2019 07:30:44 +0000
Message-ID: <51875.c459244561@nixpkgs.nixlore.dev>
In-Reply-To: <51875@nixpkgs.nixlore.dev>
References: <51875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51875#issuecomment-459244561
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jomik reverse scrolling is working for me 19.03pre166987.bc41317e243 (Koi) - perhaps try seeing if the upgrade helps things? can you reproduce in a vm similar to the way this issue https://github.com/NixOS/nixpkgs/issues/47552#issue-365196268 was reproduced? 

I have it set with both the Plasma GUI and configuration.nix `services.xserver.libinput.naturalScrolling = true;` ~~but I do think that the configuration.nix settings are not being respected which is a bummer because I really want my `services.xserver.libinput.tappingDragLock = false;` to be respected.~~ See below.

@samueldr would it make sense to tag this as `topic: qt/kde`? The issue of configuration.nix libinput settings being overwritten is particularly annoying.
