From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Clang fails because clang-tblgen must be run.
Date: Fri, 18 May 2018 00:51:23 +0000
Message-ID: <40602.c390059549@nixpkgs.nixlore.dev>
In-Reply-To: <40602@nixpkgs.nixlore.dev>
References: <40602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40602#issuecomment-390059549
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given this, I'm not sure what upstream views as the "right" way to cross-compile clang. Perhaps you're meant to just build a native clang-tblgen manually and use that?

Apparently? I imagine it's probably best to ensure to only use "tablegen" tools built from the same llvm/clang source, but if there's any other requirement on the build configuration/method they don't say...  hopefully that means whatever works for us!

(EDIT: text removed, unrelated)

Back to the matter at hand, I don't think you/we should worry too much about this and either apply that patch if it's easy to do so or honestly just add a line to our expression that copies it explicitly.

-----------

FWIW they do facilitate this sort of thing --  but I think we'd have to go all-in with the sort of thing they describe as "advanced": http://llvm.org/docs/AdvancedBuilds.html. Lots of goodness here, "but" isn't immediately compatible with how we've previously done things or how we'd like to do them.
