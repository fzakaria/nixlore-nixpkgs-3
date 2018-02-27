From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix doesn't seem to work with recent Hydra / restricted eval mode
Date: Tue, 27 Feb 2018 22:39:22 +0000
Message-ID: <35207.c369052605@nixpkgs.nixlore.dev>
In-Reply-To: <35207@nixpkgs.nixlore.dev>
References: <35207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35207#issuecomment-369052605
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have something dodgy as a workaround the time being:

```
let
  nixpkgs-hydra = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "3e96cee147d1ab9ee790f5b47871472a48e71a8d";
    sha256 = "14j46l2cfp4ckvny459fq7ndnkj2rl0w6vv27kzz9k3rfqr05jhr";
  };
  old = import nixpkgs-hydra {};
in {
...
  services.hydra = {
    ...
    package = old.hydra;
    ...
  };
...
```
