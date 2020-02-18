From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] nixos/release-combined; migrate constituents list to strings
Date: Tue, 18 Feb 2020 18:19:03 +0000
Message-ID: <80454.c587602628@nixpkgs.nixlore.dev>
In-Reply-To: <80454@nixpkgs.nixlore.dev>
References: <80454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80454#issuecomment-587602628
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed `tested` in `release-combined` is returning some nested lists, which `nix eval-hydra-jobs` doesn't support:
```
$ nix eval --json --file nixos/release-combined.nix tested.constituents | jq .
[
  "nixos.channel",
  [
    "nixos.dummy.x86_64-linux"
  ],
  [
    "nixos.manual.x86_64-linux"
  ],
...
```
Could you `flatten` the list?
