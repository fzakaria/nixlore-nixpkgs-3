From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix issue #23794
Date: Sun, 12 Mar 2017 17:03:02 +0000
Message-ID: <23795.c285958196@nixpkgs.nixlore.dev>
In-Reply-To: <23795@nixpkgs.nixlore.dev>
References: <23795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23795#issuecomment-285958196
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti the reason for the intersect is that `configuration-nix` really shouldn't *add* any packages to the set. Imagine you're using `configuration-nix` with some other pkg set, that contains only a subset of the packages in nixpkgs. Then `configuration-nix` will add all packages that have overrides in nixpkgs, but all of those packages evaluate to a failure because `super.pkg` does not exist.
