From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Fri, 19 Jan 2018 08:07:50 +0000
Message-ID: <33980.c358894606@nixpkgs.nixlore.dev>
In-Reply-To: <33980@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#issuecomment-358894606
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an interesting quirk to this package. As far as I can tell, it's only used to produce fixed output derivations which are typically present in the cache. Removing the assertion failure was sufficient to build (and run!) firefox on aarch64, (though apparently I had `allowBroken` in my global config, so didn't notice the platforms mask).
