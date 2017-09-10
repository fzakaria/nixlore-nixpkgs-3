From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_39.stdenv cannot find libstdc++
Date: Sun, 10 Sep 2017 14:04:30 +0000
Message-ID: <29204.c328344781@nixpkgs.nixlore.dev>
In-Reply-To: <29204@nixpkgs.nixlore.dev>
References: <29204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29204#issuecomment-328344781
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to git-bisect, one of the following commits is causing the issue (all by @Ericson2314):
```
commit 2493454e13c25ff990d06deb38b1024e4a0a99f8 (refs/bisect/bad)
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Thu Aug 3 15:34:23 2017 -0400

    cc-wrapper: Use `set -u` throughout
    
    Now is an opportune time to do this, as the infixSalt conversion in
    `add-flags.sh` ensures that all the relevant `NIX_*` vars will be
    defined even if empty.

commit a8bd415fa06a100b29297db86aadb6f00da70bbf (refs/bisect/skip-a8bd415fa06a100b29297db86aadb6f00da70bbf)
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Thu Aug 3 11:29:15 2017 -0400

    unzip: cc-wrapper has been fixed so don't need to be so clever

commit 42f35503b56e293759685e9fb2a66ba75a55c339 (refs/bisect/skip-42f35503b56e293759685e9fb2a66ba75a55c339)
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Thu Jul 6 17:19:53 2017 -0400

    cc-wrapper: Make hygienic
    
    See the added comments for what exactly has been done.

commit 9f1e009975dc2d58541de435c74a26afe011542a (refs/bisect/skip-9f1e009975dc2d58541de435c74a26afe011542a)
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Mon Jun 26 00:43:06 2017 -0400

    cc-wrapper: Unconditionally use @infixSalt@ accross the board
    
    This is basically a sed job, in preparation of the next commit. The
    rules are more or less:
    
      - s"NIX_(.._WRAPPER_)?([a-zA-Z0-9@]*)"NIX_\1@infixSalt@_\2"g
    
      - except for non-cc-wrapper-specific vars like `NIX_DEBUG`

commit 5ba3972addac3dd56518da294d088c92a6fb9798 (refs/bisect/skip-5ba3972addac3dd56518da294d088c92a6fb9798)
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Mon Jun 26 00:43:06 2017 -0400

    cc-wrapper: Stop preWrapping
    
    This is an ugly temp hack for cross compilation, but now we have something better on the way.
    
    Bind `infixSalt` as an environment variable as it will be used in it.
```
