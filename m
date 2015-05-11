From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken dependency(ies) in haskell warp
Date: Mon, 11 May 2015 21:36:39 +0000
Message-ID: <7812.c101055303@nixpkgs.nixlore.dev>
In-Reply-To: <7812@nixpkgs.nixlore.dev>
References: <7812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7812#issuecomment-101055303
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, ghc and text are being fetched from cache.nixos.org while warp is being fetched from hyda.cryp.to. Removing the alternative binary caches (forcing local build of non-cache.nixos.org packages) as recommended in the other thread seems to make it work. Weird. Crossing my fingers it doesn't blow up down the line.
