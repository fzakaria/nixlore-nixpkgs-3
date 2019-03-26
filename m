From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Tue, 26 Mar 2019 04:35:33 +0000
Message-ID: <56540.c476472188@nixpkgs.nixlore.dev>
In-Reply-To: <56540@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#issuecomment-476472188
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK now that that #57611 is merged:
- https://github.com/Ericson2314/nixpkgs/commits/rust-cross is the rebased version of mine
- https://github.com/Ericson2314/nixpkgs/commits/rust-cross-2 is the rebased version of this, with one squash.

The first thing to note is @Mic92 did take my changes (all-packages.nix changes were moved to an I guess orphaned `default.nix`) I missed that before, sorry. This means there will be little-to-nothing to double check against my branch :).

The second things is @illegalprime your PR is harder to review because some commits "undo" other commits (revert or moral revert). Could you `git rebase -i` so the commits tell a nicer, if artificial, "story"? (Feel free to start with the rebase I did, which squashed the "remove jemalloc" change since the original commit added it back only after an prior rebase's conflict resolution.)

After that's done I'll be able to better wrap my head around everything, and also set about incorporating the new `pkgsFooBar` ewnly-added in #57611, which will help with cross compiling rustc (build != host == target).

Thanks in advance!
