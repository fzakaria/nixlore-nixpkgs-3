From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help w/ `pijul: 0.8.0 -> 0.10.0`: error: the lock file needs to be updated but --frozen was passed to prevent this
Date: Wed, 22 Aug 2018 02:27:59 +0000
Message-ID: <45367.c414886984@nixpkgs.nixlore.dev>
In-Reply-To: <45367@nixpkgs.nixlore.dev>
References: <45367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45367#issuecomment-414886984
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, it looks like I've got it to the point where it builds all of `pijul`'s dependencies and then it fails due to compilation errors in `libpijul`. I'm not sure if it's related to the version of the toolchain being used, or what.

Here's the full build log: https://gist.github.com/colemickens/267bf3c7b7e6830c00f90f7f48fe9af4

Related issue on the upstream repo: https://nest.pijul.com/pijul_org/pijul/discussions/291

Looks like errors like this are the problem:
```
error[E0277]: the trait bound `R: rand_core::RngCore` is not satisfied                                                                                                                                                                    
    --> libpijul/src/backend/mod.rs:1353:21                                                                                                                                                                                               
     |                                                                                                                                                                                                                                    
1353 |         Ok(self.txn.del(&mut self.rng,
     |                     ^^^ the trait `rand_core::RngCore` is not implemented for `R`
     |
     = help: consider adding a `where R: rand_core::RngCore` bound
     = note: required because of the requirements on the impl of `rand::Rng` for `R`
```
