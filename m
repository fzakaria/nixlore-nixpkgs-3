From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 10 Jan 2019 01:40:27 +0000
Message-ID: <53261.c452938267@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#issuecomment-452938267
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having trouble finding documentation for the optionals function

`optionals` is documented [here](https://github.com/NixOS/nixpkgs/blob/6b817682977cd630026c96d0352bb4afcc6af890/lib/lists.nix#L243). Many others there also.

> With the derivation written as discussed, what would the package user have to do to choose ledger or hledger?

They could do this on NixOS for example
```nix
environment.systemPackages = [ 
  (pkgs.ledger-autosync.override {
    withLedger = false;
    withHledger = true;
  }) 
];
