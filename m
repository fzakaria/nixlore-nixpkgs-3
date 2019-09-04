From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.GlibObjectIntrospection seems to be broken
Date: Wed, 04 Sep 2019 18:24:45 +0000
Message-ID: <68116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68116
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`GlibObjectIntrospection` in `perl-packages.nix` seems to be broken, in a way (I think) related to how other `gobject-introspection` things have broken in the past, e.g. #40474. From looking at examples of fixes, e.g. #47059, it looks like it might be necessary to patch the Perl source in `Introspection.pm`, but I don't really understand what's going on so I don't know how. 

**To Reproduce**
Steps to reproduce the behavior:
1. add `cairo` to `buildInputs` for this package so that the tests actually run, as in my PR #68115
2. the tests fail

**Expected behavior**
I tried making a package that depends on `GlibObjectIntrospection`, and got the following error at runtime:

```
Typelib file for namespace 'Gtk', version '3.0' not found at /nix/store/hg8x88wqqbbpf1fab14bcwnjj77agcrf-perl5.30.0-Glib-Object-Introspection-0.047/lib/perl5/site_perl/5.30.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 108.
BEGIN failed--compilation aborted at result/bin/s5pdf line 55.
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68116
