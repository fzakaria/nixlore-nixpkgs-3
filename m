From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dune: 1.9.2 -> 1.10.0
Date: Tue, 04 Jun 2019 14:58:53 +0000
Message-ID: <62256.c498708989@nixpkgs.nixlore.dev>
In-Reply-To: <62256@nixpkgs.nixlore.dev>
References: <62256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62256#issuecomment-498708989
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch fixes the build for camomile and all the packages that depend on it (including virt-top):

```diff
diff --git a/pkgs/development/ocaml-modules/camomile/default.nix b/pkgs/development/ocaml-modules/camomile/default.nix
index f21e7643afe..815acf78914 100644
--- a/pkgs/development/ocaml-modules/camomile/default.nix
+++ b/pkgs/development/ocaml-modules/camomile/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchFromGitHub, buildDunePackage, cppo }:
+{ stdenv, fetchurl, fetchFromGitHub, buildDunePackage, cppo }:
 
 buildDunePackage rec {
   pname = "camomile";
-       version = "1.0.1";
+       version = "git-pr-76";
 
        src = fetchFromGitHub {
                owner = "yoriyuki";
                repo = pname;
-               rev = version;
-               sha256 = "1pfxr9kzkpd5bsdqrpxasfxkawwkg4cpx3m1h6203sxi7qv1z3fn";
+               rev = "59e350d7988b90b068d4075512d1ad6002fdea4c";
+               sha256 = "1zlrf2ij70x83rncbsbjw0f4l4sxjylkhhx6ayg2n57zqwhmb999";
        };
 
        buildInputs = [ cppo ];
```

This is basically updating to the version of camomile of yoriyuki/Camomile#76.
