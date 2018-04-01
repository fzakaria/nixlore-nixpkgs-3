From: "tekul" <tekul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris doesn't have Builtins or Prelude packages available
Date: Sun, 01 Apr 2018 21:50:11 +0000
Message-ID: <33994.c377819421@nixpkgs.nixlore.dev>
In-Reply-To: <33994@nixpkgs.nixlore.dev>
References: <33994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33994#issuecomment-377819421
X-GitHub-Login: tekul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue too. Just installing idris as a haskell package doesn't add the libraries - strace shows it checking for a `lib` directory which doesn't exist. I reinstalled my haskell packages without idris and then ran

    nix-env -f "<nixpkgs>" -i idris

and it now works (it no longer gives that error message and I can see functions from the prelude in the repl). My nixpkgs is at 26db7314.

I noticed there were some commits related to refactoring idris modules earlier this year, which may be related.
