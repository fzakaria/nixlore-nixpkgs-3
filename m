From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.browserpass: Do not touch `nixpkgs.config`
Date: Sat, 10 Aug 2019 17:39:33 +0000
Message-ID: <66448.c520167160@nixpkgs.nixlore.dev>
In-Reply-To: <66448@nixpkgs.nixlore.dev>
References: <66448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66448#issuecomment-520167160
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't just do that because then browserpass won't work anymore in firefox..

The problem is in the merge function of `nixpkgs.config`, which doesn't merge such assignments correctly..

https://github.com/NixOS/nixpkgs/blob/809b38a784ea413b36d188688eb1d2318e6438da/nixos/modules/misc/nixpkgs.nix#L34-L43
