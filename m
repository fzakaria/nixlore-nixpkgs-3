From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.lib.buildStackProject: allow passing in a custom GHC version.
Date: Mon, 06 Jun 2016 10:20:55 +0000
Message-ID: <15989.c223921029@nixpkgs.nixlore.dev>
In-Reply-To: <15989@nixpkgs.nixlore.dev>
References: <15989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15989#issuecomment-223921029
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the recent addition to stack https://github.com/commercialhaskell/stack/commit/4edd98544b05f3e77dcd70feed13693513b7c322 to pass ghc as an argument to the `shell.nix` specified by the user, I believe there are two options:
- either use this PR as it is and modify stack's doc to switch from `buildInputs = [ ghc glpk pcre ];`
  to `inherit ghc; buildInputs = [ glpk pcre ];`
- modify this PR so `generic-stack-builder` doesn't handle ghc specifically, as it will just be part of the `buildInputs` (this is how ghc is handled by Stack/Nix right now when we give to Stack a list of packages instead of a full `shell.nix`: ghc is just added to the package list before creating the nix expression).
