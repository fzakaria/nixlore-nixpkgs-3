From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Fri, 03 May 2013 17:30:15 +0000
Message-ID: <310.c17407371@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17407371
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's been already established that this patch adds nothing new in terms of our ability to customize and override derivations. You can override pretty much everything using overrideDerivation on the all-packages.nix side, or pass your customizations or customization names via parameters.

The old-school approach for derivation-side customization would be something like buildInputs = [ dep1 ] ++ lib.optional (version =="2") dep2 ++ lib.optional (version == "3") dep3 etc wherever it's required. Marc's patch makes this stuff more concise by not having to repeatedly put lib.optional (version == something) all over the place. It is hard to tell whether having all differences in one place like Marc proposes is better than having all differences enumerated in each derivation parameter the old way. You'll never know until you try, although I suspect that the concise syntax will win. I would also suggest replacing mkDerivation (mergeAttrsByVersion $PARAMS) with versionedDerivation $PARAMS to make it look a bit cleaner.

And the hardest question is: do we want to enforce single-version-per-file approach. Multiple-versioned derivations risk breaking older versions if the developer is not careful when hacking the bleeding-edge version. This can be countered to a degree by writing a tool to check whether all available versions still build. This is balanced by making it more likely that improvements will be propagated back to older versions, such as nixpkgs-specific patches or newly-packaged optional dependencies.

Another consideration is being able to see the differences between derivations. Diffing derivations works, but provides a lot more visual clutter to sift thru. Formatting changes add more clutter and don't propagate back to older versions. Git handles renaming default.nix to old-version.nix well, but does it recognize copying default.nix to new-version.nix with a slight modification? When browsing the repository with qgit, a patch for a new version added to a multiple-versioned derivation would be concise and informative, is the same going to happen when a new version of a single-version derivation is committed?
