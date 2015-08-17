From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell packages not matching broken version should be allowed.
Date: Mon, 17 Aug 2015 09:58:33 +0000
Message-ID: <9287.c131759875@nixpkgs.nixlore.dev>
In-Reply-To: <9287@nixpkgs.nixlore.dev>
References: <9287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9287#issuecomment-131759875
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kquick, the idea behind `markBrokenVersion` is that the assertion failures draws attention to the fact that an update on Hackage has occurred and that the override needs to be re-evaluated, i.e. removed or have its version updated. I usually use this function instead of `markBroken` for packages that have no upstream bug tracker, so it's hard to know when an issue has been fixed. So, from my point of view, the fact that there's an assertion failure is kind-of the only reason for that function to exist in the first place. :grin: It's a way to help us get obsolete cruft removed from our configure-xxx.nix files.

Does that make sense?
