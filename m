From: "mkawalec" <mkawalec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackage creates infinite recursion in package overrides
Date: Sat, 18 Aug 2018 14:53:52 +0000
Message-ID: <45307.c414063375@nixpkgs.nixlore.dev>
In-Reply-To: <45307@nixpkgs.nixlore.dev>
References: <45307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45307#issuecomment-414063375
X-GitHub-Login: mkawalec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using
```
let haskellPackages = (import <nixpkgs> {}).haskellPackages;
    time = haskellPackages.callHackage "time" "1.6.0.1" {};

    hp = haskellPackages.override {
      overrides = self: super: {
        time = time;
      };
    };
in

{...
```
and then using `hp.hackage-server` fixes it, I'm unsure why
