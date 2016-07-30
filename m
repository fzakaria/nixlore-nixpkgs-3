From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Sat, 30 Jul 2016 12:16:20 +0000
Message-ID: <17254.c236362193@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-236362193
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if the dependencies are fetched over mercurial or bazaar? With that approach the user need to coordinate the import inherited variables with what deps.nix needs. Maybe make the arguments in the deps.nix open-ended (eg: `{ fetchgit, ... }:`) and then have a utility that imports and injects all the supported fetchers all the time. Actually if you have a helper you can also keep the deps.nix pure and compose the srcs from that at runtime.
