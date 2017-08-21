From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] busybox: 1.27.1 -> 1.27.2
Date: Mon, 21 Aug 2017 01:40:56 +0000
Message-ID: <28401.c323627505@nixpkgs.nixlore.dev>
In-Reply-To: <28401@nixpkgs.nixlore.dev>
References: <28401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28401#issuecomment-323627505
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shall we write it down?
````
diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index bab8c5502d..56ca7283ef 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -29,6 +29,9 @@ in
 stdenv.mkDerivation rec {
   name = "busybox-1.27.1";
 
+  # Note to whoever is updating busybox: please verify that:
+  #   nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
+  # still builds after the update.
   src = fetchurl {
     url = "http://busybox.net/downloads/${name}.tar.bz2";
     sha256 = "0dprylmcignrp29g41nkwr1b30v7i5x21lwymp3b93i1zd9sr468";
````
