From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Wed, 20 May 2020 01:44:53 +0000
Message-ID: <86376.c631183747@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-631183747
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anybody explain to me what this change does? The added docs say

> The go-modules builder now uses vendorSha256 instead of modSha256

but I don't understand what the effective difference. When reading the changelog, it just looks like "we renamed something but don't say why". Same with

> A number of users sound concerned about ensuring we have readable source

That somehow suggests that `modSha256` did _not_ have "readable source", but I don't understand what that even means.

Maybe an example of the shortcomings of `modSha256` would be useful?
