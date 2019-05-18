From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override zlib with .extend overlay
Date: Sat, 18 May 2019 20:13:07 +0000
Message-ID: <61682.c493704095@nixpkgs.nixlore.dev>
In-Reply-To: <61682@nixpkgs.nixlore.dev>
References: <61682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61682#issuecomment-493704095
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can fix this by adding a stage 5 that sets ```overrides = _: _: {}``` and ```allowedRequisites = null```, this gets a little closer to the "always be cross compiling" goal. /cc @ericson2314

This can also be avoided by using crossOverlays which has higher precedence than the stdenvOverrides:
```
nix-build -E '(import <nixpkgs> {crossOverlays = [ (_: _: { zlib = 1; }) ]; }).zlib'
```
