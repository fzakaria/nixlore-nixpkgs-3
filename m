From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugp22: try to fix dates (r13y)
Date: Tue, 11 Feb 2020 03:52:50 +0000
Message-ID: <78781.c584468426@nixpkgs.nixlore.dev>
In-Reply-To: <78781@nixpkgs.nixlore.dev>
References: <78781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78781#issuecomment-584468426
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 9aa92fd6829..82c9c312611 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
     sed -i 's,"libpcsclite\.so[^"]*","${stdenv.lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
   ''; #" fix Emacs syntax highlighting :-(
 
+  preConfigure = "export SOURCE_DATE_EPOCH=1";
+
   pinentryBinaryPath = pinentry.binaryPath or "bin/pinentry";
   configureFlags = [
     "--with-libgpg-error-prefix=${libgpgerror.dev}"
```
On my NixOS machine with sandboxes on the current master branch, this is all that's required to make `nix-build --check` pass, or so it seems.
