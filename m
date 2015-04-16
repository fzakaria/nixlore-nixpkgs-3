From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added old stable nodejs v0.10.38
Date: Thu, 16 Apr 2015 09:40:51 +0000
Message-ID: <7145.c93693670@nixpkgs.nixlore.dev>
In-Reply-To: <7145@nixpkgs.nixlore.dev>
References: <7145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7145#issuecomment-93693670
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add passthru.interpreterName to nodejs derivation.

...that's what I tried to do but I had no idea how to do so :(
Unfortunately the nix documentation didn't help but within the wiki I found a hint and now it's working with this:

``` nix
node = stdenv.lib.overrideDerivation pkgs.nodejs-0_10 (oldAttrs: {
  interpreterName = "nodejs";
});
```

> And you can simply override nodePackages with new nodejs, you shall not import node-packages.nix

I really like to do so, but it doesn't work with `stdenv.lib.overrideDerivation` :( Can you tell me how to do?
