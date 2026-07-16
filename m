From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use mrustc to bootstrap Rust compiler
Date: Thu, 16 Jul 2026 12:55:10 +0000
Message-ID: <72606.c4992104911@nixpkgs.nixlore.dev>
In-Reply-To: <72606@nixpkgs.nixlore.dev>
References: <72606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72606#issuecomment-4992104911
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just as an update on what we've gathered from various discussions over time:
- this is easily technically *feasible*. there have been many proofs of concept over the years, and we have plenty of work to base on from guix, stagex, etc. many people have implemented this in nix as well.
- this is not *maintainable*: in particular, as a predominantly single-person project, mrustc often gets far behind rustc in versions. before the release of mrustc 0.12 adding support for rustc 1.90, the current rust version was 1.93, which means that the bootstrap chain from mrustc → latest stable would have required 20 rust versions (1.74..1.93) and five llvm versions (17..21), some of which had already been removed from nixpkgs. we try not to keep llvm versions around for too long, and have enough trouble removing them (and keeping them working as the rest of nixpkgs updates, etc.) as it is. we do not want to make this situation worse. thus, until mrustc has a history of keeping up better, we have no reason to believe that this wouldn't be maintenance hell.
- (personally) this would be very annoying, as currently rustc takes 40-60 minutes to build on my machine. this is something i do regularly for various purposes on `staging`. if we add ten rustc versions (close to where we are now!), that trivially becomes at least a five hour chain on our machine (we've tested this before), and nearly ten hours in the pre-mrustc-0.12 state. it'd be slightly less bad on hydra since it has much better builders, but selfishly we'd rather not lock ourselves out from being able to do this testing on a regular basis.

tl;dr we'd really like to see source bootstraps of rust as well, but it doesn't seem particularly maintainable and reasonable in the current state of things.
