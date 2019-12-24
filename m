From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Tue, 24 Dec 2019 05:12:21 +0000
Message-ID: <76349.c568655544@nixpkgs.nixlore.dev>
In-Reply-To: <76349@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#issuecomment-568655544
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross is handled better. For native builds, because the ghcWithPackages calls would shadow, we through both the regular component (lib, exe, test, bench) haskell deps and Setup.hs haskell deps in the same ghcWithPackages call. But for cross builds we use buildPackages.ghcWithPackages to get the setup deps. This ensures everything works correctly.

Could you add more documentation in the code about this?  

There is a huge lack of documentation about cross-compilation.  When I'm making changes to Haskell stuff, I have very little confidence I'm not breaking cross-complation-related things.

-------------------------------------------------------------------

Also, do you have any suggestion on how I can test cross-compilation stuff?  Should I buy a rasberry-pi raspberry pi and cross compile Haskell stuff for it?

-------------------------------------------------------------------

One more thing: would it be possible to write a test for this new `shellFor` specifically for cross compiling?
