From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add support for default routing
Date: Thu, 09 Nov 2017 05:35:28 +0000
Message-ID: <31250.c343052185@nixpkgs.nixlore.dev>
In-Reply-To: <31250@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250#issuecomment-343052185
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz That seems like a reasonable policy decision from NixOS's perspective. In `wg-quick(8)`, I do the magic thing because that's just a quick and dirty bash script (originally from the examples/ directory!) that isn't supposed to be a real network manager. But in Nix, you really want things to have sensible configuration.

Wondering what kind of configuration nobs you envision for doing the fwmark dance in an optional way. What will their behaviors be? What is a reasonable way to approach that?

I'm interested in seeing what you guys do here, since it will likely be an inspiration of sorts for other network management utilities.
