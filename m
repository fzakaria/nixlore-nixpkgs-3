From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reinstate GHC v8.0.1
Date: Wed, 27 Sep 2017 13:25:03 +0000
Message-ID: <29791.c332519472@nixpkgs.nixlore.dev>
In-Reply-To: <29791@nixpkgs.nixlore.dev>
References: <29791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29791#issuecomment-332519472
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what makes 8.0.1 any different from 6.10.4. Why keep the latter (which is 8 years old) but not the former (just a year old, and something a lot of projects are stuck on if we're to go by the Haskell projects I see at Tweag I/O)? Because 8.0.2 is the latest in the series? But the fact of matter is even minor version bumps introduce incompatibilities, which is why LTS series pin to a specific compiler version.

Was there anything wrong with 8.0.1 support in nixpkgs meanwhile? If it wasn't broken and not causing problems, why not just keep it? It can take hours to build a new GHC. Do we really need to hoist no longer having the benefit of the binary cache onto users at this point? When the GHC devs cleanup their story around PIE (next release), dropping 8.0.1 will be much less problematic.
