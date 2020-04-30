From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 30 Apr 2020 09:13:48 +0000
Message-ID: <86376.r403328262@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#pullrequestreview-403328262
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: good idea.

Do you mind also handling the case where the `vendor/` folder already exists in the source? We have a number of upstream sources that already include that folder. At the moment those need to use buildGoPackage with all the complicated source relocating business.

I think `goModSha256 = null` should mean that the vendor/ folder already exists and skip the go-modules generation entirely. And change `goModSha256 = "impure"` for the heretic case where the go-modules is built as a input derivation instead of fixed derivation.
