From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix nixos-rebuild.sh to depend on Nix
Date: Mon, 30 Jun 2014 08:23:59 +0000
Message-ID: <2888.c47506011@nixpkgs.nixlore.dev>
In-Reply-To: <2888@nixpkgs.nixlore.dev>
References: <2888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2888#issuecomment-47506011
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you did a store upgrade, then you'd get a new version of this shell script too with reference to your new nix.  This is a dependency, this script depends on nix.  By recording this dependency correctly we get the automatic handling that is already so good in the whole nix ecosystem.

Store upgrade is another thing.

It is when you build an updated Nix that uses a new store layout and ran
it (perhaps to build a package depending on the Nix features not in your
current Nix version; you have to do this as root to bypass the daemon). 
Then you need this newer Nix for nixos-rebuild, too.

Store schema upgrades are rare, but they do happen.
