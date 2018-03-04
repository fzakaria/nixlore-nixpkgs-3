From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Revert "lib/maintainers: correct wrong (clashing) github handles"
Date: Sun, 04 Mar 2018 03:34:41 +0000
Message-ID: <36278.patch.52963931cdd9@nixpkgs.nixlore.dev>
In-Reply-To: <36278@nixpkgs.nixlore.dev>
References: <36278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36278/commits/52963931cdd97710b87b7d125fbe7ea79e98a0bc
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8e4c39adeb2c7ffa7e220b7ef609231d94b1e117.
---
 lib/maintainers.nix | 99 +++++++++++++++++++++++++++++----------------
 1 file changed, 65 insertions(+), 34 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 5f47b01ec131..3e415ae32f70 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -316,7 +316,7 @@
   };
   amorsillo = {
     email = "andrew.morsillo@gmail.com";
-    github = "AndrewMorsillo";
+    github = "amorsillo";
     name = "Andrew Morsillo";
   };
   anderspapitto = {
@@ -331,7 +331,7 @@
   };
   andres = {
     email = "ksnixos@andres-loeh.de";
-    github = "kosmikus";
+    github = "andres";
     name = "Andres Loeh";
   };
   andrestylianos = {
@@ -396,7 +396,7 @@
   };
   aristid = {
     email = "aristidb@gmail.com";
-    github = "aristidb";
+    github = "aristid";
     name = "Aristid Breitkreuz";
   };
   arobyn = {
@@ -476,6 +476,7 @@
   };
   balajisivaraman = {
     email = "sivaraman.balaji@gmail.com";
+    github = "balajisivaraman";
     name = "Balaji Sivaraman";
   };
   barrucadu = {
@@ -689,6 +690,7 @@
   };
   chattered = {
     email = "me@philscotted.com";
+    github = "chattered";
     name = "Phil Scott";
   };
   chiiruno = {
@@ -778,7 +780,7 @@
   };
   coconnor = {
     email = "coreyoconnor@gmail.com";
-    github = "coreyoconnor";
+    github = "coconnor";
     name = "Corey O'Connor";
   };
   codsl = {
@@ -873,6 +875,7 @@
   };
   dasuxullebt = {
     email = "christoph.senjak@googlemail.com";
+    github = "dasuxullebt";
     name = "Christoph-Simon Senjak";
   };
   david50407 = {
@@ -917,7 +920,7 @@
   };
   derchris = {
     email = "derchris@me.com";
-    github = "derchrisuk";
+    github = "derchris";
     name = "Christian Gerbrandt";
   };
   dermetfan = {
@@ -1017,6 +1020,7 @@
   };
   drewkett = {
     email = "burkett.andrew@gmail.com";
+    github = "drewkett";
     name = "Andrew Burkett";
   };
   dsferruzza = {
@@ -1086,7 +1090,7 @@
   };
   eelco = {
     email = "eelco.dolstra@logicblox.com";
-    github = "edolstra";
+    github = "eelco";
     name = "Eelco Dolstra";
   };
   ehegnes = {
@@ -1096,6 +1100,7 @@
   };
   ehmry = {
     email = "emery@vfemail.net";
+    github = "ehmry";
     name = "Emery Hemingway";
   };
   eikek = {
@@ -1115,7 +1120,7 @@
   };
   eleanor = {
     email = "dejan@proteansec.com";
-    github = "proteansec";
+    github = "eleanor";
     name = "Dejan Lukan";
   };
   elijahcaine = {
@@ -1145,6 +1150,7 @@
   };
   epitrochoid = {
     email = "mpcervin@uncg.edu";
+    github = "epitrochoid";
     name = "Mabry Cervin";
   };
   eqyiel = {
@@ -1313,6 +1319,7 @@
   };
   fuzzy-id = {
     email = "hacking+nixos@babibo.de";
+    github = "fuzzy-id";
     name = "Thomas Bach";
   };
   fxfactorial = {
@@ -1327,7 +1334,7 @@
   };
   gal_bolle = {
     email = "florent.becker@ens-lyon.org";
-    github = "FlorentBecker";
+    github = "galbolle";
     name = "Florent Becker";
   };
   garbas = {
@@ -1342,7 +1349,7 @@
   };
   gavin = {
     email = "gavin@praxeology.co.uk";
-    github = "gavinrogers";
+    github = "gavin";
     name = "Gavin Rogers";
   };
   gebner = {
@@ -1357,7 +1364,7 @@
   };
   genesis = {
     email = "ronan@aimao.org";
-    github = "bignaux";
+    github = "genesis";
     name = "Ronan Bignaux";
   };
   georgewhewell = {
@@ -1492,16 +1499,17 @@
   };
   hhm = {
     email = "heehooman+nixpkgs@gmail.com";
-    github = "hhm0";
+    github = "hhm";
     name = "hhm";
   };
   hinton = {
     email = "t@larkery.com";
+    github = "hinton";
     name = "Tom Hinton";
   };
   hodapp = {
     email = "hodapp87@gmail.com";
-    github = "Hodapp87";
+    github = "hodapp";
     name = "Chris Hodapp";
   };
   hrdinka = {
@@ -1561,6 +1569,7 @@
   };
   ivan-tkatchev = {
     email = "tkatchev@gmail.com";
+    github = "ivan-tkatchev";
     name = "Ivan Tkatchev";
   };
   ixmatus = {
@@ -1615,6 +1624,7 @@
   };
   jcumming = {
     email = "jack@mudshark.org";
+    github = "jcumming";
     name = "Jack Cummings";
   };
   jdagilliland = {
@@ -1699,6 +1709,7 @@
   };
   joelteon = {
     email = "me@joelt.io";
+    github = "joelteon";
     name = "Joel Taylor";
   };
   johbo = {
@@ -1773,6 +1784,7 @@
   };
   jwilberding = {
     email = "jwilberding@afiniate.com";
+    github = "jwilberding";
     name = "Jordan Wilberding";
   };
   jyp = {
@@ -1802,6 +1814,7 @@
   };
   karolchmist = {
     email = "info+nix@chmist.com";
+    github = "karolchmist";
     name = "karolchmist";
   };
   kentjames = {
@@ -1850,7 +1863,7 @@
   };
   koral = {
     email = "koral@mailoo.org";
-    github = "k0ral";
+    github = "koral";
     name = "Koral";
   };
   kovirobi = {
@@ -1890,7 +1903,7 @@
   };
   lassulus = {
     email = "lassulus@gmail.com";
-    github = "Lassulus";
+    github = "lassulus";
     name = "Lassulus";
   };
   layus = {
@@ -1970,7 +1983,7 @@
   };
   linus = {
     email = "linusarver@gmail.com";
-    github = "listx";
+    github = "linus";
     name = "Linus Arver";
   };
   lluchs = {
@@ -2059,6 +2072,7 @@
   };
   m3tti = {
     email = "mathaeus.peter.sander@gmail.com";
+    github = "m3tti";
     name = "Mathaeus Sander";
   };
   ma27 = {
@@ -2207,6 +2221,7 @@
   };
   metabar = {
     email = "softs@metabarcoding.org";
+    github = "metabar";
     name = "Celine Mercier";
   };
   mgdelacroix = {
@@ -2266,6 +2281,7 @@
   };
   miltador = {
     email = "miltador@yandex.ua";
+    github = "miltador";
     name = "Vasiliy Solovey";
   };
   mimadrid = {
@@ -2343,6 +2359,11 @@
     github = "moretea";
     name = "Maarten Hoogendoorn";
   };
