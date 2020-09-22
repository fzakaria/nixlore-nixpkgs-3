From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv app triggers an infinite stack trace in bundler.
Date: Tue, 22 Sep 2020 16:38:15 +0000
Message-ID: <83222.c696839194@nixpkgs.nixlore.dev>
In-Reply-To: <83222@nixpkgs.nixlore.dev>
References: <83222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83222#issuecomment-696839194
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a hacky workaround, but would be interested in the proper fix.

Here I delete the `bundle` & `bundler` executables from the bundlerEnv output.  It seems like they conflict in weird ways with the ones that the `wrappedRuby` derivation supplies.
https://github.com/jdelStrother/nix-bundler/commit/edd53369dd87bfec043638ddc081e34e76a6686b
