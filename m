From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc-wrapper doesn't handle arguments specified in response files
Date: Wed, 16 Dec 2015 14:53:15 +0000
Message-ID: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://gcc.gnu.org/wiki/Response_Files, `gcc` reads for every argument of the form `@path` the file `path` and inserts its contents in the command-line array as if those flags had been specified directly. This mechanism is supposed to be used to work around system limitations with regard to command-line length.

The Haskell compiler GHC has [picked up the habit of using those response files](https://github.com/ghc/ghc/commit/296bc70b5ff6c853f2782e9ec5aa47a52110345e) for all its linker arguments, and it's now broken on NixOS as a result, apparently because all kinds of "rpaths" are no longer provided correctly.

My theory is that before that patch, gcc-wrapper would catch the `-L/path/...` style arguments and handle them correctly, but now it no longer does, because those flags are hidden inside of a response file. Does that sound plausible?

Cc: @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11762
