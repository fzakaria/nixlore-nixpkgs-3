From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-user-spark 0.3.2.0-dev -> 0.4.0.1
Date: Wed, 14 Aug 2019 12:13:43 +0000
Message-ID: <66610.c521220817@nixpkgs.nixlore.dev>
In-Reply-To: <66610@nixpkgs.nixlore.dev>
References: <66610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66610#issuecomment-521220817
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Welcome!

You can test by running 

```
nix-build -A super-user-spark
```

in the root of your nixpkgs checkout (I like adding `--dry-run` to see a plan first).

A successful build will create `$PWD/result` as a symlink to the installation so you can run eg:

```
./result/bin/spark parse ...
```

---

I get the following on a `nix-build`:

```
test/SuperUserSpark/Compiler/Gen.hs:29:10: error:
    • Could not deduce (GenUnchecked a)
        arising from a use of ‘Data.GenValidity.$dmshrinkValid’
      from the context: GenValid a
        bound by the instance declaration
        at test/SuperUserSpark/Compiler/Gen.hs:(29,10)-(30,32)
      Possible fix:
        add (GenUnchecked a) to the context of the instance declaration
    • In the expression:
        Data.GenValidity.$dmshrinkValid @(Deployment a)
      In an equation for ‘shrinkValid’:
          shrinkValid = Data.GenValidity.$dmshrinkValid @(Deployment a)
      In the instance declaration for ‘GenValid (Deployment a)’
   |
29 | instance GenValid a =>
   |          ^^^^^^^^^^^^^...

test/SuperUserSpark/Compiler/Gen.hs:36:10: error:
    • Could not deduce (GenUnchecked a)
        arising from a use of ‘Data.GenValidity.$dmshrinkValid’
      from the context: GenValid a
        bound by the instance declaration
        at test/SuperUserSpark/Compiler/Gen.hs:(36,10)-(37,42)
      Possible fix:
        add (GenUnchecked a) to the context of the instance declaration
    • In the expression:
        Data.GenValidity.$dmshrinkValid @(DeploymentDirections a)
      In an equation for ‘shrinkValid’:
          shrinkValid
            = Data.GenValidity.$dmshrinkValid @(DeploymentDirections a)
      In the instance declaration for ‘GenValid (DeploymentDirections a)’
   |
36 | instance GenValid a =>
   |          ^^^^^^^^^^^^^...
```
