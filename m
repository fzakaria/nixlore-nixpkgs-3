From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Mon, 07 Aug 2017 15:19:49 +0000
Message-ID: <27994.c320693581@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-320693581
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use that pattern all the time at work. I even proposed something to make it a bit smoother, but it didn't really go anywhere: https://github.com/NixOS/nixpkgs/pull/22058

I also don't use `fetchTarball` since I want to be able to lock the version and treat it as a fixed-output derivation that I can cache somewhere, and no released version of Nix has that functionality for `fetchTarball` yet.

Edit: to elaborate, I want to be able to cache the exact nixpkgs tarball with a known output hash because many of my machines can't hit github.com, so `fetchTarball`'s attempts to hit the internet directly won't work.
