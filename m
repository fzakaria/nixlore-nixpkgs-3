From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqitchPg fails on macOS
Date: Tue, 17 Dec 2019 19:52:18 +0000
Message-ID: <75831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75831
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p sqitchPg --run 'sqitch --version'` fails with the following error on macOS:

```
/nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/.sqitch-wrapped: line 3: our: command not found
/nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/.sqitch-wrapped: /nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/sqitch: line 4: syntax error near unexpected token `('
/nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/.sqitch-wrapped: /nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/sqitch: line 4: `use POSIX qw(setlocale);'
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p sqitchPg --run 'sqitch --version'`

**Expected behavior**

sqitch's version should be printed.


**Additional context**

`/nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/.sqitch-wrapped` seems to be the original *sqitch* main file, while `/nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/sqitch` exports `PERL5LIB` in preparation of calling the original (perl) main file.

However, `/nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/.sqitch-wrapped` still contains a shebang with all the library paths (each path is appended five times, but that's a different matter) as the `PERL5LIB` environment variable, and when it's called, it fails with this error:

`zsh: /nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/.sqitch-wrapped: bad interpreter: /nix/store/n1ka656v5wvklzscbvaamzcx3nwxqv37-perl-5.30.0/bin/perl -w -CAS -I/nix/store/n1ka656v5wvklzscbvaamzcx3nwxqv37-perl-5.: exec format error`

Trial and error shows that limiting the shebang line to 512 character fixes the “exec format error” issue, and since there is no need to add all the `-I` paths (five times) to the shebang – since they are in the `PERL5LIB` enviroment variable set by `/nix/store/48lf3zqbfkfl5nfnvqa9g4r55bag0l8d-sqitch-pg-1.0.0/bin/sqitch` – they can be removed. **This fixes the issue**.

**Metadata**

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ehamberg): `"nixpkgs-20.03pre204216.cc6cf0a96a6"`
 - channels(root): `"nixpkgs-18.09pre139198.9d0b6b9dfc9"`
 - nixpkgs: `/Users/ehamberg/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75831
