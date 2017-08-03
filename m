From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Thu, 03 Aug 2017 21:53:02 +0000
Message-ID: <27873.c320100309@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-320100309
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 OK, the problem is that the observable behavior of `findInputs` was changed.

I applied the following instrumentation to the emacs wrapper generator:

```
diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index e41b1fd6a2..8f6fa5afad 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -60,7 +60,9 @@ stdenv.mkDerivation {
 
      local requires
      for pkg in $explicitRequires; do
+       echo "Finding inputs for [$pkg]"
        findInputs $pkg requires propagated-user-env-packages
+       echo "- Required packages [$requires]"
      done
      # requires now holds all requested packages and their transitive dependencies
 
@@ -80,7 +82,10 @@ stdenv.mkDerivation {
        linkPath "$1" "share/emacs/site-lisp" "share/emacs/site-lisp"
      }
 
+     echo "Required packages [$requires]"
+
      for pkg in $requires; do
+       echo "Linking package [$pkg]"
        linkEmacsPackage $pkg
      done
 ```

I then used `nix-shell` to invoke the same expression on the last working commit 2a48a62b9c, and `HEAD`.  The working version outputs:

```
bash-4.4$ nix-shell --packages 'emacsWithPackages (p: with p.melpaStablePackages; [bind-key use-package])'
these derivations will be built:
  /nix/store/n09d070d5d5shw9jn7jrnynpprhx9ijq-emacs-packages-deps.drv
  /nix/store/lsmr9dfr80s49c1c7qwhwqnhc5x82sd6-emacs-with-packages-25.2.drv
building path(s) ‘/nix/store/yffan83hgpv3m464zalaqrk47aqgffrr-emacs-packages-deps’
Finding inputs for [/nix/store/xxd31fwgzhflwdwnjwa0sfpfd56hqa6i-emacs-bind-key-2.3]
- Required packages [ /nix/store/xxd31fwgzhflwdwnjwa0sfpfd56hqa6i-emacs-bind-key-2.3 ]
Finding inputs for [/nix/store/hswyv4hiyx19dzj9mj23qbyny3q9hrvp-emacs-use-package-2.3]
- Required packages [ /nix/store/xxd31fwgzhflwdwnjwa0sfpfd56hqa6i-emacs-bind-key-2.3  /nix/store/hswyv4hiyx19dzj9mj23qbyny3q9hrvp-emacs-use-package-2.3  /nix/store/a7di8ys1wwz2v1fj5l6j1lsmyhczvrnb-emacs-diminish-0.45 ]
Required packages [ /nix/store/xxd31fwgzhflwdwnjwa0sfpfd56hqa6i-emacs-bind-key-2.3  /nix/store/hswyv4hiyx19dzj9mj23qbyny3q9hrvp-emacs-use-package-2.3  /nix/store/a7di8ys1wwz2v1fj5l6j1lsmyhczvrnb-emacs-diminish-0.45 ]
Linking package [/nix/store/xxd31fwgzhflwdwnjwa0sfpfd56hqa6i-emacs-bind-key-2.3]
Linking package [/nix/store/hswyv4hiyx19dzj9mj23qbyny3q9hrvp-emacs-use-package-2.3]
Linking package [/nix/store/a7di8ys1wwz2v1fj5l6j1lsmyhczvrnb-emacs-diminish-0.45]
building path(s) ‘/nix/store/n11g1indmbfd1w4b8s66bh8qxpq2yrqn-emacs-with-packages-25.2’
installing
```

In a version with your changes, we instead get the output:

```
bash-4.4$ nix-shell --packages 'emacsWithPackages (p: with p.melpaStablePackages; [bind-key use-package])'
these derivations will be built:
  /nix/store/36av16yvi71vd6a0v5bxa845rwa9v4im-emacs-packages-deps.drv
  /nix/store/as3bswfxqvhx9fkgyamgizkcpx5wl9fw-emacs-with-packages-25.2.drv
building path(s) ‘/nix/store/i63ki8a3hw0p0a4r2crj53kal1qf2lgj-emacs-packages-deps’
Finding inputs for [/nix/store/2wnx9x9h29kwzgiwqh8bycwz3b6lavps-emacs-bind-key-2.3]
- Required packages [/nix/store/2wnx9x9h29kwzgiwqh8bycwz3b6lavps-emacs-bind-key-2.3]
Finding inputs for [/nix/store/fpwrs2dnc594hzgs3fksv75x5kj6fha0-emacs-use-package-2.3]
- Required packages [/nix/store/2wnx9x9h29kwzgiwqh8bycwz3b6lavps-emacs-bind-key-2.3]
Required packages [/nix/store/2wnx9x9h29kwzgiwqh8bycwz3b6lavps-emacs-bind-key-2.3]
Linking package [/nix/store/2wnx9x9h29kwzgiwqh8bycwz3b6lavps-emacs-bind-key-2.3]
building path(s) ‘/nix/store/r7laf4b5dri357a8qswwl4pxj52jhll0-emacs-with-packages-25.2’
installing
```

Clearly the list of required packages isn't getting modified.
```
