From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can the commercial version of Qt be installed?
Date: Wed, 24 Oct 2018 00:58:27 +0000
Message-ID: <34183.c432473974@nixpkgs.nixlore.dev>
In-Reply-To: <34183@nixpkgs.nixlore.dev>
References: <34183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34183#issuecomment-432473974
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bunch of proprietary software inside Nixpkgs. The only restriction is that to be in Nixpkgs, the software must be "downloadable" without prompting. (And this not even strictly true with cuDNN which requires the user to download it manually into the `/nix/store` (even though I did find a unattended (undocumented yet official) download of cuDNN solution it has not been integrated into Nixpkgs)).

There's even software in nixpkgs that requires you to pass in a license to utilise. Such as the charles proxy and the sublime text editor. Both of these are in Nixpkgs, but they are not searchable on the https://nixos.org/nixos/packages.html due to political issues. These software often have some amount of utility even when the license is not used, so they represent "trialware" to some extent. The license mechanism is done through Nixpkgs. Instead you either apply the license after installing in some config location, or you use the Nix language to override the derivation and apply the license.

There's also no mechanism for payments because Nixpkgs is not an app-store. I've been pondering this problem of how to make opensource ecosystems like Linux be seamlessly merged with proprietary appstores that most of the world uses (Android has succesfully done this but it's also left all the nice configurability DIYness of Linux behind) . This may result in political/philosophical differences though...
