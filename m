From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electrum: No matching distribution found for qdarkstyle<2.7
Date: Thu, 20 Feb 2020 10:51:47 +0000
Message-ID: <80621.c588951120@nixpkgs.nixlore.dev>
In-Reply-To: <80621@nixpkgs.nixlore.dev>
References: <80621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80621#issuecomment-588951120
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this patch to remove the <2.7 restriction and electrum seems to work just fine.
```
diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index df95b26b9c5..7a52e06c207 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -90,6 +90,7 @@ python3Packages.buildPythonApplication {
   '' + (if enableQt then ''
     substituteInPlace ./electrum/qrscanner.py \
       --replace ${libzbar_name} ${zbar.lib}/lib/libzbar${stdenv.hostPlatform.extensions.sharedLibrary}
+    sed -i 's/qdarkstyle<2.7/qdarkstyle/' contrib/requirements/requirements.txt
   '' else ''
     sed -i '/qdarkstyle/d' contrib/requirements/requirements.txt
   '');
```
Apparently the reason for enforcing qdarkstyle<2.7 is to avoid making `helpdev` a dependency, per commit https://github.com/spesmilo/electrum/commit/046518d7f73fdee30fb974b283780fc4691a614e

I'll check with upstream to see what they intend to do.
