From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Mon, 30 Jan 2017 22:29:05 +0000
Message-ID: <21734.c276212565@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-276212565
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra  You might consider removing the upstream-updater tool that @7c6f434c made from nixpkgs, which is [designed ](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/upstream-updater/design.txt) to have *two* separate files for every Nix package: `src-for-file.nix` and `src-info-for-file.nix`.  You would probably want to remove the associated `updateWalker` attribute too, and the mentions of it in the documentation.

This is partially a response to what @garbas said:  I would prefer to have style guides and rules that are adhered to throughout nixpkgs rather than leaving big decisions up to individual package maintainers.  That way, it's easier to work on any part of the project without learning new patterns.  A senior member of the project can dictate what those rules are.  It would also be great to get some official rules about how to write automatic Nix expression updater tools, like what languages and libraries to use, how the user interface should work, etc.  (My two cents is to prefer Haskell and hnix but I can see the advantage of C++ and tolerate other languages too.)

@garbas: Wouldn't `src.json` be used by humans because humans need to read Nix expressions to understand what software is being compiled?  You said "`src.json` files not meant to be used by humans but use a separate update process".

@jgeerds: If the `src` you want to update is a `fetchgit` or `fetchFromGitHub` call, check out our project: https://github.com/expipiplus1/update-nix-fetchgit
