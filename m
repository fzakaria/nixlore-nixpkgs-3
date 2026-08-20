From: "YordiLorenzo" <YordiLorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Thu, 20 Aug 2026 09:16:09 +0000
Message-ID: <550225.c5353893583@nixpkgs.nixlore.dev>
In-Reply-To: <550225@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#issuecomment-5353893583
X-GitHub-Login: YordiLorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260820091609.Kgr_JlAing_C8mhsfYJhdSrUq7qcmPuMJwpWrHTgkyg@z>

@gaelj thanks, switched to the `finalAttrs` pattern and pushed. Build output is byte for byte identical, so it really is just the style migration. Checks are green again. Would you mind re-reviewing when you get a chance, the CHANGES_REQUESTED is the only thing blocking now.

@GraysonTinker thanks for the pointer, and disclosing properly per the automation/AI policy:

This packaging work was done with AI assistance (Claude Code). That covers the derivation, the commit messages, and the PR description above. I'm accountable for all of it and happy to answer questions on any part.

For context on the "responsible person in the loop" side: I'm the upstream author and maintainer of hbkit, so I know the software being packaged rather than just the packaging. The derivation was built locally on aarch64-darwin and then run against a real encrypted .hbk archive end to end, not just import-checked. The one non-obvious thing in it, the `postFixup` wrapper setting `HBK_LZ4`, exists because hbkit `dlopen`s liblz4 instead of linking it, so without an absolute store path the package builds and imports cleanly and then fails the first time someone extracts a file. Packaging it for Nix is actually what surfaced two real upstream bugs, which I fixed in 0.4.3 before opening this.

Happy to rework anything here if the policy expects a different form of disclosure.
