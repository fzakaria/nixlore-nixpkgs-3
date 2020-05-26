From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bundix fails on cairo
Date: Tue, 26 May 2020 02:54:04 +0000
Message-ID: <88912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88912
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This is possibly related to https://github.com/NixOS/nixpkgs/issues/79157.

A Gemfile like this:
```
source 'https://rubygems.org'

gem 'cairo'
```
Seems to be failing when run through bundix as directed in the nixpkgs manual https://nixos.org/nixpkgs/manual/#sec-language-ruby.

**To Reproduce**
Steps to reproduce the behavior:
1. Add a gemfile with content as above.
2. Run `$(nix-build '<nixpkgs>' -A bundix --no-out-link)/bin/bundix --magic` in the directory of the gemfile

**Expected behavior**
Bundix succeeds at generating the default.nix flie.

**Additional context**
This has worked at one point. I'm not sure when it broke.

I've tried the following to make sure everything relevant I can think of is in scope, thinking it's a problem finding cairo.
```
nix-env --install bundix cairo gobject-introspection pkg-config
bundix -m
```
Bundix (really bundler) fails with this output:
```
cat vendor/bundle/ruby/2.6.0/extensions/x86_64-linux/2.6.0/cairo-1.16.5/mkmf.log
checking for GCC... -------------------- yes

"gcc -o conftest -I/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/include/ruby-2.6.0/x86_64-linux -I/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/include/ruby-2.6.0/ruby/backward -I/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/include/ruby-2.6.0 -I.    -O3 -ggdb3 -Wall -Wextra -Wdeclaration-after-statement -Wdeprecated-declarations -Wduplicated-cond -Wimplicit-function-declaration -Wimplicit-int -Wmisleading-indentation -Wpointer-arith -Wrestrict -Wwrite-strings -Wimplicit-fallthrough=0 -Wmissing-noreturn -Wno-cast-function-type -Wno-constant-logical-operand -Wno-long-long -Wno-missing-field-initializers -Wno-overlength-strings -Wno-packed-bitfield-compat -Wno-parentheses-equality -Wno-self-assign -Wno-tautological-compare -Wno-unused-parameter -Wno-unused-value -Wsuggest-attribute=format -Wsuggest-attribute=noreturn -Wunused-variable  -fPIC conftest.c  -L. -L/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/lib -Wl,-rpath,/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/lib -L. -fstack-protector-strong -rdynamic -Wl,-export-dynamic     -Wl,-rpath,/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/lib -L/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/lib -lruby  -lm   -lc"
checked program was:
/* begin */
1: #include "ruby.h"
2: 
3: int main(int argc, char **argv)
4: {
5:   return 0;
6: }
/* end */

"gcc -I/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/include/ruby-2.6.0/x86_64-linux -I/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/include/ruby-2.6.0/ruby/backward -I/nix/store/27xmmwzrkn3vdly0syy22qi4pnsi14g8-ruby-2.6.5/include/ruby-2.6.0 -I.    -O3 -ggdb3 -Wall -Wextra -Wdeclaration-after-statement -Wdeprecated-declarations -Wduplicated-cond -Wimplicit-function-declaration -Wimplicit-int -Wmisleading-indentation -Wpointer-arith -Wrestrict -Wwrite-strings -Wimplicit-fallthrough=0 -Wmissing-noreturn -Wno-cast-function-type -Wno-constant-logical-operand -Wno-long-long -Wno-missing-field-initializers -Wno-overlength-strings -Wno-packed-bitfield-compat -Wno-parentheses-equality -Wno-self-assign -Wno-tautological-compare -Wno-unused-parameter -Wno-unused-value -Wsuggest-attribute=format -Wsuggest-attribute=noreturn -Wunused-variable  -fPIC   -c conftest.c"
checked program was:
/* begin */
1: #include "ruby.h"
2: 
3: /*top*/
4: #ifndef __GNUC__
5: # error
6: |:/ === __GNUC__ undefined === /:|
7: #endif
/* end */

--------------------

checking for Homebrew... -------------------- no

--------------------

have_package: checking for cairo version (>= 1.2.0)... -------------------- no

--------------------
```
**Notify maintainers**
@manveru @qyliss @zimbatm

**Metadata**
(All these errors from the instructions seem undesired)
```
/nix/store/3s75kd2k27m4s3va1zc4pr67c94wfqpw-nix-info/bin/nix-info: line 69: nix-instantiate: command not found
 - system: `0`
 - host os: `Linux 4.19.78, NixOS, 19.09.736.9bbad4c6254 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
/nix/store/3s75kd2k27m4s3va1zc4pr67c94wfqpw-nix-info/bin/nix-info: line 167: nix-env: command not found
 - version: `0`
/nix/store/3s75kd2k27m4s3va1zc4pr67c94wfqpw-nix-info/bin/nix-info: line 69: nix-instantiate: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88912
