From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Sun, 17 Jan 2016 12:52:08 +0000
Message-ID: <12410.c172322293@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172322293
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With your test comparing many-files and one-file branches I get
- 25% wall time difference cold and 4% wall time difference warm on SSD
  (on laptop; cold evaluation on many-files takes 4.35 seconds here, 131s from your test seems crazy)
- 33% wall time difference cold and 3% wall time difference warm on HDD
  (on a much more powerful machine)

Which makes much more sense than your results since your warm times
differ more that your cold times, which is strange.

Are you sure you compute your percents from wall time, not user time?

Then, I applied this patch
```
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 0e267b5..d671db2 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -69,6 +69,9 @@ let

   emacsWithPackages = emacsWithPackages self;

+  melpaPackagesTest = lib.mapAttrs (n: v: toString v) self.melpaPackages;
+  #melpaPackagesTest = lib.mapAttrs (n: v: toString v) (lib.filterAttrs (n: v: lib.hasPrefix "org" n) self.melpaPackages);
+
   ## START HERE

   ac-haskell-process = melpaBuild rec {
```
(see pull/12410-emacs2nix-many and pull/12410-emacs2nix-one branches in https://github.com/oxij/nixpkgs)

and started measuring
```
   command time nix-instantiate . --eval --strict -A emacsPackagesNg.melpaPackagesTest >/dev/null
```
which made the differences some several percent bigger.

Which made me notice that
- many-files test spends 100% more time in system time in cold
  tests than in warm tests.
- one-file test spends only 20% more there.

That's 5 times difference.

So I did this:
```
#!/bin/sh

# instantiate once, untimed, so that all derivations are already in /nix/store
nix-instantiate ./. -A emacsPackagesNg.melpaPackages >/dev/null

echo starting

echo strace open
command strace -e open nix-instantiate . --eval --strict -A emacsPackagesNg.melpaPackagesTest >/dev/null 2>/tmp/nix-straced
cat /tmp/nix-straced
wc -l /tmp/nix-straced

testme() {
    command time nix-instantiate . --eval --strict -A emacsPackagesNg.melpaPackagesTest >/dev/null
}

cold() {
    # drop all caches for cold test
    sudo sh -c 'echo 3 >/proc/sys/vm/drop_caches'
    testme
}

echo cold
cold
cold
cold

echo warm
testme
testme
testme
```
and it shows that
- a ton of _/melpa/_/*.nix files get evaluated even in "one-file" test
- the number of "open" system calls differs ~5 times between the two branches which is pretty much exactly the difference in the system time.

Seeing this I would prefer the whole nixpkgs to be in one big file.

`perf` report for the warm case:
```
17.32%  nix-instantiate  libcrypto.so.1.0.0   [.] sha256_block_data_order
10.53%  nix-instantiate  libnixstore.so       [.] nix::printString
 5.38%  nix-instantiate  libc-2.21.so         [.] _int_malloc
 3.60%  nix-instantiate  libnixexpr.so        [.] yylex
 3.49%  nix-instantiate  libc-2.21.so         [.] __memcmp_sse4_1
 2.23%  nix-instantiate  libc-2.21.so         [.] _int_free
 2.01%  nix-instantiate  libc-2.21.so         [.] malloc
 1.64%  nix-instantiate  libc-2.21.so         [.] malloc_consolidate
 1.38%  nix-instantiate  libstdc++.so.6.0.20  [.] std::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string
 1.25%  nix-instantiate  libnixexpr.so        [.] nix::ExprVar::eval
 1.17%  nix-instantiate  libc-2.21.so         [.] strlen
 1.12%  nix-instantiate  libnixexpr.so        [.] yyuserAction
 1.11%  nix-instantiate  libc-2.21.so         [.] __memcpy_sse2_unaligned
 0.98%  nix-instantiate  libnixexpr.so        [.] nix::ExprSelect::eval
 0.95%  nix-instantiate  libnixexpr.so        [.] std::unordered_set<std::string, std::hash<std::string>, std::equal_to<std::string>, std::allocator<std::string> >::insert
 0.94%  nix-instantiate  libgc.so.1.0.3       [.] GC_malloc
 0.93%  nix-instantiate  libnixexpr.so        [.] nix::ExprOpUpdate::eval
 0.92%  nix-instantiate  libgc.so.1.0.3       [.] GC_allochblk_nth
 0.88%  nix-instantiate  libnixexpr.so        [.] nix::prim_removeAttrs
 0.83%  nix-instantiate  libnixexpr.so        [.] yyparse
 0.83%  nix-instantiate  libnixexpr.so        [.] nix::EvalState::callFunction
 0.82%  nix-instantiate  libstdc++.so.6.0.20  [.] std::string::reserve
 0.77%  nix-instantiate  libnixexpr.so        [.] yyglrReduce
 0.76%  nix-instantiate  libnixexpr.so        [.] nix::ExprAttrs::eval
 0.70%  nix-instantiate  libnixstore.so       [.] nix::hashDerivationModulo
 0.69%  nix-instantiate  libnixexpr.so        [.] std::map<std::string, std::string, std::less<std::string>, std::allocator<std::pair<std::string const, std::string> > >::operator[]
 0.68%  nix-instantiate  libnixexpr.so        [.] std::string::_Rep::_M_dispose
 0.68%  nix-instantiate  libnixexpr.so        [.] nix::Bindings::find
 0.67%  nix-instantiate  libnixexpr.so        [.] nix::prim_derivationStrict
 0.67%  nix-instantiate  libnixexpr.so        [.] nix::EvalState::coerceToString
 0.67%  nix-instantiate  libstdc++.so.6.0.20  [.] std::_Rb_tree_insert_and_rebalance
 0.65%  nix-instantiate  libstdc++.so.6.0.20  [.] std::_Rb_tree_increment
 0.65%  nix-instantiate  [kernel.kallsyms]    [k] clear_page
 0.64%  nix-instantiate  nix-instantiate      [.] std::_Rb_tree<std::string, std::pair<std::string const, std::string>, std::_Select1st<std::pair<std::string const, std::string> >, std::less<std::string>, std::allocator<std::pair<std::s
 0.63%  nix-instantiate  libgc.so.1.0.3       [.] GC_build_fl
 0.61%  nix-instantiate  libnixutil.so        [.] nix::canonPath
 0.61%  nix-instantiate  [kernel.kallsyms]    [k] page_fault
 0.61%  nix-instantiate  libnixutil.so        [.] nix::parseHash32
 0.56%  nix-instantiate  nix-instantiate      [.] std::_Rb_tree<std::string, std::string, std::_Identity<std::string>, std::less<std::string>, std::allocator<std::string> >::_M_erase
 0.56%  nix-instantiate  libnixstore.so       [.] nix::unparseDerivation
 0.52%  nix-instantiate  libnixexpr.so        [.] nix::ExprVar::maybeThunk
```
with the cold case is almost exactly the same surprises me only with the
`nix::printString` line. @edolstra and @shlevy might want to see this.
Other that that, it's seems pretty okay.
