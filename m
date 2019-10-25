From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Fri, 25 Oct 2019 07:10:59 +0000
Message-ID: <71967.c546231977@nixpkgs.nixlore.dev>
In-Reply-To: <71967@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#issuecomment-546231977
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I've done a couple of things that might be frowned upon, I would love some help with these:
  1. Checked-in a patch file instead of using fetchpatch.
    - The PR diff from github applies to the polysemy project as a whole, but the polysemy-plugin.src only contains the plugin part. As a result the diff is weird and I couldn't get the right fetchpatch setting to make it work.
  2. Manually altered "hackage-packages.nix" to make sure "cabal-doctest" was in the "testToolDepends" of the derivation, is there another way to do this?

No longer broken:
 - polysemy-plugin
 - axel
 - polysemy-zoo_0_6_0_1
 - polysemy-RandomFu
 - knit-haskell

Still broken:
 - co-log-polysemy (polysemy >=0.2.1.0 && <0.3)
 - gamgee (polysemy >=1.0.0.0 && <1.1)
