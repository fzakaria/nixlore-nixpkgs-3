From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Fri, 25 Jan 2019 04:34:21 +0000
Message-ID: <44047.c457452733@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-457452733
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some compilation time, yes, #47552 is handled by this PR.

* * *

> That bug is caused by having plugins installed into profile paths, which get picked up by Plasma packages. I did not see anything in this pull request to address that. Could you explain how this works to solve that problem?

I think you're right, re-reading the implementation, and thinking about how it works, nothing *specifically* addresses the issue, but the way the dependencies are resolved helps. Instead of going through the PATH elements, which may end up providing unmatched plugins, it will instead first look at what it was built with, providing working plugins.

The implementation basically bundles a QT_PLUGIN_PATH internally inside the built derivation, in nix-support, which the patched Qt knows to look for *first*. It might be possible to get unmatched plugins, I'm not a Qt expert so bear with me, if e.g. a specialized "image" plugin was installed in the profile, while only the basic image plugins were provided in the built derivation.

> Actually, this should already be dealt with by having a different $qtPluginPrefix for each minor version--that is why I added that around the time of Qt 5.9. :confused:

I might have misspoke and meant patch level. The easiest way to trigger the issue is with patch levels, assuming `MAJOR.minor.patch`, a mis-matched patch as in #47552 will cause breakage. The `qtCompatVersion` only handles `MAJOR.minor`. Going from memory, no reproduction noted, adding `patch` to `qtCompatVersion` wasn't "enough", I would have loved to have a reproduction and notes as to why I remember that.
