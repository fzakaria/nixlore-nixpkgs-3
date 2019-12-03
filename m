From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: drop perl dependency
Date: Tue, 03 Dec 2019 20:05:26 +0000
Message-ID: <74789.c561334294@nixpkgs.nixlore.dev>
In-Reply-To: <74789@nixpkgs.nixlore.dev>
References: <74789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74789#issuecomment-561334294
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This to me is not really an improvement: it replaces a 51-line Perl script with a 141-line C++ program. As an aside, if we really want to get rid of Perl, then Rust is the way to go IMHO.
> 
> BTW, I think we can get rid of the auto-install feature, it was added as a bit of a joke and nobody uses it.

I choose C++: 
-  because it was proposed here: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434900162 
-  it was accepted here: https://github.com/NixOS/nixpkgs/pull/68193
-  the sqlite interface is already in C, which made the building part quite simple and avoids having to cross-compile rust, when cross-compiling NixOS.

I am not sure the Rust version would be much shorter. The C++ is now 99 lines compared to 55 lines Perl. But it also generates more error messages and starts faster.
I guess I just wait for `nix run` to become stable - it is better suited for this use case since `nix-shell` exports all tons of unneeded environment variables and takes more time to execute as it spawns a shell with setup hooks.
