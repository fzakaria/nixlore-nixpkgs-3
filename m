From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why was `safe-money` renamed to `safe-money_0_7`?
Date: Mon, 10 Sep 2018 09:48:02 +0000
Message-ID: <46467.c419854427@nixpkgs.nixlore.dev>
In-Reply-To: <46467@nixpkgs.nixlore.dev>
References: <46467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46467#issuecomment-419854427
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole package set is based on some Stackage LTS the 0.6 version remains the default and the 0.7 version is opt-in. 

The way to fix this is to modify `haskell-modules/configuration-common.nix` and add something like

```
...
safe-money-aeson = super.safe-money-aeson.override { safe-money = safe-money_0_7; }
...
```
