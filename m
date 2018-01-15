From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gpsbabel: Fix build with qt59
Date: Mon, 15 Jan 2018 21:03:14 +0000
Message-ID: <33836.c357788557@nixpkgs.nixlore.dev>
In-Reply-To: <33836@nixpkgs.nixlore.dev>
References: <33836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33836#issuecomment-357788557
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, and unexpectedly I might add, I'm getting a bunch of test errors with the patch applied. I also tried the similar patches from [Debian](https://sources.debian.org/src/gpsbabel/1.5.4-2/debian/patches/fix-qt5-build/) and [Gentoo](https://github.com/gentoo/gentoo/tree/master/sci-geosciences/gpsbabel/files)) with the same result:
```
…
@@ -50567,7 +50567,7 @@
         <name>TP8422</name>
       </trkpt>
       <trkpt lat="51.728183724" lon="8.736223217">
-        <ele>95.445312</ele>
+        <ele>95.445313</ele>
         <time>2013-08-15T15:18:59Z</time>
         <speed>460.833344</speed>
         <name>TP8423</name>
@@ -50609,13 +50609,13 @@
         <name>TP8429</name>
       </trkpt>
       <trkpt lat="51.728210427" lon="8.736201283">
-        <ele>95.414062</ele>
+        <ele>95.414063</ele>
         <time>2013-08-15T15:19:00Z</time>
         <speed>477.222229</speed>
         <name>TP8430</name>
       </trkpt>
       <trkpt lat="51.728214242" lon="8.736197468">
-        <ele>95.382812</ele>
+        <ele>95.382813</ele>
         <time>2013-08-15T15:19:00Z</time>
         <speed>487.222229</speed>
         <name>TP8431</name>
@@ -50633,7 +50633,7 @@
         <name>TP8433</name>
       </trkpt>
       <trkpt lat="51.728237130" lon="8.736187931">
-        <ele>95.351562</ele>
+        <ele>95.351563</ele>
         <time>2013-08-15T15:19:00Z</time>
         <speed>539.166687</speed>
         <name>TP8434</name>
@@ -50645,7 +50645,7 @@
         <name>TP8435</name>
       </trkpt>
       <trkpt lat="51.728248574" lon="8.736179348">
-        <ele>95.257812</ele>
+        <ele>95.257813</ele>
         <time>2013-08-15T15:19:00Z</time>
         <speed>548.055542</speed>
         <name>TP8436</name>
@@ -50669,7 +50669,7 @@
         <name>TP8439</name>
       </trkpt>
       <trkpt lat="51.728263833" lon="8.736165997">
-        <ele>95.195312</ele>
+        <ele>95.195313</ele>
         <time>2013-08-15T15:19:01Z</time>
         <speed>522.500000</speed>
         <name>TP8440</name>
@@ -50705,7 +50705,7 @@
         <name>TP8445</name>
       </trkpt>
       <trkpt lat="51.728286721" lon="8.736141201">
-        <ele>95.101562</ele>
+        <ele>95.101563</ele>
         <time>2013-08-15T15:19:01Z</time>
         <speed>511.944458</speed>
         <name>TP8446</name>
ERROR comparing ./reference/skytraq-miniHomer2_8.gpx /tmp/gpsbabel.7357/skytraq-miniHomer2_8.gpx
Running ./testo.d/stackfilter.test
Running ./testo.d/stmsdf.test
Running ./testo.d/stmwpp.test
Running ./testo.d/subrip.test
Running ./testo.d/tef.test
Running ./testo.d/teletype.test
Running ./testo.d/text.test
Running ./testo.d/tiger.test
Running ./testo.d/tmpro.test
Running ./testo.d/tomtom.test
Running ./testo.d/tomtom_asc.test
Running ./testo.d/tomtom_itn.test
Running ./testo.d/tpg.test
Running ./testo.d/tpo.test
Running ./testo.d/track-discard.test
Running ./testo.d/track.test
Running ./testo.d/transform.test
Running ./testo.d/unicsv.test
--- /tmp/gpsbabel.7357/unicsv_subsec.csv	2018-01-15 20:58:26.825191825 +0000
+++ ./reference/unicsv_subsec.csv	1970-01-01 00:00:01.000000000 +0000
@@ -1,12 +1,12 @@
 No,Latitude,Longitude,Name,Date,Time
-1,33.784801,-117.474350,"WPT001",2014/09/17,13:20:20.4
-2,33.784801,-117.474342,"WPT002",2014/09/17,13:20:20.6
-3,33.784801,-117.474342,"WPT003",2014/09/17,13:20:20.8
+1,33.784801,-117.474350,"WPT001",2014/09/17,13:20:20.400
+2,33.784801,-117.474342,"WPT002",2014/09/17,13:20:20.600
+3,33.784801,-117.474342,"WPT003",2014/09/17,13:20:20.800
 4,33.784801,-117.474342,"WPT004",2014/09/17,13:20:21
-5,33.784801,-117.474342,"WPT005",2014/09/17,13:20:21.2
-6,33.784801,-117.474335,"WPT006",2014/09/17,13:20:21.4
-7,33.784801,-117.474335,"WPT007",2014/09/17,13:20:21.6
-8,33.784801,-117.474335,"WPT008",2014/09/17,13:20:21.8
+5,33.784801,-117.474342,"WPT005",2014/09/17,13:20:21.200
+6,33.784801,-117.474335,"WPT006",2014/09/17,13:20:21.400
+7,33.784801,-117.474335,"WPT007",2014/09/17,13:20:21.600
+8,33.784801,-117.474335,"WPT008",2014/09/17,13:20:21.800
 9,33.784805,-117.474327,"WPT009",2014/09/17,13:20:22
-10,33.784805,-117.474327,"WPT010",2014/09/17,13:20:22.2
-11,33.784805,-117.474327,"WPT011",2014/09/17,13:20:22.4
+10,33.784805,-117.474327,"WPT010",2014/09/17,13:20:22.200
+11,33.784805,-117.474327,"WPT011",2014/09/17,13:20:22.400
ERROR comparing /tmp/gpsbabel.7357/unicsv_subsec.csv ./reference/unicsv_subsec.csv
```
Seems like quite an odd test error. With the existing master it builds OK. I will try to dig a bit more but I think it will have to wait until the weekend :-(
