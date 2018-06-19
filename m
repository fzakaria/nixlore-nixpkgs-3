From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: Limit usage of --extra-framework-dirs on Darwin for compat
Date: Tue, 19 Jun 2018 15:39:27 +0000
Message-ID: <41084.c398444970@nixpkgs.nixlore.dev>
In-Reply-To: <41084@nixpkgs.nixlore.dev>
References: <41084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41084#issuecomment-398444970
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I just don’t understand what was the original issue.
Current condition triggers on Linux always (??? I suppose this option does nothing there and even `$p/Library` probably never exists on Linux) and on Darwin with recent versions of GHC. So if the issue was about older versions of GHC (actually, Cabal, I suppose, as this is a Cabal flag?), then shouldn’t the condition be `buildPlatform.isDarwin && versionAtLeast nativeGhc.version "8.0"`?
@Ericson2314
