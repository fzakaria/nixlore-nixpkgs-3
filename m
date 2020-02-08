From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution repeatedly prompts for password
Date: Sat, 08 Feb 2020 00:46:21 +0000
Message-ID: <79075.c583676907@nixpkgs.nixlore.dev>
In-Reply-To: <79075@nixpkgs.nixlore.dev>
References: <79075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79075#issuecomment-583676907
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know of anything like this in nixpkgs.
In general if a program needs some non-trivial configuration or has to interact with some other software a NixOS module is written for it, not the way around.  I'm sure a derivation could be made to signal that it needs some service (using something like `.passthru`) but it's not so clear how and when the system should react to this. Nix would have to

1. detect is being run on NixOS (because the package could be built and run on any other distro, darwin, BSD...)
2. generate NixOS configuration that enables the service
3. trigger a rebuild and activate the configuration

But when would it do all of this? Definitely not after the package is built (you don't want you system to change when just testing a package), maybe after it's installed in the system or in your Nix profile but it won't work for a nix-shell.

So, I don't think it's impossible but this looks pretty complicated and would require changes in Nix and NixOS.
