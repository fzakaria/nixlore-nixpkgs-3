From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 12:52:58 +0000
Message-ID: <20012.c257285998@nixpkgs.nixlore.dev>
In-Reply-To: <20012@nixpkgs.nixlore.dev>
References: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012#issuecomment-257285998
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I wish I could be more specific. I'm running macOS locally, so if I want to deploy to a NixOS machine then it will need to build all my Haskell binaries on the machine since I can't build them locally (binary format mismatch). Since my server is very small, I instead deploy locally to VirtualBox so that all the binaries get built locally. Then I deploy to GCE with the idea that the closure should be 100% fulfilled already. But when I used `callHackage` to setup up some dependencies, it became very unpredictable whether or not my local deploy would _actually_ have everything the server needed. When I attempted a deployment, nixops started downloading all-cabal-hashes **on the remote server** (not locally). I was never able to get the deploy to go beyond that point (it would freeze). I'm guessing it was trying to actually update some Haskell packages on the remote and the server wasn't powerful enough.

So, I replaced all my uses of `callHackage` with similar uses of `fetchurl + cabal2nix` where I pulled directly from GitHub using a commit hash. This meant my build never needed to update any dependencies once they were cached. After this change, I was able to successfully get my VirtualBox deployment to build the entire closure for my app and then deploy it to my tiny GCE server without running any Haskell dependencies on the server.

Does that help?
