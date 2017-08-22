From: "NickSeagull" <NickSeagull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Would an additional platform check GHC version for Windows Subsystem for Linux make sense?
Date: Tue, 22 Aug 2017 16:35:19 +0000
Message-ID: <28471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28471
X-GitHub-Login: NickSeagull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, if a user tries to use GHC8+ in WSL, when using the versions provided by nixpkgs or by Stackage, it simply fails on compile anything as it tried to allocate more memory than it is able to (1TB+).

This is because GHC 8.0's new block-structured heap for 64-bit platforms. [From the GHC 8.0.1 release notes](https://downloads.haskell.org/~ghc/master/users-guide/8.0.1-notes.html#runtime-system):

> We have a shiny new two-step memory allocator for 64-bit platforms (see Trac #9706). In addition to simplifying the runtime system’s implementation this may significantly improve garbage collector performance. Note, however, that Haskell processes will have an apparent virtual memory footprint of a terabyte or so. Don’t worry though, most of this amount is merely mapped but uncommitted address space which is not backed by physical memory.

There is a [whole Github thread](https://github.com/Microsoft/BashOnWindows/issues/1671) for discussing this on MS [BashOnWindows](https://github.com/Microsoft/BashOnWindows/) repo.

Would it make sense for `nixpkgs` to include a "fixed" version of GHC8, so one is able to run it from WSL?

This is solved easily, as described [in this comment](https://github.com/Microsoft/BashOnWindows/issues/1671#issuecomment-295310765):

```bash
git clone -b ghc-8.0.2-release --recursive git://git.haskell.org/ghc.git ghc-8.0.2
cd ghc-8.0.2
./boot
./configure --disable-large-address-space #can set --prefix=... here
make -j8 #-j(number-of-threads)
sudo make install
```

As I can see, it is already being checked for **iOS** in [this file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghc/8.0.2.nix#L52) for `ghc-8.0.2`.

Would it make sense to add another check for WSL here?

### Steps to reproduce

Try to compile any project that depends on GHC8+ on WSL.

## Technical details

* System: WSL

```bash
$ cat /proc/version
Linux version 4.4.0-43-Microsoft (Microsoft@Microsoft.com) (gcc version 5.4.0 (GCC) ) #1-Microsoft Wed Dec 31 14:42:53 PST 2014
```

* Nix version: `nix-env (Nix) 1.11.13`
* Nixpkgs version: `"17.09pre112229.e619ace733"`
* Sandboxing enabled: `grep: /etc/nix/nix.conf: No such file or directory`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28471
