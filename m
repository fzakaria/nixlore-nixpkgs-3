From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing source dependencies lead to shadowed dependency error
Date: Mon, 23 Jul 2018 23:21:09 +0000
Message-ID: <44001.c407230972@nixpkgs.nixlore.dev>
In-Reply-To: <44001@nixpkgs.nixlore.dev>
References: <44001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44001#issuecomment-407230972
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix doesn't do anything itself about those files, but it is intended and documented behavior that GHC would pay attention to them. They're supposed to make it so you can invoke `ghc` directly after using `cabal` and still get all the installed libraries available. Obviously these are installed in your users home directory, and the file itself is not relocatable, so it's an impurity if GHC tries to use these files (which it will, if they exist). So you should use `lib.cleanSourceWith` to filter them out of your source tree or you should make sure to delete them.
