From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 22:56:38 +0000
Message-ID: <63007.r249644150@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#pullrequestreview-249644150
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We still need to fix
> * don't use `pythonPackages` in python module expressions
> all `pythonPackages.$pkgs` are in scope so you should reference them formally.

Also can you revert partially https://github.com/NixOS/nixpkgs/pull/63007/commits/97752d7e9d02da962a1c50d7233f88e3934aaa67?
So `checkPhase` is like in comment https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293180998
```nix
checkInputs = [ pytest ];

checkPhase = ''
  pytest test
'';
```

Doing `${pytest}/bin/pytest` isn't needed.

Lastly see https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293181272
