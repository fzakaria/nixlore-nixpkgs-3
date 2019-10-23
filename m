From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Wed, 23 Oct 2019 14:34:05 +0000
Message-ID: <71791.c545473824@nixpkgs.nixlore.dev>
In-Reply-To: <71791@nixpkgs.nixlore.dev>
References: <71791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71791#issuecomment-545473824
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know you can use e.g. the following?
```nix
import ./release-lib.nix {
  supportedSystems = [ "x86_64-darwin" ];
  nixpkgsArgs = { system = "x86_64-darwin"; };
}
```
Along with whatever Nixpkgs config you want in `nixpkgsArgs`.

Generally I think we should avoid impurities like `builtins.currentSystem`, however, here it seems to make sense to me, as that function seems to be intended to be used when testing for the current system.
