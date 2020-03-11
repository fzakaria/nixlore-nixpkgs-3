From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Wed, 11 Mar 2020 03:37:22 +0000
Message-ID: <75312.rc390729520@nixpkgs.nixlore.dev>
In-Reply-To: <75312.rc389424671@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.rc389424671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r390729520
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mmh";
> +  version = "0.4";
> +  buildInputs = [ ncurses ];
> +  patches = [
> +    ./patches/adjust-bash-completion-script.patch
> +    ./patches/fix-spelling-errors.patch
> +    ./patches/multipart-ascii.patch

In nixpkgs we prefer to fetch patches if possible. Please consider upstreaming the bash completion patch. The "patches" subdirectory is not our standard.
This currently doesn't build on darwin, but it's supposed to, so let's mark it as broken there for now.
```diff
diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
index 34bdc419aa7..efc74d75491 100644
--- a/pkgs/applications/networking/mailreaders/mmh/default.nix
+++ b/pkgs/applications/networking/mailreaders/mmh/default.nix
@@ -1,12 +1,20 @@
-{ stdenv, fetchurl, ncurses }:
+{ stdenv, fetchurl, fetchpatch, ncurses }:
 stdenv.mkDerivation rec {
   pname = "mmh";
   version = "0.4";
   buildInputs = [ ncurses ];
   patches = [
-    ./patches/adjust-bash-completion-script.patch
-    ./patches/fix-spelling-errors.patch
-    ./patches/multipart-ascii.patch
+    ./adjust-bash-completion-script.patch
+    (fetchpatch {
+      name = "mmh-fix-spelling-errors.patch";
+      url = "http://git.marmaro.de/?p=mmh;a=commitdiff_plain;h=d0855b62a07b36c5c5e9c90adbdbac0489027ddd;hp=b272c556cc930991994028c72ee487b38dada93c";
+      sha256 = "1addimmcgzjkznvnr95qkq2p65s8nj5n6mnrrww6app8zzbad3mr";
+    })
+    (fetchpatch {
+      name = "mmh-multipart-ascii.patch";
+      url = "http://git.marmaro.de/?p=mmh;a=commitdiff_plain;h=774ed3d58a95303e92ebaf9928d7b854d89efc1b;hp=adb62752c1b156c218363d87019a4b93df3b1b6f";
+      sha256 = "10bwka6kn2rpv157y7d8hcr7fwkpf9q4ap6xhxny16iqiqlwikgm";
+    })
   ];
   src = fetchurl {
     url = "http://marmaro.de/prog/mmh/files/mmh-${version}.tar.gz";
@@ -17,6 +25,7 @@ stdenv.mkDerivation rec {
     homepage = "http://marmaro.de/prog/mmh";
     license = licenses.bsd3;
     platforms = platforms.unix;
+    broken = stdenv.isDarwin;
     maintainers = with maintainers; [ kaction ];
   };
 }

```
