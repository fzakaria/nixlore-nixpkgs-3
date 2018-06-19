From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.pandoc-include-code doesn't build due to failed tests
Date: Tue, 19 Jun 2018 19:52:49 +0000
Message-ID: <42073.c398523980@nixpkgs.nixlore.dev>
In-Reply-To: <42073@nixpkgs.nixlore.dev>
References: <42073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42073#issuecomment-398523980
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No that’s not sufficient. `hs-source-dirs` only defines where modules will be looked up and modules still need to be specified in `exposed-modules` or `other-modules`. In this case, we are not even talking about a Haskell module but a separate file required by the test suite. Those need to be listed in `extra-source-files` for them to be included in the sdist tarball. If you take a look at the files that are in the tarball on [hackage](https://hackage.haskell.org/package/pandoc-include-code-1.3.0.0/src/) you can see that none of the fixture files are in there.