+  mornfall = {
+    email = "me@mornfall.net";
+    github = "mornfall";
+    name = "Petr Ročkai";
+  };
   mounium = {
     email = "muoniurn@gmail.com";
     github = "mounium";
@@ -2375,6 +2396,7 @@
   };
   msackman = {
     email = "matthew@wellquite.org";
+    github = "msackman";
     name = "Matthew Sackman";
   };
   mschristiansen = {
@@ -2399,12 +2421,12 @@
   };
   mtreskin = {
     email = "zerthurd@gmail.com";
-    github = "Zert";
+    github = "mtreskin";
     name = "Max Treskin";
   };
   mudri = {
     email = "lamudri@gmail.com";
-    github = "laMudri";
+    github = "mudri";
     name = "James Wood";
   };
   muflax = {
@@ -2553,7 +2575,7 @@
   };
   offline = {
     email = "jakahudoklin@gmail.com";
-    github = "offlinehacker";
+    github = "offline";
     name = "Jaka Hudoklin";
   };
   oida = {
@@ -2642,7 +2664,7 @@
   };
   pashev = {
     email = "pashev.igor@gmail.com";
-    github = "ip1981";
+    github = "pashev";
     name = "Igor Pashev";
   };
   patternspandemic = {
@@ -2727,6 +2749,7 @@
   };
   piotr = {
     email = "ppietrasa@gmail.com";
+    github = "piotr";
     name = "Piotr Pietraszkiewicz";
   };
   pjbarnoy = {
@@ -2761,7 +2784,7 @@
   };
   pmeunier = {
     email = "pierre-etienne.meunier@inria.fr";
-    github = "P-E-Meunier";
+    github = "pmeunier";
     name = "Pierre-Étienne Meunier";
   };
   pmiddend = {
@@ -2811,6 +2834,7 @@
   };
   pstn = {
     email = "philipp@xndr.de";
+    github = "pstn";
     name = "Philipp Steinpaß";
   };
   puffnfresh = {
@@ -2829,7 +2853,7 @@
   };
   ragge = {
     email = "r.dahlen@gmail.com";
-    github = "ragnard";
+    github = "ragge";
     name = "Ragnar Dahlen";
   };
   ralith = {
@@ -2854,16 +2878,17 @@
   };
   raskin = {
     email = "7c6f434c@mail.ru";
-    github = "7c6f434c";
+    github = "raskin";
     name = "Michael Raskin";
   };
   ravloony = {
     email = "ravloony@gmail.com";
+    github = "ravloony";
     name = "Tom Macdonald";
   };
   razvan = {
     email = "razvan.panda@gmail.com";
-    github = "razvan-panda";
+    github = "razvan";
     name = "Răzvan Flavius Panda";
   };
   rbasso = {
@@ -2898,7 +2923,7 @@
   };
   renzo = {
     email = "renzocarbonara@gmail.com";
-    github = "k0001";
+    github = "renzo";
     name = "Renzo Carbonara";
   };
   retrry = {
@@ -3083,7 +3108,7 @@
   };
   sander = {
     email = "s.vanderburg@tudelft.nl";
-    github = "svanderburg";
+    github = "sander";
     name = "Sander van der Burg";
   };
   sargon = {
@@ -3167,7 +3192,7 @@
   };
   shell = {
     email = "cam.turn@gmail.com";
-    github = "VShell";
+    github = "shell";
     name = "Shell Turner";
   };
   shlevy = {
@@ -3212,6 +3237,7 @@
   };
   sjourdois = {
     email = "sjourdois@gmail.com";
+    github = "sjourdois";
     name = "Stéphane ‘kwisatz’ Jourdois";
   };
   skeidel = {
@@ -3221,6 +3247,7 @@
   };
   skrzyp = {
     email = "jot.skrzyp@gmail.com";
+    github = "skrzyp";
     name = "Jakub Skrzypnik";
   };
   sleexyz = {
@@ -3230,7 +3257,7 @@
   };
   smironov = {
     email = "grrwlf@gmail.com";
-    github = "grwlf";
+    github = "smironov";
     name = "Sergey Mironov";
   };
   snyh = {
@@ -3355,7 +3382,7 @@
   };
   taeer = {
     email = "taeer@necsi.edu";
-    github = "Radvendii";
+    github = "taeer";
     name = "Taeer Bar-Yam";
   };
   tailhook = {
@@ -3420,7 +3447,7 @@
   };
   thammers = {
     email = "jawr@gmx.de";
-    github = "tobias-hammerschmidt";
+    github = "thammers";
     name = "Tobias Hammerschmidt";
   };
   thanegill = {
@@ -3435,7 +3462,7 @@
   };
   theuni = {
     email = "ct@flyingcircus.io";
-    github = "ctheune";
+    github = "theuni";
     name = "Christian Theune";
   };
   thoughtpolice = {
@@ -3510,12 +3537,12 @@
   };
   trevorj = {
     email = "nix@trevor.joynson.io";
-    github = "akatrevorjay";
+    github = "trevorj";
     name = "Trevor Joynson";
   };
   trino = {
     email = "muehlhans.hubert@ekodia.de";
-    github = "hmuehlhans";
+    github = "trino";
     name = "Hubert Mühlhans";
   };
   troydm = {
@@ -3525,6 +3552,7 @@
   };
   tstrobel = {
     email = "4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains";
+    github = "tstrobel";
     name = "Thomas Strobel";
   };
   ttuegel = {
@@ -3549,7 +3577,7 @@
   };
   tweber = {
     email = "tw+nixpkgs@360vier.de";
-    github = "thorstenweber83";
+    github = "tweber";
     name = "Thorsten Weber";
   };
   twey = {
@@ -3713,6 +3741,7 @@
   };
   wedens = {
     email = "kirill.wedens@gmail.com";
+    github = "wedens";
     name = "wedens";
   };
   willibutz = {
@@ -3722,10 +3751,12 @@
   };
   willtim = {
     email = "tim.williams.public@gmail.com";
+    github = "willtim";
     name = "Tim Philip Williams";
   };
   winden = {
     email = "windenntw@gmail.com";
+    github = "winden";
     name = "Antonio Vargas Gonzalez";
   };
   wizeman = {
@@ -3865,7 +3896,7 @@
   };
   zalakain = {
     email = "contact@unaizalakain.info";
-    github = "umazalakain";
+    github = "zalakain";
     name = "Unai Zalakain";
   };
   zarelit = {
