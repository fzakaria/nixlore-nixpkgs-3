From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love -> 0.10 added
Date: Mon, 15 Feb 2016 12:22:46 +0000
Message-ID: <12991.c184185589@nixpkgs.nixlore.dev>
In-Reply-To: <12991@nixpkgs.nixlore.dev>
References: <12991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12991#issuecomment-184185589
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to define `0.10` as a separate file if it is in `default.nix`. So please remove `default.nix` and in `all-packages` do

```
love_0_8 = callPackage ../development/interpreters/love/0.8.nix { };
love_0_10 = callPackage ../development/interpreters/love/0.10.nix { };
love = love_0_10;
```
