From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hakyll: remove outdated patch.
Date: Fri, 27 Sep 2019 10:50:40 +0000
Message-ID: <69095.c535890993@nixpkgs.nixlore.dev>
In-Reply-To: <69095@nixpkgs.nixlore.dev>
References: <69095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69095#issuecomment-535890993
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout thanks! i did not know about `haskell.lib.markUnbroken` which gets me part of the way there. i still have trouble because it seems i actually need to _remove_ the appended patch, as i run into this error:

`hash 'sha256-F59WHt52LOKGsGoaD3LAIZFEMe9s9WHfGxQgSh9Q8uQ=' has wrong length for hash type 'sha256'`

@erictapen cool, for whatever reason i couldn't _find_ this commit, maybe commits from `haskell-updates` get squashed periodically or something? but applying the patch from this PR, and also marking unbroken with `hakyll = haskell.lib.markUnbroken super.hakyll` in my `haskellOverrides` worked (otherwise it still was marked as broken and refused to evaluate).
