From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Tue, 22 Jan 2019 06:46:11 +0000
Message-ID: <53433.c456288928@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-456288928
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an easy way to selectively build with older versions of GHC, Cabal etc? I'd like to try to isolate what's triggering that. At the moment I have your branch checked out in ~/nixpkgs/40cf8a4 and am reproducing the problem with

    nix-shell -I nixpkgs=/home/ganesh/nixpkgs/40cf8a4 -p darcs


BTW I have the MonadFail fixes ready and will release them as 2.14.2 soon, just investigating whether I can work out this fix and throw that in quickly too.
