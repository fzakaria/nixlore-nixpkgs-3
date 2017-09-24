From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sun, 24 Sep 2017 06:18:44 +0000
Message-ID: <29675.c331690066@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331690066
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`error: cannot coerce a function to a string, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/strings.nix:442:44`

I assume `super: let self = super.pkgs` binds `self` to `environment.systemPackages` so I can define a Haskell environment. I'm not sure if I can omit the `self` in `self.haskellPackages` considering I'm installing them globally rather than in a directory with a `default.nix`? Otherwise I don't know how to add other packageOverrides without that binding since it throws an error if I add more than one instance of it.
