From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 14:47:40 +0000
Message-ID: <31381.c342839374@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342839374
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I just noticed that a validation step in the Travis CI build is failing.

The fix is quite simple. Can you change the following line in `default.nix`:
```nix
nodePackages = import ./node.nix {};
```
into:
```nix
nodePackages = import ./node.nix { inherit pkgs; system = stdenv.system; };
```
Then it should work fine. The validation error is caused by the fact that there is a `<nixpkgs>` reference that should not be called in strict mode.
