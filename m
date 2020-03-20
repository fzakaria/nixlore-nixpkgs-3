From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: add support for netdata
Date: Fri, 20 Mar 2020 14:16:08 +0000
Message-ID: <82985.rc395665022@nixpkgs.nixlore.dev>
In-Reply-To: <82985.rc395533281@nixpkgs.nixlore.dev>
References: <82985@nixpkgs.nixlore.dev> <82985.rc395533281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82985#discussion_r395665022
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ioping/default.nix b/pkgs/tools/system/ioping/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "10bv36bqga8sdifxzywzzpjil7vmy62psirz7jbvlsq1bw71aiid";
>    };
>  
> +  patches = [
> +    # Add support for netdata
> +    # https://github.com/koct9i/ioping/pull/41
> +    ./ioping-netdata.patch

```
diff --git a/pkgs/tools/system/ioping/default.nix b/pkgs/tools/system/ioping/default.nix
index 8097fcc9753..b94e2ea8abf 100644
--- a/pkgs/tools/system/ioping/default.nix
+++ b/pkgs/tools/system/ioping/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub
+, withNetdata ? false
+}:
+
+with stdenv.lib;

 stdenv.mkDerivation rec {
   pname = "ioping";
@@ -11,7 +15,7 @@ stdenv.mkDerivation rec {
     sha256 = "10bv36bqga8sdifxzywzzpjil7vmy62psirz7jbvlsq1bw71aiid";
   };

-  patches = [
+  patches = optional withNetdata [
     # Add support for netdata
     # https://github.com/koct9i/ioping/pull/41
     ./ioping-netdata.patch
@@ -19,7 +23,7 @@ stdenv.mkDerivation rec {

   makeFlags = [ "PREFIX=$(out)" ];

-  meta = with stdenv.lib; {
+  meta = {
     description = "Disk I/O latency measuring tool";
     maintainers = with maintainers; [ raskin ];
     platforms = platforms.unix;


```
