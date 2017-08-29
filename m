From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Nonsensical paths are generated into setup-config
Date: Tue, 29 Aug 2017 15:01:30 +0000
Message-ID: <28301.c325692450@nixpkgs.nixlore.dev>
In-Reply-To: <28301@nixpkgs.nixlore.dev>
References: <28301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28301#issuecomment-325692450
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic builder doesn't pass any flags to Cabal that aren't required to make the build succeed. Generally speaking, I don't see any indication that this issue is caused by Nix or the way it builds Haskell packages. I certainly don't see any reason why Cabal would need to record every $PATH entry for ever possible tool it tries to find in $PATH, which is what seems to be happening. IMHO, the proper way to get to the bottom of this is to read the Cabal source and to find out why it's recording those paths, and that seems to be outside of the scope of this issue tracker.
