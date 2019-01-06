From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sun, 06 Jan 2019 23:32:24 +0000
Message-ID: <53261.c451785799@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#issuecomment-451785799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace thanks for all your feedback on this. I've learned a lot! Can I get a final thumbs-up before I squash and force-push?

@eamsden You're very welcome :smile: 

One concern left unaddressed is 
> I looked at the source code and they want either the ledger or hledger executables in PATH.

We'd like to explicitly declare this dependency and not rely on any global state.
This is important for having a reproducible setup.

So what we could do is add an optional parameter to `ledger-autosync` where someone could enable which program/s they'd want. Also default to using just `ledger`.

Maybe like?

```diff
diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
index 4cddf5c904b..98f90934de8 100644
--- a/pkgs/applications/office/ledger-autosync/default.nix
+++ b/pkgs/applications/office/ledger-autosync/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, python3Packages, fetchFromGitHub, ledger, hledger }:
+{ stdenv, python3Packages, fetchFromGitHub, ledger, hledger, withLedger ? true, withHledger ? false }:
 
 python3Packages.buildPythonApplication rec {
   pname = "ledger-autosync";
@@ -31,7 +31,8 @@ python3Packages.buildPythonApplication rec {
     pycparser  
     secretstorage  
     six  
-  ];  
+  ] ++ stdenv.lib.optionals withLedger [ ledger ]
+    ++ stdenv.lib.optionals withHledger [ hledger ];
   
   # Checks require ledger as a python package,
   # ledger does not support python3 while ledger-autosync requires it.
```

Though I think that could look simpler.
