From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.idris standard libraries are missing from the derivation
Date: Thu, 09 Apr 2015 04:55:28 +0000
Message-ID: <7014.c91115483@nixpkgs.nixlore.dev>
In-Reply-To: <7014@nixpkgs.nixlore.dev>
References: <7014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7014#issuecomment-91115483
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a diff between the versions of `Setup.hs`:

``` diff
@@ -57,6 +57,13 @@ usesGMP flags =
     Just False -> False
     Nothing -> True

+execOnly :: S.ConfigFlags -> Bool
+execOnly flags =
+  case lookup (FlagName "execonly") (S.configConfigurationsFlags flags) of
+    Just True -> True
+    Just False -> False
+    Nothing -> True
+
 isRelease :: S.ConfigFlags -> Bool
 isRelease flags =
     case lookup (FlagName "release") (S.configConfigurationsFlags flags) of
 @@ -106,7 +113,7 @@ generateVersionModule verbosity dir release = do
                                   "gitHash :: String\n" ++
                                   if release
                                     then "gitHash = \"\"\n"
-                                    else "gitHash = \"-git:" ++ h ++ "\"\n"
+                                    else "gitHash = \"git:" ++ h ++ "\"\n"

 -- Generate a module that contains the lib path for a freestanding Idris
 generateTargetModule verbosity dir targetDir = do
 @@ -176,7 +183,7 @@ getVersion args flags = do
       let buildinfo = (emptyBuildInfo { cppOptions = ["-DVERSION="++hash] }) :: BuildInfo
       return (Just buildinfo, [])

-idrisBuild _ flags _ local = do
+idrisBuild _ flags _ local = unless (execOnly (configFlags local)) $ do
       buildStdLib
       buildRTS
    where
 @@ -199,7 +206,7 @@ idrisBuild _ flags _ local = do
 -- -----------------------------------------------------------------------------
 -- Copy/Install

-idrisInstall verbosity copy pkg local = do
+idrisInstall verbosity copy pkg local = unless (execOnly (configFlags local)) $ do
       installStdLib
       installRTS
    where
```

So a condition for installing the stdlib has been added. This must have broken the Nix build somehow.
