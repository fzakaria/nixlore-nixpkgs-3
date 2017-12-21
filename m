From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] kde-applications: 17.08.3 -> 17.12.0
Date: Thu, 21 Dec 2017 08:56:00 +0000
Message-ID: <32927.patch.300ee45dfb95@nixpkgs.nixlore.dev>
In-Reply-To: <32927@nixpkgs.nixlore.dev>
References: <32927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32927/commits/300ee45dfb95c1c70704b66f8cfd842a9a744288
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 2238 ++++++++++++--------------------
 2 files changed, 848 insertions(+), 1392 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 1542b9c25190..5a12918fb978 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/applications/17.08.3/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/applications/17.12.0/ -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 2edfb0d79bb3..4f6146598a19 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -3,2235 +3,1691 @@
 
 {
   akonadi = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-17.08.3.tar.xz";
-      sha256 = "01sn0c5b679v76djpd7rx3cgzn3idpsjc3m3wgrvjzfyqs18f2al";
-      name = "akonadi-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-17.12.0.tar.xz";
+      sha256 = "0f42wfsicibls845a50b7fzxcdyyi8k9g4l5jpf9si3q6imvq2zn";
+      name = "akonadi-17.12.0.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-calendar-17.08.3.tar.xz";
-      sha256 = "1w14a27k0hw4i9vnv2bkh12jpvb6jh31i6jd4hxaxvvmmjwl68b6";
-      name = "akonadi-calendar-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-calendar-17.12.0.tar.xz";
+      sha256 = "196gn9lbyw8dv2w4a8j1fy85hql9q8f4ps6pf7pas2pcvja3j68x";
+      name = "akonadi-calendar-17.12.0.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-calendar-tools-17.08.3.tar.xz";
-      sha256 = "19b5my6svq32nwagkq5p0al7mzf844d4pp0764irgdcfk6ciakkw";
-      name = "akonadi-calendar-tools-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-calendar-tools-17.12.0.tar.xz";
+      sha256 = "19wgijhmv3kjbwdplw9ggs1plhgd2n16aqs0wyhb18wkjv4dgl08";
+      name = "akonadi-calendar-tools-17.12.0.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadiconsole-17.08.3.tar.xz";
-      sha256 = "1ccmdarzb60f22ypnfmr1gzrc7byw08c2h3zhni9g1jab327i2vk";
-      name = "akonadiconsole-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadiconsole-17.12.0.tar.xz";
+      sha256 = "0xz9vr49qfsry76rmmyfm78k6wqwbsx40nkhyim0pf5npa3ax0v5";
+      name = "akonadiconsole-17.12.0.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-contacts-17.08.3.tar.xz";
-      sha256 = "0fh9rja4dlvambx6ig4gszgr26rrxfhmgdn0541fsg5hpkpifsx9";
-      name = "akonadi-contacts-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-contacts-17.12.0.tar.xz";
+      sha256 = "17sxdayliw78vsnpknl81b8cd3kaz8aiblgjsh3xl9kdrmm1y0nj";
+      name = "akonadi-contacts-17.12.0.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-import-wizard-17.08.3.tar.xz";
-      sha256 = "1hza7bl6anzxp32dpw79v73lgqssmdw32qhkinnacws7x9kcvpag";
-      name = "akonadi-import-wizard-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-import-wizard-17.12.0.tar.xz";
+      sha256 = "0pi08ab58wc6zxvw9pdkrnk5y6sg4ydb2a4dsyrb1dmzywrqcjk2";
+      name = "akonadi-import-wizard-17.12.0.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-mime-17.08.3.tar.xz";
-      sha256 = "1374wvyh29ba5s60m8przch5rmxvxzc2kjfw1gxhkrl7k8hfi4k8";
-      name = "akonadi-mime-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-mime-17.12.0.tar.xz";
+      sha256 = "04snsl5152b4jfgvdg2115z06zql15ny0pjs9iqld3mmmc371317";
+      name = "akonadi-mime-17.12.0.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-notes-17.08.3.tar.xz";
-      sha256 = "0bnr6j8pqqx6hg8hq51yzaky5hyym5lxyj9rwcsmm75x2c29wxb7";
-      name = "akonadi-notes-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-notes-17.12.0.tar.xz";
+      sha256 = "0ckr0c0zd8f2703gkrviilqxd5kfwm7ca77728hvzccs33nr1jr4";
+      name = "akonadi-notes-17.12.0.tar.xz";
     };
   };
   akonadi-search = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akonadi-search-17.08.3.tar.xz";
-      sha256 = "16d6v2d1irh02kd4dcvjhv17sqkps4xq4dpa4x1wb3q5qzxhmqcr";
-      name = "akonadi-search-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akonadi-search-17.12.0.tar.xz";
+      sha256 = "1kmqybhk47r6wr15aqg4j4z47yl0qzyllrnpcksm5ggfam8m2k58";
+      name = "akonadi-search-17.12.0.tar.xz";
     };
   };
   akregator = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/akregator-17.08.3.tar.xz";
-      sha256 = "1jd48yj9sl4z46qfk3qkm98q33f1qblsyjdr7ff8znxkg2pw5xg6";
-      name = "akregator-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/akregator-17.12.0.tar.xz";
+      sha256 = "0lmjiw6b2ckfrq9c1xwrhdg5f3sgrh9l1hrxc5k0xyhx8hnbqj9r";
+      name = "akregator-17.12.0.tar.xz";
     };
   };
   analitza = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/analitza-17.08.3.tar.xz";
-      sha256 = "1j0z63sfah2ypjb3szcr7dqndw18lcy8l9440q8kzq0gyl83cn3v";
-      name = "analitza-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/analitza-17.12.0.tar.xz";
+      sha256 = "0y418j7y2lhy5mp03irqpg8lgzqmwynfc8lkmf1rxj4445z8lpg2";
+      name = "analitza-17.12.0.tar.xz";
     };
   };
   ark = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ark-17.08.3.tar.xz";
-      sha256 = "1qz333nd23x4ldx675cxs7ka2vz45xmkfsakdg8m3x26i7jnl86x";
-      name = "ark-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ark-17.12.0.tar.xz";
+      sha256 = "0l4agh5nd3v8chm75gha3fc6w0qzl60m28i2syfb6090xr7di5s3";
+      name = "ark-17.12.0.tar.xz";
     };
   };
   artikulate = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/artikulate-17.08.3.tar.xz";
-      sha256 = "13hg9cjdwhfya57xan96ma55msani0lx7v55zh0hv0jab9fxgv1n";
-      name = "artikulate-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/artikulate-17.12.0.tar.xz";
+      sha256 = "042wf2h5jrj7dmpks6nj9vvqrc4xfw2n97lvindndhmj6sia1h72";
+      name = "artikulate-17.12.0.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/audiocd-kio-17.08.3.tar.xz";
-      sha256 = "0n1xfypn2m56iw65p52yfbbqn17c6kc1x8syh35ifg9c1147y8ar";
-      name = "audiocd-kio-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/audiocd-kio-17.12.0.tar.xz";
+      sha256 = "1nwwwsklz98dj4wvb5bbgphpw42vhnj7gxjgvskf52ap9q4y6xkm";
+      name = "audiocd-kio-17.12.0.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/baloo-widgets-17.08.3.tar.xz";
-      sha256 = "031yhv8ivqzr63maylsin60hfv45awry6xigfy0kfqj06q63944g";
-      name = "baloo-widgets-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/baloo-widgets-17.12.0.tar.xz";
+      sha256 = "1j8p0vfp3x8a5kbqjak8ikmby5hzabcwwa0n4lic596mb2s2v9xd";
+      name = "baloo-widgets-17.12.0.tar.xz";
     };
   };
   blinken = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/blinken-17.08.3.tar.xz";
-      sha256 = "15nnsyqy73inqqys1r8khh1vvl24ljmgjpxlqg8vlfb6d8dsc8yx";
-      name = "blinken-17.08.3.tar.xz";
-    };
-  };
-  blogilo = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/blogilo-17.08.3.tar.xz";
-      sha256 = "18vbvs5cih9vcxfqsia35q8bzc4ldzaajvnv9iqmisg060fxfwi9";
-      name = "blogilo-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/blinken-17.12.0.tar.xz";
+      sha256 = "0djzv65akvpi69nfv9jjjff986a7ph0mlw916m1iqiwg91ix1car";
+      name = "blinken-17.12.0.tar.xz";
     };
   };
   bomber = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/bomber-17.08.3.tar.xz";
-      sha256 = "1rmjlhyc46jxjsc303zl56c3k15q1qvp4yfl78v5l2pwmk8vdxzn";
-      name = "bomber-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/bomber-17.12.0.tar.xz";
+      sha256 = "0cr72ym979dka7bw773ng85db2qix7ikw4pwncvan07x9c6kr0p9";
+      name = "bomber-17.12.0.tar.xz";
     };
   };
   bovo = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/bovo-17.08.3.tar.xz";
-      sha256 = "1npzzjgzhgbv7pnz3j9if2c5qa5b9ghzj7llp8yndf6dz31qibps";
-      name = "bovo-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/bovo-17.12.0.tar.xz";
+      sha256 = "0m4sr7ym469lkpmc4syx0b90nn0l52iwiz59gw70bw394vmd88cn";
+      name = "bovo-17.12.0.tar.xz";
     };
   };
   calendarsupport = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/calendarsupport-17.08.3.tar.xz";
-      sha256 = "1ii3h42jkskrizg29ii17jkdxgsqs3lwzsd7ypgw1k8gk9fyyqxh";
-      name = "calendarsupport-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/calendarsupport-17.12.0.tar.xz";
+      sha256 = "0vm6fp6cla3gwvznlzn69d9lc7nca8ns54j7jwd509gi4ssmh2bb";
+      name = "calendarsupport-17.12.0.tar.xz";
     };
   };
   cantor = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/cantor-17.08.3.tar.xz";
-      sha256 = "0yz71lxwzl5r9k2fzs4iyhyx811rc77m6n1lqagd2c29hnnchn9w";
-      name = "cantor-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/cantor-17.12.0.tar.xz";
+      sha256 = "10zpv1j9h6cjpxkp4dc982zyw5dqzdayljfbwywxdqryxdw00rlw";
+      name = "cantor-17.12.0.tar.xz";
     };
   };
   cervisia = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/cervisia-17.08.3.tar.xz";
-      sha256 = "0272zf51rn1a9k796fspp456zq6j21bddfn7r350pd6ra19ay7j8";
-      name = "cervisia-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/cervisia-17.12.0.tar.xz";
+      sha256 = "0blzqh51ii6a9ys64xphzgah1cvxaqxrxpvbhxvldywry9brbbhg";
+      name = "cervisia-17.12.0.tar.xz";
     };
   };
   dolphin = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/dolphin-17.08.3.tar.xz";
-      sha256 = "02bb66411jy03s4wicalnsl6sxmslhdb3wxsqh7sdyh63llna5b5";
-      name = "dolphin-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/dolphin-17.12.0.tar.xz";
+      sha256 = "0swc8f502v3cvanxsry77bvwqzlspk934hcaahzklfigv7v5kg9v";
+      name = "dolphin-17.12.0.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/dolphin-plugins-17.08.3.tar.xz";
-      sha256 = "1s2rjrvfs5i87gx3fsz0mqdr7106ds5747wq6n2sfzjkvippygay";
-      name = "dolphin-plugins-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/dolphin-plugins-17.12.0.tar.xz";
+      sha256 = "1cyfwp7ny8l1ak4a64gcphb0a5kvdb8d0mbqm1fbcq1zzcvi4w8b";
+      name = "dolphin-plugins-17.12.0.tar.xz";
     };
   };
   dragon = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/dragon-17.08.3.tar.xz";
-      sha256 = "0fxzwfg0l7lnsswb51h8gmh4wngmng9sgm5nhn6wmwhfbhbzgagq";
-      name = "dragon-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/dragon-17.12.0.tar.xz";
+      sha256 = "1qa6mwr64z4c13jg9paqr8f462pcpk7hqvb46h3aswh4h57d837z";
+      name = "dragon-17.12.0.tar.xz";
     };
   };
   eventviews = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/eventviews-17.08.3.tar.xz";
-      sha256 = "0j1r833kzf9sparvqnfn8r7klf4j0z8jwrgclf87rggmx0dn2v4y";
-      name = "eventviews-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/eventviews-17.12.0.tar.xz";
+      sha256 = "07p4fv5mzqbnafglr3ww7iccxyqm4shj03vw4aq790ld6qcxqbv4";
+      name = "eventviews-17.12.0.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ffmpegthumbs-17.08.3.tar.xz";
-      sha256 = "19bkpc316wlhswgrbszpj65lrzsdp443c1174hqknm0srvp6fbvv";
-      name = "ffmpegthumbs-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ffmpegthumbs-17.12.0.tar.xz";
+      sha256 = "0102nqrvcjzmmbf0k3chivhpl44vgz53k2zskpzkpvpzzgd5s484";
+      name = "ffmpegthumbs-17.12.0.tar.xz";
     };
   };
   filelight = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/filelight-17.08.3.tar.xz";
-      sha256 = "06j6api909shraflfpn0cyvxaa57s2dq178kshkfv5yppxjpfpja";
-      name = "filelight-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/filelight-17.12.0.tar.xz";
+      sha256 = "01pbpvi74wlz60vrz3cgrnyc22zcvlkfc8m2w7h765y4gddkgplj";
+      name = "filelight-17.12.0.tar.xz";
     };
   };
   granatier = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/granatier-17.08.3.tar.xz";
-      sha256 = "1z2gs73k8ymz09x72hvyylwqs6pxbnivz86hbb9pb1mlb7x5fgvs";
-      name = "granatier-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/granatier-17.12.0.tar.xz";
+      sha256 = "1smcpjz4zfzpx92zs32hdgqkfxn0rljq6wgqjdcnbl8phjd04vqi";
+      name = "granatier-17.12.0.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/grantlee-editor-17.08.3.tar.xz";
-      sha256 = "1cb77qmzzk64mkbzvywksvpfqw88mwmg7sqrni4apsasvg9mvygx";
-      name = "grantlee-editor-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/grantlee-editor-17.12.0.tar.xz";
+      sha256 = "0h8987qydi310q0arg3l82n6ah8zs7z02vrnb30ffw827mxsfm99";
+      name = "grantlee-editor-17.12.0.tar.xz";
     };
   };
   grantleetheme = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/grantleetheme-17.08.3.tar.xz";
-      sha256 = "0zag5gmaqi068hw8s71ascj7s8clg1sickrfpzjf3nhcf6y669rp";
-      name = "grantleetheme-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/grantleetheme-17.12.0.tar.xz";
+      sha256 = "0ak01wifp2zk10rmsnwh2df5xlqbha5jgdxjs6n873pz21hx0kng";
+      name = "grantleetheme-17.12.0.tar.xz";
     };
   };
   gwenview = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/gwenview-17.08.3.tar.xz";
-      sha256 = "05c96y5yrdgh7228bw3agn344g02hylnb2fw8crjcdapsiya4v1w";
-      name = "gwenview-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/gwenview-17.12.0.tar.xz";
+      sha256 = "1m9vckn73i94n4gc66613ahx6i3qybafnn461fxnjwl5xykbsh9z";
+      name = "gwenview-17.12.0.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/incidenceeditor-17.08.3.tar.xz";
-      sha256 = "0qfcycivlgzjx8j4b2bd4qjp3x8wbiax477bmz56sfv7q0vp1dgm";
-      name = "incidenceeditor-17.08.3.tar.xz";
-    };
-  };
-  jovie = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/jovie-17.08.3.tar.xz";
-      sha256 = "1a4v97p3yfwr5zn5qkfkw1ln7liz47f3bnhdb6yzzi03s5xfrk1z";
-      name = "jovie-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/incidenceeditor-17.12.0.tar.xz";
+      sha256 = "0vmiwhxa7hiplvy1m24z53293bkq14zgi5jvrc5kmficg4ms1361";
+      name = "incidenceeditor-17.12.0.tar.xz";
     };
   };
   juk = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/juk-17.08.3.tar.xz";
-      sha256 = "0735rdrn80akfb8viq8y77kxa28y1rg5infp26q7cy5cd4r6fvsi";
-      name = "juk-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/juk-17.12.0.tar.xz";
+      sha256 = "18nxrddy4ifyjnbc1ynh4zgym16av53j1vbnz2y6szf8gqj96ci2";
+      name = "juk-17.12.0.tar.xz";
     };
   };
   k3b = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/k3b-17.08.3.tar.xz";
-      sha256 = "0kshb3j4djb9npkia0m0ffyrwja3drsyxw7hpgyxxswik6kwbvgk";
-      name = "k3b-17.08.3.tar.xz";
-    };
-  };
-  kaccessible = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kaccessible-17.08.3.tar.xz";
-      sha256 = "0sfrs57npp4y1yyw16chgrvyp6bnf4jymffblj5h7pb4bv0xlsmk";
-      name = "kaccessible-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/k3b-17.12.0.tar.xz";
+      sha256 = "1rn2jk21gp3gw5l1gcl0jhiyds7wsf3cpk7jl0zwqvg17df5j82c";
+      name = "k3b-17.12.0.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kaccounts-integration-17.08.3.tar.xz";
-      sha256 = "0cir87m7f8sf70vvr8sxfhklgxigvv6npijphbbim7fnzc4z37m0";
-      name = "kaccounts-integration-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kaccounts-integration-17.12.0.tar.xz";
+      sha256 = "1vawy9bq4ngq8zxflaibazdjrx1vzxpkznh07lnz9isq6d21266k";
+      name = "kaccounts-integration-17.12.0.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kaccounts-providers-17.08.3.tar.xz";
-      sha256 = "1y3ykj4q6m14q2lskliv0qy0ml0j9i9svhq06g2j25zd5wwlhbp5";
-      name = "kaccounts-providers-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kaccounts-providers-17.12.0.tar.xz";
+      sha256 = "13fbq89blgics3ix0arkzdd4z6hq77n8jkdr060axs4kgnmbv7i6";
+      name = "kaccounts-providers-17.12.0.tar.xz";
     };
   };
   kaddressbook = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kaddressbook-17.08.3.tar.xz";
-      sha256 = "1dq3lgrvg7s65mc2x2sgkwpz623ygb0by0y571dqjaz219j03955";
-      name = "kaddressbook-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kaddressbook-17.12.0.tar.xz";
+      sha256 = "10grv5a47gwfliz17qx74dwahabcrrz4553ijqlqkbjrw0p793zg";
+      name = "kaddressbook-17.12.0.tar.xz";
     };
   };
   kajongg = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kajongg-17.08.3.tar.xz";
-      sha256 = "00xb764nxzihz9kh7a82cm7slrj78zjl3s5qb90s03y375q4bha6";
-      name = "kajongg-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kajongg-17.12.0.tar.xz";
+      sha256 = "16p6a2bzgy9r8v8zhwbdja3qkh1j75r3gr72lv7fqi2q8pnqn6m2";
+      name = "kajongg-17.12.0.tar.xz";
     };
   };
   kalarm = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kalarm-17.08.3.tar.xz";
-      sha256 = "0rmdxx59iykn6f746dw9p0dyk96wds4kqr6w2y8fscp889i05g2a";
-      name = "kalarm-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kalarm-17.12.0.tar.xz";
+      sha256 = "0s9dbl7xf6kyjxxrip11a1f9vanxlcyrcmjkillp6iah2r9zghv2";
+      name = "kalarm-17.12.0.tar.xz";
     };
   };
   kalarmcal = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kalarmcal-17.08.3.tar.xz";
-      sha256 = "0g4vxkjkc38p2aigmfr2q2qd6x8pr4fj53jkvjq314vqg9sbak9c";
-      name = "kalarmcal-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kalarmcal-17.12.0.tar.xz";
+      sha256 = "1qr6y46xzylwfr6af52gshcvh9485nfbfflcls8bp343kr0mcvyz";
+      name = "kalarmcal-17.12.0.tar.xz";
     };
   };
   kalgebra = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kalgebra-17.08.3.tar.xz";
-      sha256 = "0hcrl205z2m5108g1kgxnmkrrg6x2m2p59cmdkbsd0ly0jnfc9w2";
-      name = "kalgebra-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kalgebra-17.12.0.tar.xz";
+      sha256 = "1h4ji0drl3mvxxwhfikxyg1ljwv8vjpr9npyp8qrj9swy7jjxzpw";
+      name = "kalgebra-17.12.0.tar.xz";
     };
   };
   kalzium = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kalzium-17.08.3.tar.xz";
-      sha256 = "142lcm1d7v8xknmqg00cgdz3iaydr6c9wblpij3wykffd53x7ind";
-      name = "kalzium-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kalzium-17.12.0.tar.xz";
+      sha256 = "0y7873q3zbqm3hgh3gglrdc0bad7pcjpv5fgdmxil3m6vand3kfl";
+      name = "kalzium-17.12.0.tar.xz";
     };
   };
   kamera = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kamera-17.08.3.tar.xz";
-      sha256 = "0zrny1f27z0drsna2lpw9sr4y7z479lys3vzcysgf1fv8b8jdjdh";
-      name = "kamera-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kamera-17.12.0.tar.xz";
+      sha256 = "0n60ycp4ldrn07lci6a78i8g0y5j708s4kgdrh2sn2f91ppwr90c";
+      name = "kamera-17.12.0.tar.xz";
     };
   };
   kanagram = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kanagram-17.08.3.tar.xz";
-      sha256 = "1v5k67dw47i3n8635w1sc63n7f63hd9wvb44yxaw88clk46acn0k";
-      name = "kanagram-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kanagram-17.12.0.tar.xz";
+      sha256 = "15v22d7jdjjlc8lyraiiwx29qv0xf94y30zb7r1p661b7l1zqba3";
+      name = "kanagram-17.12.0.tar.xz";
     };
   };
   kapman = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kapman-17.08.3.tar.xz";
-      sha256 = "0gici0v3ya16nk0b33cm5n95gdfhjqpy8wjg5y8bj12dby1d0n2w";
-      name = "kapman-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kapman-17.12.0.tar.xz";
+      sha256 = "10jwyr6dzryam720n53xmcky6a8dgvh9gpwl6c4lx68swq4s62hb";
+      name = "kapman-17.12.0.tar.xz";
     };
   };
   kapptemplate = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kapptemplate-17.08.3.tar.xz";
-      sha256 = "16j1lx6rp0lqmcd8fyaishc0i2670v0map270z9575101338cyvm";
-      name = "kapptemplate-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kapptemplate-17.12.0.tar.xz";
+      sha256 = "17bkfnvaj23azra44rr9pf926nvwnsbzg5j23b65q83j6wd0k12w";
+      name = "kapptemplate-17.12.0.tar.xz";
     };
   };
   kate = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kate-17.08.3.tar.xz";
-      sha256 = "1yjzhf0a1skxz6iipac3z1p2wswn8bfjfr3k8qb6lhwlhbapc33x";
-      name = "kate-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kate-17.12.0.tar.xz";
+      sha256 = "18nygn4ibxii4va84jlxc93j8v6v1wiilbfhvri140wdlfqqs1bv";
+      name = "kate-17.12.0.tar.xz";
     };
   };
   katomic = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/katomic-17.08.3.tar.xz";
-      sha256 = "0y00la43lc1352fipzglyvaf1cqalf0vkygg8r9vizm8vycp7hp9";
-      name = "katomic-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/katomic-17.12.0.tar.xz";
+      sha256 = "1flkz4cvsrma12wyz84lcpirh1ns7ldn564asg25s7mffm2mlmni";
+      name = "katomic-17.12.0.tar.xz";
     };
   };
   kblackbox = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kblackbox-17.08.3.tar.xz";
-      sha256 = "18lz0nb8zp95higssscgcr2cj1ni71bckk1wazyryxkmmmqk2rdn";
-      name = "kblackbox-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kblackbox-17.12.0.tar.xz";
+      sha256 = "0q9rk2cy75r9pbfl10plm4wbii3x8pp08g0kpyly20f8h4bmb5hd";
+      name = "kblackbox-17.12.0.tar.xz";
     };
   };
   kblocks = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kblocks-17.08.3.tar.xz";
-      sha256 = "1nf3ws0dzzwqc87v6jqi1x5zm7w56cgfingr5plpp3cj8wv8jnvw";
-      name = "kblocks-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kblocks-17.12.0.tar.xz";
+      sha256 = "08rq5crw9d3m231g8cpnrcd8628p4ci6abc32hkpbcd01qyjlvis";
+      name = "kblocks-17.12.0.tar.xz";
     };
   };
   kblog = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kblog-17.08.3.tar.xz";
-      sha256 = "0cnbn0wmva8xm2i05w5pdikw5mbx3z6mim3k98v2r954qml7xqdk";
-      name = "kblog-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kblog-17.12.0.tar.xz";
+      sha256 = "16hqdsni76ajm8a00xplh4k3cjckykbnv3bbf90hamx5cm8ycdf3";
+      name = "kblog-17.12.0.tar.xz";
     };
   };
   kbounce = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kbounce-17.08.3.tar.xz";
-      sha256 = "12yj5jmpvhj5cxr4i818lp9cbcrdrvq9r7s202nzx5znxs11bbf6";
-      name = "kbounce-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kbounce-17.12.0.tar.xz";
+      sha256 = "1kgxl7nlr0j4y921bw1alrk40n3051bgcm08877iadna783j3xnd";
+      name = "kbounce-17.12.0.tar.xz";
     };
   };
   kbreakout = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kbreakout-17.08.3.tar.xz";
-      sha256 = "14d4cx91vv8bvvpjwbrwcvjczzs8j58yzazsfgqwhrj47cwhya43";
-      name = "kbreakout-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kbreakout-17.12.0.tar.xz";
+      sha256 = "0pvz250z6h1x8mhdcgb662yhc6j6sxgr48r24j017q5k8r1pc2w5";
+      name = "kbreakout-17.12.0.tar.xz";
     };
   };
   kbruch = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kbruch-17.08.3.tar.xz";
-      sha256 = "0jxlybkmzs24482fmy7hhk2apyq26fpdblpnpdbqnydz95707475";
-      name = "kbruch-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kbruch-17.12.0.tar.xz";
+      sha256 = "13brwkadwp92rwybxjcz3sb8iiy0rhykk2wlpn7jg8vfxi203v73";
+      name = "kbruch-17.12.0.tar.xz";
     };
   };
   kcachegrind = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcachegrind-17.08.3.tar.xz";
-      sha256 = "0xmnpbli7ndlv0532hpnqgvbkpw8y176jydhs6hy73ywwm416mvs";
-      name = "kcachegrind-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcachegrind-17.12.0.tar.xz";
+      sha256 = "04ddsj0gsb7s967gn2g7018q2zl3lflybgkzq7rjkpbxyn3d503z";
+      name = "kcachegrind-17.12.0.tar.xz";
     };
   };
   kcalc = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcalc-17.08.3.tar.xz";
-      sha256 = "0ck1hjv1v9fj7ckl4blpmfxzjx61ihc6av71m710nk7iv6gncsfm";
-      name = "kcalc-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcalc-17.12.0.tar.xz";
+      sha256 = "04k369crs8nsz16dk4cwyx3l7nycypjc4xs9jzkjx9rl9k9vnrqr";
+      name = "kcalc-17.12.0.tar.xz";
     };
   };
   kcalcore = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcalcore-17.08.3.tar.xz";
-      sha256 = "0iy6dwzrcwzhjcz8yajp4mvbxr6vkxp4bnbnh9k2zvxgmg4y63h5";
-      name = "kcalcore-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcalcore-17.12.0.tar.xz";
+      sha256 = "1n5isq169dm3ngsnmwdhlcs2k4rp5zncv72vx0rb9p84skqn7xh4";
+      name = "kcalcore-17.12.0.tar.xz";
     };
   };
   kcalutils = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcalutils-17.08.3.tar.xz";
-      sha256 = "1vs6qnv31s01i7wb7kz86v17z0wrymcclmwx2hj7vl4jqr532zdq";
-      name = "kcalutils-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcalutils-17.12.0.tar.xz";
+      sha256 = "19jwvakjiqwg3iakc8wgdw5fpyr2a2kpbxxsj9hf1ddi6wgq5hkq";
+      name = "kcalutils-17.12.0.tar.xz";
     };
   };
   kcharselect = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcharselect-17.08.3.tar.xz";
-      sha256 = "1ib3rqd43yprnp07vvmg029a44dimisycv030j3qd87r3yw06phs";
-      name = "kcharselect-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcharselect-17.12.0.tar.xz";
+      sha256 = "190dhqc121bs4s13y4zdxrlwid7p1sjqj2ggb2xma6fq67bbsc2g";
+      name = "kcharselect-17.12.0.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcolorchooser-17.08.3.tar.xz";
-      sha256 = "17aa2k8z7i7ds2s3ampkci4n0003rsbx4fj3l773ylb11fyl3b2f";
-      name = "kcolorchooser-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcolorchooser-17.12.0.tar.xz";
+      sha256 = "17arn0fdqkb9ixhdxmh6sicp2cs6k8f5sg4jc4z0fi076ysxwnlb";
+      name = "kcolorchooser-17.12.0.tar.xz";
     };
   };
   kcontacts = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcontacts-17.08.3.tar.xz";
-      sha256 = "0dsx0bgf6rcqrl31xcklh368lr93pn2ylipw81svpnqya1ry31dk";
-      name = "kcontacts-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcontacts-17.12.0.tar.xz";
+      sha256 = "0358zb2imdnlilhz58niysvpfd6l33fjyiplzjdibswq1ad8bbbl";
+      name = "kcontacts-17.12.0.tar.xz";
     };
   };
   kcron = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kcron-17.08.3.tar.xz";
-      sha256 = "0xmd25dfhpkaa6zzmc7xdfn4fv0awfqjv2r166hmqd32gnx70bry";
-      name = "kcron-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kcron-17.12.0.tar.xz";
+      sha256 = "092s5c4x59dflkgymk17pj7spzxl2vmiq76dr4d3ilh9w0yx77zl";
+      name = "kcron-17.12.0.tar.xz";
     };
   };
   kdav = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdav-17.08.3.tar.xz";
-      sha256 = "1v7xclq8qz4pmvp1asavammlfwi2pg1y0fabapqpnglx194rbwic";
-      name = "kdav-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdav-17.12.0.tar.xz";
+      sha256 = "0cqshlidk4fbznpv5yk9ghmx7wxlmfmsd8w3pkqnbznzh2pd6zns";
+      name = "kdav-17.12.0.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdebugsettings-17.08.3.tar.xz";
-      sha256 = "1gfcnwpmx6dd12d9kycf0khi5s85932b1wvyw1mr5dhlqyyqf1s4";
-      name = "kdebugsettings-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdebugsettings-17.12.0.tar.xz";
+      sha256 = "076g2hymykm6dxln3llwfhayzrdswjy9cjdhwi70kxmw3xd1x3fl";
+      name = "kdebugsettings-17.12.0.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-dev-scripts-17.08.3.tar.xz";
-      sha256 = "1dydd198jfcjm58m5qk071kx18gbgnbwf9mcx20ibanq17cdh3px";
-      name = "kde-dev-scripts-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kde-dev-scripts-17.12.0.tar.xz";
+      sha256 = "0yl0xffgr94ymk5cw32z1y9ymn1rr9nyh9k3gip9aspi3rmrhw4r";
+      name = "kde-dev-scripts-17.12.0.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-dev-utils-17.08.3.tar.xz";
-      sha256 = "184sx4i5k8rnx5572460v2jnd0abdr2i5gp74khbjlgagkdvcj07";
-      name = "kde-dev-utils-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kde-dev-utils-17.12.0.tar.xz";
+      sha256 = "0qf1mpp4cq1gdhd29d5v2lvcdsi8k9xivqly1jha96b0wgziqqwq";
+      name = "kde-dev-utils-17.12.0.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdeedu-data-17.08.3.tar.xz";
-      sha256 = "12vy656ng14gq93cw30bwdg15jvwr6qvlsjk0vfmljvcbc9171ww";
-      name = "kdeedu-data-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdeedu-data-17.12.0.tar.xz";
+      sha256 = "0fpxhz1pj1lz2b2l45ivmlr36hayj4h1g6b0960wavmhdfacr0pi";
+      name = "kdeedu-data-17.12.0.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdegraphics-mobipocket-17.08.3.tar.xz";
-      sha256 = "1rfi44lh25knc0jf02fazh6s4wy1h8m76i9njcjxbjrz7x518cfj";
-      name = "kdegraphics-mobipocket-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdegraphics-mobipocket-17.12.0.tar.xz";
+      sha256 = "1015nd0cn1mbak68h0gl2hsax6angwxvssa8j8wsv96rnjfpds9f";
+      name = "kdegraphics-mobipocket-17.12.0.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdegraphics-thumbnailers-17.08.3.tar.xz";
-      sha256 = "0irsa4x6pi5jq36yz1kgkdv8946w05mr19afydpz1jpa2knhkc6i";
-      name = "kdegraphics-thumbnailers-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ar = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ar-17.08.3.tar.xz";
-      sha256 = "0j06r39gam92bxm25vc8x7bxm6143pww42d9ala13akh3gh56wmy";
-      name = "kde-l10n-ar-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ast = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ast-17.08.3.tar.xz";
-      sha256 = "1kmv0ajbd9dws1al4qx9k2hnsqf2dwkj2ww12xn3flrqg71kgnpb";
-      name = "kde-l10n-ast-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-bg = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-bg-17.08.3.tar.xz";
-      sha256 = "0dv2hdki9mbc6kq6b1gzpqijgq31ffz4la9aprzj57mk4l14vkp1";
-      name = "kde-l10n-bg-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-bs = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-bs-17.08.3.tar.xz";
-      sha256 = "0makcag2kjns6528ldrjr52r412yi1y947lqq5db8ya6i8bxlsl2";
-      name = "kde-l10n-bs-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ca = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ca-17.08.3.tar.xz";
-      sha256 = "13n0y9rmcnaka5hnmjp6x99pdvx19bb5f7m0wmnkkq0v8xs0cr53";
-      name = "kde-l10n-ca-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ca_valencia = {
-    version = "ca_valencia-17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ca@valencia-17.08.3.tar.xz";
-      sha256 = "0h4iznjvzy4lvb91vpb4f7jlrvi3a9z56i7j3xm0ihf1qmgxxzmj";
-      name = "kde-l10n-ca_valencia-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-cs = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-cs-17.08.3.tar.xz";
-      sha256 = "0dadsgmg7pvagpq0nj4hs889zvk2lw085wlv2mw6jfminjav4c2d";
-      name = "kde-l10n-cs-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-da = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-da-17.08.3.tar.xz";
-      sha256 = "04w1clqk3p0zkv01406iwkwp572vwfpn94x8g7hxraaz2rzs2qnf";
-      name = "kde-l10n-da-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-de = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-de-17.08.3.tar.xz";
-      sha256 = "1cxpdwvpymf1yqgs54v6f8hgxwyblv0i0zpm5w5wrimmg8lnbrc8";
-      name = "kde-l10n-de-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-el = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-el-17.08.3.tar.xz";
-      sha256 = "1csskz68dsrlvkr5iri8w0wx2g5h7db18dpnlcmbl076l9ds9nmv";
-      name = "kde-l10n-el-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-en_GB = {
-    version = "en_GB-17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-en_GB-17.08.3.tar.xz";
-      sha256 = "1vf6h68biiqr9vzqlig34z47clkdk6ncr3mhan7rajsk1dlp6qwy";
-      name = "kde-l10n-en_GB-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-eo = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-eo-17.08.3.tar.xz";
-      sha256 = "0a7wk6xfhq7zj02zjadnp7ml97r5vvgjvlm5yajz6l4q5l0vsdnn";
-      name = "kde-l10n-eo-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-es = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-es-17.08.3.tar.xz";
-      sha256 = "1b7jzccicb58s3v796x0k2fwyfq8qmqyb5b26y5x9xknk7mv3fkz";
-      name = "kde-l10n-es-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-et = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-et-17.08.3.tar.xz";
-      sha256 = "1d10yq8d5fjhgc0zvz3izl1c15i9g8vw5kgs2mvciwhaj6sqgk78";
-      name = "kde-l10n-et-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-eu = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-eu-17.08.3.tar.xz";
-      sha256 = "1r6nyjibagqfk4s1c2sylxlsq3jv7vhc01bbwpdl314rhcv67lkq";
-      name = "kde-l10n-eu-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-fa = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-fa-17.08.3.tar.xz";
-      sha256 = "0slrrsp8wgh33zv779mqdf3km4h88mzqfzdds08g8hr3mimp8ibj";
-      name = "kde-l10n-fa-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-fi = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-fi-17.08.3.tar.xz";
-      sha256 = "10axj320my3bgfqn1rpwpn4nii3bh39afsvqkbz6xh01sci4z47w";
-      name = "kde-l10n-fi-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-fr = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-fr-17.08.3.tar.xz";
-      sha256 = "0gqmq0hwxmj2awjyhhy81nwrks4mlqdnbfinxsrsj1kmklsx8pdg";
-      name = "kde-l10n-fr-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ga = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ga-17.08.3.tar.xz";
-      sha256 = "0p7jy5sh2x1fc6mfacs1f5brq86hw6xk7bccc30k5c8b0kfbvdf4";
-      name = "kde-l10n-ga-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-gl = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-gl-17.08.3.tar.xz";
-      sha256 = "185yw84i04llag4kpi3lmmy9niis2z3rd5ch2x7y4jyq3kdpwhi4";
-      name = "kde-l10n-gl-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-he = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-he-17.08.3.tar.xz";
-      sha256 = "0dx0mvl4vapkyir8a0a1dgv2h1hjsr5n2ykjihk21ykf7axvqqd4";
-      name = "kde-l10n-he-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-hi = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-hi-17.08.3.tar.xz";
-      sha256 = "0f6p7bwvvqj7jdaqsn4nxjsb5cdna9q4cp59wfy05ppi685qqp4v";
-      name = "kde-l10n-hi-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-hr = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-hr-17.08.3.tar.xz";
-      sha256 = "0yd4sqfa59ca57ig55x46fp59pjxby6ha5bhkzhcd1d2baa4a672";
-      name = "kde-l10n-hr-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-hu = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-hu-17.08.3.tar.xz";
-      sha256 = "1s3vgjslnffxivrx69dnz4c2iyjf2awv51k8bbbfjw271422wvfg";
-      name = "kde-l10n-hu-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ia = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ia-17.08.3.tar.xz";
-      sha256 = "1jpvla8h5ji9lcdhk7rinixkyr6wax30wp9wvqqqd8p9dp18i0cp";
-      name = "kde-l10n-ia-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-id = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-id-17.08.3.tar.xz";
-      sha256 = "191x45jv4bzkglyng7fp3fblcbirp9k94h9r54sk32idwqkiwngx";
-      name = "kde-l10n-id-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-is = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-is-17.08.3.tar.xz";
-      sha256 = "1h3pw9rnssf6wh1n5r01gqnz7riqz6hismndd67xw4pnq7vqpjkm";
-      name = "kde-l10n-is-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-it = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-it-17.08.3.tar.xz";
-      sha256 = "0n4ivcyjcb47h3455wnzhnlkf26h29r2f9j1dgw9rw32aczb8l68";
-      name = "kde-l10n-it-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ja = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ja-17.08.3.tar.xz";
-      sha256 = "0qxf7c8l61xwkhn81phyw4849frzrc032fnbphlgq1nc9kqygara";
-      name = "kde-l10n-ja-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-kk = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-kk-17.08.3.tar.xz";
-      sha256 = "0wlzv9kgpa2ah2j8dd4vn5gr9jkbmzl6ph3lm5mr7rf0pl14qws2";
-      name = "kde-l10n-kk-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-km = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-km-17.08.3.tar.xz";
-      sha256 = "07arvlwxq59xjlgmf348rdrm1gfbzx9yds6qj667mrbk7h1n5ibr";
-      name = "kde-l10n-km-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ko = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ko-17.08.3.tar.xz";
-      sha256 = "0cw6v0iqq79hc4llw37s630gf36npc7ngsihqlia4y3pn4mzabwf";
-      name = "kde-l10n-ko-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-lt = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-lt-17.08.3.tar.xz";
-      sha256 = "0mv31nqdxp9wcnwch0sqrgz5pp1y3gmv25p8jvbrfrivpbkmhwv3";
-      name = "kde-l10n-lt-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-lv = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-lv-17.08.3.tar.xz";
-      sha256 = "0lyh2lj1h5ihhy22hh0is3s3qd8x88wgbwrqkq9802vksy7f587l";
-      name = "kde-l10n-lv-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-mr = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-mr-17.08.3.tar.xz";
-      sha256 = "1zpciw63xk0s6jpkw4fpw0d17fcc4h1fdl6v1d3w3c1rs7dmmw9y";
-      name = "kde-l10n-mr-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-nb = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nb-17.08.3.tar.xz";
-      sha256 = "024ii25iz8lf2g6k1nrr1lmian3wzq4ljx3y8ss1vz244m047xss";
-      name = "kde-l10n-nb-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-nds = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nds-17.08.3.tar.xz";
-      sha256 = "0bp9ap276z86mxldasq6cdskrwkh48z9yfrblgffhh94941i0gcn";
-      name = "kde-l10n-nds-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-nl = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nl-17.08.3.tar.xz";
-      sha256 = "00mzrk682r30i8x3navpad3b9jm15h5mp81v92q5cmcmblvvaw0l";
-      name = "kde-l10n-nl-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-nn = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nn-17.08.3.tar.xz";
-      sha256 = "0d45g2n7hvk7p2n84674fqdnsz26hk0scczr6w3kzb2zk95x5734";
-      name = "kde-l10n-nn-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-pa = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pa-17.08.3.tar.xz";
-      sha256 = "0sg35fmw0rs3nzyrhkfvh8b5nm86w5qkjgic4ymrib0grjxbdjcj";
-      name = "kde-l10n-pa-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-pl = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pl-17.08.3.tar.xz";
-      sha256 = "0sk19zh9ykldm66d51k8pkmyql5cfxvgpzp8q3c3n9g60cdx510x";
-      name = "kde-l10n-pl-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-pt = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pt-17.08.3.tar.xz";
-      sha256 = "135g0wq2cfkgvwv1y1w9wnnz2bsdf5sdijqnvazkb6j3is4fz2pw";
-      name = "kde-l10n-pt-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-pt_BR = {
-    version = "pt_BR-17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pt_BR-17.08.3.tar.xz";
-      sha256 = "0ww3rhijqs1h9ihszkqvxdi0d4185zpm336837741nwqg601dik0";
-      name = "kde-l10n-pt_BR-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ro = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ro-17.08.3.tar.xz";
-      sha256 = "1d45j7xx1mzzgjwqw5svhkcb5v0hqbbzcwg1x1j7xqcggdlx4075";
-      name = "kde-l10n-ro-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ru = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ru-17.08.3.tar.xz";
-      sha256 = "10py3cz4mpgcaskrsbbr26arg01c3im26zqmjcdwjnkgp8s780pj";
-      name = "kde-l10n-ru-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-sk = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sk-17.08.3.tar.xz";
-      sha256 = "01607982ms2smr05nslp79x6fjqhvlpjdkkv8fs4vwxvii9wd77w";
-      name = "kde-l10n-sk-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-sl = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sl-17.08.3.tar.xz";
-      sha256 = "10ljgz3jrgbgb06ijq1sp46qc3d7dbyz8dql56zcgz1pbv6pyxqz";
-      name = "kde-l10n-sl-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-sr = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sr-17.08.3.tar.xz";
-      sha256 = "1m12x7w0m4n97crmy9ad6szx92z3cqsvm6fbh99naaaf033962jn";
-      name = "kde-l10n-sr-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-sv = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sv-17.08.3.tar.xz";
-      sha256 = "1qqry4xakc4qp140jr5306xfp58d33rxp44mrvmdngzh30bqs6g2";
-      name = "kde-l10n-sv-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-tr = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-tr-17.08.3.tar.xz";
-      sha256 = "1as31vjsig32s31qxnx6ykfgpyya3s362ml576ndiyrj84znzby0";
-      name = "kde-l10n-tr-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-ug = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ug-17.08.3.tar.xz";
-      sha256 = "1jx2g5xczybfz9915py30g9rqds0191bsaywnj241nzqizy20csz";
-      name = "kde-l10n-ug-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-uk = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-uk-17.08.3.tar.xz";
-      sha256 = "14c30x7j8inswccjfb3yslwxjp0ispp1wzq6j4nl5zzj24lkicf8";
-      name = "kde-l10n-uk-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-wa = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-wa-17.08.3.tar.xz";
-      sha256 = "0mz0g6hf4z59vb4i0zkvmyx85mxz7fpwi6yyng03iqzlbpdq0qj7";
-      name = "kde-l10n-wa-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-zh_CN = {
-    version = "zh_CN-17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-zh_CN-17.08.3.tar.xz";
-      sha256 = "1l60z9wicf5ka9ik5b85qh0z3n7g9msjv3ckwzm2kj41q9r30559";
-      name = "kde-l10n-zh_CN-17.08.3.tar.xz";
-    };
-  };
-  kde-l10n-zh_TW = {
-    version = "zh_TW-17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-zh_TW-17.08.3.tar.xz";
-      sha256 = "1br778qbxnbsrdpvd34g2m3xc1v725ib4689kw5g36pm1jlf55h0";
-      name = "kde-l10n-zh_TW-17.08.3.tar.xz";
-    };
-  };
-  kdelibs = {
-    version = "4.14.38";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdelibs-4.14.38.tar.xz";
-      sha256 = "1zn3yb09sd22bm54is0rn98amj0398zybl550dp406419sil7z9p";
-      name = "kdelibs-4.14.38.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdegraphics-thumbnailers-17.12.0.tar.xz";
+      sha256 = "1p0jj4j28rab2m68zaiqfkz5h65ar99v5qd7v3jj7yqkgimiqrkh";
+      name = "kdegraphics-thumbnailers-17.12.0.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdenetwork-filesharing-17.08.3.tar.xz";
-      sha256 = "0vy2cyd9ifxrqw9zk4hyidiprd7730q7hm1gc44l6b4siimxyb4x";
-      name = "kdenetwork-filesharing-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdenetwork-filesharing-17.12.0.tar.xz";
+      sha256 = "0hhgxmsnjxv99qjbgyw0fli9mxffbk0i4lnmzla186i3wbbq0fng";
+      name = "kdenetwork-filesharing-17.12.0.tar.xz";
     };
   };
   kdenlive = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdenlive-17.08.3.tar.xz";
-      sha256 = "1nh6cmxkr47zlpvcrjm8dfylsdmncb5qhyvb86rypr1qqmbifg5x";
-      name = "kdenlive-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdenlive-17.12.0.tar.xz";
+      sha256 = "1jn8bbsdishccdp7lqqyr9y7wcw7rq4gsisp3cjkdbzg44ahjmnp";
+      name = "kdenlive-17.12.0.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdepim-addons-17.08.3.tar.xz";
-      sha256 = "1r0qgrliw2g82vgj63l00x0visjclxh2fafngl8ga4dk411nfg4x";
-      name = "kdepim-addons-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdepim-addons-17.12.0.tar.xz";
+      sha256 = "0z13271dwavf4fiixbxc17l4iajk5dyfnfmjgdq95cpfajk5zchs";
+      name = "kdepim-addons-17.12.0.tar.xz";
     };
   };
   kdepim-apps-libs = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdepim-apps-libs-17.08.3.tar.xz";
-      sha256 = "0706ndzw315szab2qg30x7a6f50iv439rrpdpy321q7ay5fm0f2p";
-      name = "kdepim-apps-libs-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdepim-apps-libs-17.12.0.tar.xz";
+      sha256 = "19ml929qzxzdm3rgnvqni63xq4h692wwr3gnh8x3m32gdc1shslx";
+      name = "kdepim-apps-libs-17.12.0.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdepim-runtime-17.08.3.tar.xz";
-      sha256 = "0qc6kkc5rsg9l5plciass6p1ym7arlp6yk7x5ycy53k7fbsh4ak7";
-      name = "kdepim-runtime-17.08.3.tar.xz";
-    };
-  };
-  kde-runtime = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kde-runtime-17.08.3.tar.xz";
-      sha256 = "15nfkfz2wwlr1rp93sl1kmxl35wpnlf86225ihl43nhwn6pihb38";
-      name = "kde-runtime-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdepim-runtime-17.12.0.tar.xz";
+      sha256 = "1xxka2hi0ih8g4lxdga47zix3hf3krdh9rf5bvmpj7z1j317zvnp";
+      name = "kdepim-runtime-17.12.0.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdesdk-kioslaves-17.08.3.tar.xz";
-      sha256 = "11akksc09mzxnjiqcsxwgwcxzcjpw50cr277lp7p6rx1hdbwlk7a";
-      name = "kdesdk-kioslaves-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdesdk-kioslaves-17.12.0.tar.xz";
+      sha256 = "020a7d4k5901rpwxibm4ncm8vdncyranp8bmajzq4d3x1q2i63x8";
+      name = "kdesdk-kioslaves-17.12.0.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdesdk-thumbnailers-17.08.3.tar.xz";
-      sha256 = "1hhsskrhkq3z6phjkvc43gzsmx0apcpr4sjr9zqqfy847zqsvfm2";
-      name = "kdesdk-thumbnailers-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdesdk-thumbnailers-17.12.0.tar.xz";
+      sha256 = "11fmy2g1nhzgv158vhc1x57is4qjhkv4gkkafnmvww3cj2alsipx";
+      name = "kdesdk-thumbnailers-17.12.0.tar.xz";
     };
   };
   kdf = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdf-17.08.3.tar.xz";
-      sha256 = "1s291c4g51y92wplrqkl528py83xfviyvv1qjyp3c7nyf6g2jvwq";
-      name = "kdf-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdf-17.12.0.tar.xz";
+      sha256 = "1g55wzjwyi3x1bfr4vpv4rbiah3fb5cdqx4h4cb4pxi7438hifbg";
+      name = "kdf-17.12.0.tar.xz";
     };
   };
   kdialog = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdialog-17.08.3.tar.xz";
-      sha256 = "1n6n06sqgq1s2781pnsbfyczc68l5xx6l0idymj3pmniz3q4svp8";
-      name = "kdialog-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdialog-17.12.0.tar.xz";
+      sha256 = "1n1466qsgcj0x9z1745pvqcyljz3215kz71jd9ckghz8v3xllyrw";
+      name = "kdialog-17.12.0.tar.xz";
     };
   };
   kdiamond = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kdiamond-17.08.3.tar.xz";
-      sha256 = "1czhmxs3k7mx82r1k88h8riwn9jxlz6w60mi4jx8b29qcm532f53";
-      name = "kdiamond-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kdiamond-17.12.0.tar.xz";
+      sha256 = "1x08y561l3qwnwwx4wp7j4y26cv0g102csm9zgy8pwp32r74c7my";
+      name = "kdiamond-17.12.0.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/keditbookmarks-17.08.3.tar.xz";
-      sha256 = "115ys7703m611dw6ap2kqv4rgzxp15dsscg1y2gx09afc8fg2i62";
-      name = "keditbookmarks-17.08.3.tar.xz";
-    };
-  };
-  kfilereplace = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kfilereplace-17.08.3.tar.xz";
-      sha256 = "1ksv9igzq65wgsam6ynbbzzyriacbk7y48dzh190p8k2bdf6gij6";
-      name = "kfilereplace-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/keditbookmarks-17.12.0.tar.xz";
+      sha256 = "0kpm9a3b7ylf0admyfll7ysjmn76gihgh1d0faxvcdg099f19n2z";
+      name = "keditbookmarks-17.12.0.tar.xz";
     };
   };
   kfind = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kfind-17.08.3.tar.xz";
-      sha256 = "16f27ykh52vphq6wjyi1vy6vrzshj0cawmc8fy7y1j5yzzdkx1hk";
-      name = "kfind-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kfind-17.12.0.tar.xz";
+      sha256 = "066780dnn031ppavin14jikxs8v1qv5b5hvxxdbfhay01gmj6fzy";
+      name = "kfind-17.12.0.tar.xz";
     };
   };
   kfloppy = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kfloppy-17.08.3.tar.xz";
-      sha256 = "1d5xn0rxc92k60hc1860mji8dzq932gg4by42gylwldcvgdija14";
-      name = "kfloppy-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kfloppy-17.12.0.tar.xz";
+      sha256 = "0q61b8yw69gf9ssxkvisnk5i2f9plsxybdnzx6pfv6fxi427pv69";
+      name = "kfloppy-17.12.0.tar.xz";
     };
   };
   kfourinline = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kfourinline-17.08.3.tar.xz";
-      sha256 = "1bxzlx55i6vbk8cmpx38g1xdx0swqwd73lw5z584affw464ps1n9";
-      name = "kfourinline-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kfourinline-17.12.0.tar.xz";
+      sha256 = "0gs5lpbv4vwknkj90i874ylmanc5lw5dx0hibg9khadqv7qgj1cr";
+      name = "kfourinline-17.12.0.tar.xz";
     };
   };
   kgeography = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kgeography-17.08.3.tar.xz";
-      sha256 = "19k39rjm9lwbv3p6iifam80li5bhw4xf2g4i4hj0h7gyrj9gb1mp";
-      name = "kgeography-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kgeography-17.12.0.tar.xz";
+      sha256 = "14i0bpncqgldg7sviyqjhv2nw81g5niidvm15d3n4v5p2msabvv4";
+      name = "kgeography-17.12.0.tar.xz";
     };
   };
   kget = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kget-17.08.3.tar.xz";
-      sha256 = "01z3ij4iv3kgwy0fcnrf4qpfgapflx1pgv2hiaykgsj6ij24fx6a";
-      name = "kget-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kget-17.12.0.tar.xz";
+      sha256 = "17al8j2dw0hdsrpgjbz4j8qgxqsj8asy9s4pqb5ks34an2vb7bp3";
+      name = "kget-17.12.0.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kgoldrunner-17.08.3.tar.xz";
-      sha256 = "1k09pw7lm17702p0lliyl767zwk4n3gkkzj441cq3fqjnwm93lx4";
-      name = "kgoldrunner-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kgoldrunner-17.12.0.tar.xz";
+      sha256 = "0cm6rw2ar2j7xpnzrih39rrjky2cv6s6samqv2bfal7l7ra6ad3h";
+      name = "kgoldrunner-17.12.0.tar.xz";
     };
   };
   kgpg = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kgpg-17.08.3.tar.xz";
-      sha256 = "1g06n6i9qqvalmpg2zan7qg7j7dp4rn152pashs3jxij29n1bw7h";
-      name = "kgpg-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kgpg-17.12.0.tar.xz";
+      sha256 = "1mabbarra8kca0r72pacbrgp3pcbb94ycm7z2sb65gd8d0qily7k";
+      name = "kgpg-17.12.0.tar.xz";
     };
   };
   khangman = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/khangman-17.08.3.tar.xz";
-      sha256 = "1fny78d3vaaz67css4i14pnvkm5p586ib8mwrs2rglc931c89dqq";
-      name = "khangman-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/khangman-17.12.0.tar.xz";
+      sha256 = "09n62lkxrryvq36hmcygi4mdiy0r1ydql9khv3yz1p2zfz81qmwg";
+      name = "khangman-17.12.0.tar.xz";
     };
   };
   khelpcenter = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/khelpcenter-17.08.3.tar.xz";
-      sha256 = "089aahdr1yibff4y0l78m0wzz7m0mc090g4fp4aj4gp56wz6i5jn";
-      name = "khelpcenter-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/khelpcenter-17.12.0.tar.xz";
+      sha256 = "0mcw60w3d93zgncvakzdds3mazw7ck469i20x4wwv6cd98cg1f7k";
+      name = "khelpcenter-17.12.0.tar.xz";
     };
   };
   kholidays = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kholidays-17.08.3.tar.xz";
-      sha256 = "17razwvskf6i5hidlfp98bmfrijp8hn5gxrqcjxc49wpkhlj70jm";
-      name = "kholidays-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kholidays-17.12.0.tar.xz";
+      sha256 = "1m6vh2f0mm71jhbil0ck31axvhbxqpibzpf7x82fcrwmgvwjlzyg";
+      name = "kholidays-17.12.0.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kidentitymanagement-17.08.3.tar.xz";
-      sha256 = "0k926vwdhrk4ilpn0zhkcn26j1h7nqlzzi9mimybz1sp4fzxa83v";
-      name = "kidentitymanagement-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kidentitymanagement-17.12.0.tar.xz";
+      sha256 = "1jdlnjzabpfsbxp0yv1xanhp4hbigj7z80qsi0h27b3k0h3i4i8p";
+      name = "kidentitymanagement-17.12.0.tar.xz";
     };
   };
   kig = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kig-17.08.3.tar.xz";
-      sha256 = "0wf03fm7fpph52ilxckz02ikn6mq486ps8p8byq2vvfwh6z0w6wg";
-      name = "kig-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kig-17.12.0.tar.xz";
+      sha256 = "06f5dcwqf012a4rszyf4mxjaaj4g35kn30pklsvb7kvdd2ybnmcf";
+      name = "kig-17.12.0.tar.xz";
     };
   };
   kigo = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kigo-17.08.3.tar.xz";
-      sha256 = "1k850vmsifvab14aaqkivgrw8794yhvn7d10c5ib2zf6447cl8m5";
-      name = "kigo-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kigo-17.12.0.tar.xz";
+      sha256 = "0zrl0js6zj41ag9xp65kzmmli6phqps6w7a0sbg8h7qd0m1ml1v7";
+      name = "kigo-17.12.0.tar.xz";
     };
   };
   killbots = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/killbots-17.08.3.tar.xz";
-      sha256 = "0ds391xx2d792069kl998f84qym26964ph5bja6bwkhgvws84r9g";
-      name = "killbots-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/killbots-17.12.0.tar.xz";
+      sha256 = "1594mdzdj9754gb26smains54lf1xs7mdxkx716cqjkm9fs7vv3s";
+      name = "killbots-17.12.0.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kimagemapeditor-17.08.3.tar.xz";
-      sha256 = "0clzk2d63hy1vvkdpxa1j5pp7y28x467wd9zfvv6k2vw703ghqlx";
-      name = "kimagemapeditor-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kimagemapeditor-17.12.0.tar.xz";
+      sha256 = "0dd0yg29r6cada1arm2b7ihjxc015hd56dzygc66cxy0ni8cxmyn";
+      name = "kimagemapeditor-17.12.0.tar.xz";
     };
   };
   kimap = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kimap-17.08.3.tar.xz";
-      sha256 = "0c5inldmlwc5x2q1vhvj0wv61h6986m068a2k4xrrbirpb4pcwls";
-      name = "kimap-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kimap-17.12.0.tar.xz";
+      sha256 = "08hh5phcj33sni2bz8jqcip7ilvv9q0i0m4wxnlawli2wxkpzab5";
+      name = "kimap-17.12.0.tar.xz";
     };
   };
   kio-extras = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kio-extras-17.08.3.tar.xz";
-      sha256 = "0gq187435yd0251znqicpcn0r89aar7a64bjpf6x0zhdlli8n9jc";
-      name = "kio-extras-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kio-extras-17.12.0.tar.xz";
+      sha256 = "07jj8fhvyl84y8b9q4vc2lha4fin44qjr77iynif4l79g98ns5ls";
+      name = "kio-extras-17.12.0.tar.xz";
     };
   };
   kiriki = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kiriki-17.08.3.tar.xz";
-      sha256 = "1cbijn0358gpr21yfab84gybf5vqxwilwbhfl6nj8qmppp2bpjqd";
-      name = "kiriki-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kiriki-17.12.0.tar.xz";
+      sha256 = "0q7av2ff41vlnpb5p0zi1arzwc6568ddq98lypkkm376rjg47759";
+      name = "kiriki-17.12.0.tar.xz";
     };
   };
   kiten = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kiten-17.08.3.tar.xz";
-      sha256 = "0v00q9hs94p5r6x7s7i12814pfydd5y1bzp6sm5x0vx1ixdnkx89";
-      name = "kiten-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kiten-17.12.0.tar.xz";
+      sha256 = "004x368gnw4x79q0g2c3xk4xj1qfqs9l9la46051kapbr96qkjgl";
+      name = "kiten-17.12.0.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kjumpingcube-17.08.3.tar.xz";
-      sha256 = "13ifm6drw4m1dzssfalazmnsr5f8z9gla3aypb9ny1xm9ahlgfwh";
-      name = "kjumpingcube-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kjumpingcube-17.12.0.tar.xz";
+      sha256 = "12w7grdiddgk6k6qliw2n7b6smfw16ba4scmdy047ckfdajxm73f";
+      name = "kjumpingcube-17.12.0.tar.xz";
     };
   };
   kldap = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kldap-17.08.3.tar.xz";
-      sha256 = "0bnx5fc48ppsykpqwjgsqjd7s4azgzk82k9xgaw566nxqqvgpzsv";
-      name = "kldap-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kldap-17.12.0.tar.xz";
+      sha256 = "18bx8fsamz6p791nmmgpd25rhy5zwb15hwkf0qsfyvxkygpw5jvv";
+      name = "kldap-17.12.0.tar.xz";
     };
   };
   kleopatra = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kleopatra-17.08.3.tar.xz";
-      sha256 = "0vglphfxq37pxdrrchgzkdlzlzr18qlfwy9g64njyddnsv48pfx8";
-      name = "kleopatra-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kleopatra-17.12.0.tar.xz";
+      sha256 = "1dkgby8v7dxy4h69hm2j46ch3599drdj9p8x0da184d9isvjzyc2";
+      name = "kleopatra-17.12.0.tar.xz";
     };
   };
   klettres = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/klettres-17.08.3.tar.xz";
-      sha256 = "14jxbvil45hc2kqky7yhxrgzpv4094lk9ri0j05i1av6784s9555";
-      name = "klettres-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/klettres-17.12.0.tar.xz";
+      sha256 = "1wfihmsx6sb3d2d8y6m5v1x17sraw8ql63qjprf80nzdrg5c1hyf";
+      name = "klettres-17.12.0.tar.xz";
     };
   };
   klickety = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/klickety-17.08.3.tar.xz";
-      sha256 = "01hqf41m8pviziq1x562rd85357kkfgd0x0ba1vasimjddg6v6qa";
-      name = "klickety-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/klickety-17.12.0.tar.xz";
+      sha256 = "1s6bj19z9vvqcv8pwx5ja38mwpw05vkbfbfaay55y5ssxq8wvdfm";
+      name = "klickety-17.12.0.tar.xz";
     };
   };
   klines = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/klines-17.08.3.tar.xz";
-      sha256 = "1s0krcqbqii9fqrymm4bb9ssznzyv8bijk5lcngwgxs24igl0g4d";
-      name = "klines-17.08.3.tar.xz";
-    };
-  };
-  klinkstatus = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/klinkstatus-17.08.3.tar.xz";
-      sha256 = "0bv5ahcnss6ziccx9mmvf5bdsff9drjqpmq9ln51524bjn4x58ic";
-      name = "klinkstatus-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/klines-17.12.0.tar.xz";
+      sha256 = "1abwgyfm0qhwy07zbjs8pbq2s3m0kbwlmpfah3g4cvjq0b2i0wch";
+      name = "klines-17.12.0.tar.xz";
     };
   };
   kmag = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmag-17.08.3.tar.xz";
-      sha256 = "0dadzzrmd982y7apjk783wm5q302y03ydai74pzyqy0awnjdm09d";
-      name = "kmag-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmag-17.12.0.tar.xz";
+      sha256 = "0i8h8c4ajvri4chwl3whmbcikrqkx32ijgkxihlmfk1s1h3hiqj5";
+      name = "kmag-17.12.0.tar.xz";
     };
   };
   kmahjongg = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmahjongg-17.08.3.tar.xz";
-      sha256 = "09j2pmqc66zi851fsl4ijrcgq3y35arx9272p6z07bg0z9ja5vgb";
-      name = "kmahjongg-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmahjongg-17.12.0.tar.xz";
+      sha256 = "0cqgjnm12g7c5dagd6677a1bbcj8y4ccn38bv624zc8444nm3n6y";
+      name = "kmahjongg-17.12.0.tar.xz";
     };
   };
   kmail = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmail-17.08.3.tar.xz";
-      sha256 = "1ibpq0alnk70ha1smfyw8gc91k5q4x1gw7zddwgzw1pjr4v1bqdc";
-      name = "kmail-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmail-17.12.0.tar.xz";
+      sha256 = "1bykjx68d2fnspv0if8sqhgz3bg3fh0hhsmhsanrl5zkbswi2krp";
+      name = "kmail-17.12.0.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmail-account-wizard-17.08.3.tar.xz";
-      sha256 = "0mkw6skpf9kc2h34ww85g18cljln77n5dsg5cyfyqc3i52m1halk";
-      name = "kmail-account-wizard-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmail-account-wizard-17.12.0.tar.xz";
+      sha256 = "0mz5jkxqn2vd5py1ndf9ly02a9ixmah6z360y021bhl55zdh96z6";
+      name = "kmail-account-wizard-17.12.0.tar.xz";
     };
   };
   kmailtransport = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmailtransport-17.08.3.tar.xz";
-      sha256 = "0cfyzvsn5x03i6kprqm7y6j6qsfys4yz2s3f4wb5igpdm25nclq1";
-      name = "kmailtransport-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmailtransport-17.12.0.tar.xz";
+      sha256 = "06izygskzkgcz3aaadnd33dbk26n0nrk6nvy3bic7g1p7s26qf9m";
+      name = "kmailtransport-17.12.0.tar.xz";
     };
   };
   kmbox = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmbox-17.08.3.tar.xz";
-      sha256 = "0mf0005fs15vgmmikdsa44ig4hxrnysl13mrn168crk96h3sk8qi";
-      name = "kmbox-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmbox-17.12.0.tar.xz";
+      sha256 = "1nwnygb483r9sfxa67g6s6z1ix4nwx6cy6jq2i7sbzcxzv7qyxga";
+      name = "kmbox-17.12.0.tar.xz";
     };
   };
   kmime = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmime-17.08.3.tar.xz";
-      sha256 = "17ziw8g1wdys4iy2yqavqy7wj4kw617m80fg77zlf1cscswhg23d";
-      name = "kmime-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmime-17.12.0.tar.xz";
+      sha256 = "0fyfjc6l1jqs5m0pvk12714b5hjdkd4rsbk5b8i2pxddlqxa0m8x";
+      name = "kmime-17.12.0.tar.xz";
     };
   };
   kmines = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmines-17.08.3.tar.xz";
-      sha256 = "14b0klnlbxkvln3q9fliw6cijc2xmsfmvm6sfikdzzgj59jcylzp";
-      name = "kmines-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmines-17.12.0.tar.xz";
+      sha256 = "0cv0rby602c32zpcprp9fvx3w8pijzavsmmnwma6kk289bmw8klm";
+      name = "kmines-17.12.0.tar.xz";
     };
   };
   kmix = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmix-17.08.3.tar.xz";
-      sha256 = "0fd38banrbgpp8g5gz09w6wny8mdi9szvddl1rv7yx67zf112g67";
-      name = "kmix-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmix-17.12.0.tar.xz";
+      sha256 = "18g7hwz0p496bcvdxpa9n82wgs9a2xplrkk4jhx0svh2wd0zihj0";
+      name = "kmix-17.12.0.tar.xz";
     };
   };
   kmousetool = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmousetool-17.08.3.tar.xz";
-      sha256 = "0y2zavs442wpz438p1kyzrqlv9qgvxd4l5gw1pmmx8lkvjjdi91v";
-      name = "kmousetool-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmousetool-17.12.0.tar.xz";
+      sha256 = "0kzkpq2nc961pik8kw4cdd3k9wad40bczgaz9k5iwxxwwk3b8wl0";
+      name = "kmousetool-17.12.0.tar.xz";
     };
   };
   kmouth = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmouth-17.08.3.tar.xz";
-      sha256 = "0gzc6apskfpvih7aap5mfv45q3pg70nfis1vh5ywidia36wbf26i";
-      name = "kmouth-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmouth-17.12.0.tar.xz";
+      sha256 = "1npzrfiddy5frnga20xiqblzfn0mk9xfdq60l2xi9wanlbbhfi2x";
+      name = "kmouth-17.12.0.tar.xz";
     };
   };
   kmplot = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kmplot-17.08.3.tar.xz";
-      sha256 = "1ann38zzzd5pds889mc5vw8xw80qlpm9l9nmkczkqyhkfvwxd605";
-      name = "kmplot-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kmplot-17.12.0.tar.xz";
+      sha256 = "1z8i1klj8irix7nylkqfchwryk1h5il7snlgmndcfkyd71yhb71k";
+      name = "kmplot-17.12.0.tar.xz";
     };
   };
   knavalbattle = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/knavalbattle-17.08.3.tar.xz";
-      sha256 = "1zj6pki0v3p4xg25ivl45mb877p5xh47d066442pahkf8l3wnsh5";
-      name = "knavalbattle-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/knavalbattle-17.12.0.tar.xz";
+      sha256 = "1bw7l197690rq9m347nk79rrgdfyap436l01m45y9bkyk0lxmgk8";
+      name = "knavalbattle-17.12.0.tar.xz";
     };
   };
   knetwalk = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/knetwalk-17.08.3.tar.xz";
-      sha256 = "0i32f54z5hinafy1v5s1j8ahnbw30721lxa2mvh5qcbr21fan3mc";
-      name = "knetwalk-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/knetwalk-17.12.0.tar.xz";
+      sha256 = "0hax9p3lypaqqvvgyjp8082bvaz6fp8nsbgm0qicl55j5ah9gzjs";
+      name = "knetwalk-17.12.0.tar.xz";
     };
   };
   knotes = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/knotes-17.08.3.tar.xz";
-      sha256 = "0ly9gpji3nl3i53nzqd5z27li8qnc1asfv1d1kawchz077da02xy";
-      name = "knotes-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/knotes-17.12.0.tar.xz";
+      sha256 = "1awmn4drm0vb8ppabc9ljcwpbvrmvziib82ik46g5lsdg0bd1xl0";
+      name = "knotes-17.12.0.tar.xz";
     };
   };
   kolf = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kolf-17.08.3.tar.xz";
-      sha256 = "1wc6x1hgkniwzb53bcph3alk0fxlb91s6j39blhync6713x8b4g0";
-      name = "kolf-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kolf-17.12.0.tar.xz";
+      sha256 = "03hxknch0mjwmmgjqgg1wn27mz3d4zrsppmajxkm1mafr517gx5n";
+      name = "kolf-17.12.0.tar.xz";
     };
   };
   kollision = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kollision-17.08.3.tar.xz";
-      sha256 = "14ama8cfi4d7whgck0gywm7869gpargq1lrkq8ik4k914pharkzi";
-      name = "kollision-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kollision-17.12.0.tar.xz";
+      sha256 = "13wg2j3pdr5qlwp1hcqfxamxfdx6ppdr4ccvbabn6s8w7n73cm02";
+      name = "kollision-17.12.0.tar.xz";
     };
   };
   kolourpaint = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kolourpaint-17.08.3.tar.xz";
-      sha256 = "1y44q14f6brdmccnmf8143kjjqais8ps15z31dpx2935qzjxw8sc";
-      name = "kolourpaint-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kolourpaint-17.12.0.tar.xz";
+      sha256 = "1pcld1anafnb9s7dvm1kzr1wbhf9728z4v1pk44n9grqas8p3z5l";
+      name = "kolourpaint-17.12.0.tar.xz";
     };
   };
   kompare = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kompare-17.08.3.tar.xz";
-      sha256 = "0fi3s02rsaa3xl7j69lq2qvg9jn9hxdp44ns89q94s06rqkbjyr1";
-      name = "kompare-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kompare-17.12.0.tar.xz";
+      sha256 = "1aiiw11g7ipfsil7wfaabqr1y9k31s3l1swhhx4chcdri2d00gwc";
+      name = "kompare-17.12.0.tar.xz";
     };
   };
   konqueror = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/konqueror-17.08.3.tar.xz";
-      sha256 = "1b2hs0fp0a51y87dl8rnv47b8kzjylsps9nczgi8zsipg03z9ja7";
-      name = "konqueror-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/konqueror-17.12.0.tar.xz";
+      sha256 = "19ypj6kgawvn5jkz73l4j54lpjm9ldikl3i35nc1xp0pzgd6vkjy";
+      name = "konqueror-17.12.0.tar.xz";
     };
   };
   konquest = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/konquest-17.08.3.tar.xz";
-      sha256 = "1k5s9cvlsx3j2774i6p6xx2sfg75aafj9a4imvm7mzvn3gvmkm3q";
-      name = "konquest-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/konquest-17.12.0.tar.xz";
+      sha256 = "0p5d0bzzpnqnnqvxryn5l1a5gf3w50fihm777607q74mvx4m2h1l";
+      name = "konquest-17.12.0.tar.xz";
     };
   };
   konsole = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/konsole-17.08.3.tar.xz";
-      sha256 = "07v9nbikzpanpggglp07slkbn6h0cl2anz7735f9b0lg55fydv42";
-      name = "konsole-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/konsole-17.12.0.tar.xz";
+      sha256 = "0hazq3yjsw9f4vg9dksasvslhldcyn9zl17fn46ldw44dp9y5imd";
+      name = "konsole-17.12.0.tar.xz";
     };
   };
   kontact = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kontact-17.08.3.tar.xz";
-      sha256 = "1hj6vgvn73bzf43ckk4cm24m1n0a4c9c6p14q95hbfbcp5bdra1i";
-      name = "kontact-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kontact-17.12.0.tar.xz";
+      sha256 = "0spryq6m9hvljn3s55ahlacsqymrf1yv149imhalkfr26h3zqsna";
+      name = "kontact-17.12.0.tar.xz";
     };
   };
   kontactinterface = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kontactinterface-17.08.3.tar.xz";
-      sha256 = "1ncy0fz0jyklckimm9jjfv2j88aibk49ismz5z6xlasn44vn7l9c";
-      name = "kontactinterface-17.08.3.tar.xz";
-    };
-  };
-  kopete = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kopete-17.08.3.tar.xz";
-      sha256 = "1v5gmh521si3zbxgcm9m4rcp0csqy52xgvpjpb8j7iq9m0fcqv7q";
-      name = "kopete-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kontactinterface-17.12.0.tar.xz";
+      sha256 = "15fhrq4hfxi84zw2gm0i1wq9inxxaaic64z71zvaw0wv4hf9js9b";
+      name = "kontactinterface-17.12.0.tar.xz";
     };
   };
   korganizer = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/korganizer-17.08.3.tar.xz";
-      sha256 = "1nsj03h1r5mnz2dvdmydvqz2fspgw2ybs5z05gg0f903sq1gz80l";
-      name = "korganizer-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/korganizer-17.12.0.tar.xz";
+      sha256 = "0s7j2myr873rajmn49kd1lm99a7gcj65ajqz75l207cvni9z2ydl";
+      name = "korganizer-17.12.0.tar.xz";
     };
   };
   kpat = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kpat-17.08.3.tar.xz";
-      sha256 = "0l5s5rrn67lbf8hjqyyxvxij935pb1fd9x9dlskxyc2w7n6acmn2";
-      name = "kpat-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kpat-17.12.0.tar.xz";
+      sha256 = "1zzhzsx6kpaqvawihyd8lascig1m0f5rh41b38jbvcc9ihfknwhp";
+      name = "kpat-17.12.0.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kpimtextedit-17.08.3.tar.xz";
-      sha256 = "1xyfzvmsfikx2xnhgwx9wkdhvfq72f3mz67hlw2jsbm3ir889ysb";
-      name = "kpimtextedit-17.08.3.tar.xz";
-    };
-  };
-  kppp = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kppp-17.08.3.tar.xz";
-      sha256 = "00y19x306r3pnax1b2cv8bndd6vq1qp30r1hrgw8npy5mm4mn8jw";
-      name = "kppp-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kpimtextedit-17.12.0.tar.xz";
+      sha256 = "07092z46r94hh5r5qxpwfqzinmaqnanv3ah220cckp8axv04njrm";
+      name = "kpimtextedit-17.12.0.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kqtquickcharts-17.08.3.tar.xz";
-      sha256 = "0w8hlnhdgqrmad4ii07f9hsyx6vlaqnvlc54prnah1bqzymvc2ms";
-      name = "kqtquickcharts-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kqtquickcharts-17.12.0.tar.xz";
+      sha256 = "02vf68nnixvsqg14gp5ddif20rp2b6ag1amr91zp8ymw9vpaqsfg";
+      name = "kqtquickcharts-17.12.0.tar.xz";
     };
   };
   krdc = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/krdc-17.08.3.tar.xz";
-      sha256 = "13rmn1p495dzx49d1y22na25vrpzk9mcc2axg412pv038iphf8id";
-      name = "krdc-17.08.3.tar.xz";
-    };
-  };
-  kremotecontrol = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kremotecontrol-17.08.3.tar.xz";
-      sha256 = "1p23q7bvppv8fabvpwi793zplb4kry8njczma7c4nya4mkdk9370";
-      name = "kremotecontrol-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/krdc-17.12.0.tar.xz";
+      sha256 = "07ggwr59y71bkkd83v2ilhm4vkn6fhwjki9svsm1f366x8fhsjx6";
+      name = "krdc-17.12.0.tar.xz";
     };
   };
   kreversi = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kreversi-17.08.3.tar.xz";
-      sha256 = "0ma0y1n38hw5rawzazlaqfa4vsawgvaq8j2pa5n7z23nwckh19wd";
-      name = "kreversi-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kreversi-17.12.0.tar.xz";
+      sha256 = "0b4ibgyra929vy0ml2j8qrh731gbnrwzy213qsrj19ax7rdbg242";
+      name = "kreversi-17.12.0.tar.xz";
     };
   };
   krfb = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/krfb-17.08.3.tar.xz";
-      sha256 = "1k7rziw0l0bdjxi5i92w1zsjbakzbklc95dyn2jsnm36jljjqpv1";
-      name = "krfb-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/krfb-17.12.0.tar.xz";
+      sha256 = "10m6xsbs8qbzx9gsb754gydvnylrnq9d6kfbb4m2zz2fpqp4pf36";
+      name = "krfb-17.12.0.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kross-interpreters-17.08.3.tar.xz";
-      sha256 = "1pqlm14xr9p18dfh8pczg8fjskpvzxh5s5n7nxj9q31yz6kbxzrb";
-      name = "kross-interpreters-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kross-interpreters-17.12.0.tar.xz";
+      sha256 = "1bzwq47dz00ap42z3060b7jnshjajscc3c0wzbdhy1a4dyw51845";
+      name = "kross-interpreters-17.12.0.tar.xz";
     };
   };
   kruler = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kruler-17.08.3.tar.xz";
-      sha256 = "1qizjvysfnh5x3fa8hav3y9pyaiq8hpwi1grw9dd921cbb16cww4";
-      name = "kruler-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kruler-17.12.0.tar.xz";
+      sha256 = "1234ixmjvd193lhw5k5s56mp9mzazy3dkhr0gs8nnqxr3rnzk76j";
+      name = "kruler-17.12.0.tar.xz";
     };
   };
-  ksaneplugin = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ksaneplugin-17.08.3.tar.xz";
-      sha256 = "0y7f269wv0alcvx906nill92nzlld5b1sg6q3xki89b6b9fgliig";
-      name = "ksaneplugin-17.08.3.tar.xz";
-    };
-  };
-  kscd = {
-    version = "17.08.3";
+  kshisen = {
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kscd-17.08.3.tar.xz";
-      sha256 = "08r9zhp7d7xf8iyi56hvlm5vyjqrjpj9dc8ynda0n7hyngxrbvm0";
-      name = "kscd-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kshisen-17.12.0.tar.xz";
+      sha256 = "0cibkb65sg0nrv8xld5x30jdbkbvz473hk3dsf6ag206cya21k4s";
+      name = "kshisen-17.12.0.tar.xz";
     };
   };
-  kshisen = {
-    version = "17.08.3";
+  ksirk = {
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kshisen-17.08.3.tar.xz";
-      sha256 = "18nwnxn7i0p2b78cxv8ppsl4lrzdm4ck6hqqdf738npli271shq0";
-      name = "kshisen-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ksirk-17.12.0.tar.xz";
+      sha256 = "1jp15l6j1cds282vz4yr1c8aq33q9zim9plhk3l56i1pbqsiwm4j";
+      name = "ksirk-17.12.0.tar.xz";
     };
   };
-  ksirk = {
-    version = "17.08.3";
+  ksmtp = {
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ksirk-17.08.3.tar.xz";
-      sha256 = "1601fh93jcy7x622hpvdrb9ddb262n9ivakxli054cz2bq3dbpim";
-      name = "ksirk-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ksmtp-17.12.0.tar.xz";
+      sha256 = "0kii3ikf18bqzyxzw48qymrafnwxz2761i9vgfbnsl55v96jwjyq";
+      name = "ksmtp-17.12.0.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ksnakeduel-17.08.3.tar.xz";
-      sha256 = "1a7xki783799ala0zx1jngvhsky994sk32xyza2lfir5ym1w0pkm";
-      name = "ksnakeduel-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ksnakeduel-17.12.0.tar.xz";
+      sha256 = "0ial173raw00kv5l6ysb3y0s6fvazy9zvgmqllxsaqsbdc5pamk4";
+      name = "ksnakeduel-17.12.0.tar.xz";
     };
   };
   kspaceduel = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kspaceduel-17.08.3.tar.xz";
-      sha256 = "1wskg788mc51dh3hv0d7hrqyy14gnzzw2sqhc0pd65jj8hra7kh2";
-      name = "kspaceduel-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kspaceduel-17.12.0.tar.xz";
+      sha256 = "0azf2dq8mpabqq29fcmp660hvp5ziq1c63ypby4r60cw07a224qg";
+      name = "kspaceduel-17.12.0.tar.xz";
     };
   };
   ksquares = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ksquares-17.08.3.tar.xz";
-      sha256 = "04bc3ppiai39v8dq02r7nzr4nvpzjj90glg6qssxqyxwrz18kk20";
-      name = "ksquares-17.08.3.tar.xz";
-    };
-  };
-  kstars = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kstars-17.08.3.tar.xz";
-      sha256 = "0i165snb4wnw2kzbhcawgwwqppgq5fmw23rqa4q2k3alaz9smcdn";
-      name = "kstars-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ksquares-17.12.0.tar.xz";
+      sha256 = "1lv1bxn6p5d08r7a4w03kr12z518xjr1v74vj0lmyhrx234kzbn4";
+      name = "ksquares-17.12.0.tar.xz";
     };
   };
   ksudoku = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ksudoku-17.08.3.tar.xz";
-      sha256 = "1dmqss272z7s7vbh71zg7s5drn66a2yyrv53f34yk3d93mhk8dq2";
-      name = "ksudoku-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ksudoku-17.12.0.tar.xz";
+      sha256 = "0bwr93lc2fp25qdzz0d45zya9cqkxq0jmfmbncvz3j4229dlgz71";
+      name = "ksudoku-17.12.0.tar.xz";
     };
   };
   ksystemlog = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ksystemlog-17.08.3.tar.xz";
-      sha256 = "0smhbdpj2xf9q8l8cjhk4x80qq6apn6mmf7dna9hznp6nd6jrsgv";
-      name = "ksystemlog-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ksystemlog-17.12.0.tar.xz";
+      sha256 = "02i83i0ixkk9whlbbp5f0mk0ldgf8gw9sk0bxvab9hdj8k545im4";
+      name = "ksystemlog-17.12.0.tar.xz";
     };
   };
   kteatime = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kteatime-17.08.3.tar.xz";
-      sha256 = "0pp08b2rjz329kdaqq5a490r353n346ah0ag6wfxmpchqy11lr3r";
-      name = "kteatime-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kteatime-17.12.0.tar.xz";
+      sha256 = "1ky9ajzlq67z2rqh2n8s6ynz5fhj96whi2bb56x0q4l9kcm777yc";
+      name = "kteatime-17.12.0.tar.xz";
     };
   };
   ktimer = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktimer-17.08.3.tar.xz";
-      sha256 = "15k1rfih9k7zpcsdyiwl60jmp1w1svwb8c6cykjzqpc9acyfpba5";
-      name = "ktimer-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktimer-17.12.0.tar.xz";
+      sha256 = "13q7c6avhmjqb4ilpnd4sn8ddsxspdf7vrdnknb0g9fh8sjrfyqz";
+      name = "ktimer-17.12.0.tar.xz";
     };
   };
   ktnef = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktnef-17.08.3.tar.xz";
-      sha256 = "0fh0ybb3nijhxhkwcmcygw413blkmra83az1jhkmlpp6q5459jin";
-      name = "ktnef-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktnef-17.12.0.tar.xz";
+      sha256 = "0vvl0lqqgfx9isizaciz6dvx7f913zkzqn4lzjsnbnhr19r3h5wj";
+      name = "ktnef-17.12.0.tar.xz";
     };
   };
   ktouch = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktouch-17.08.3.tar.xz";
-      sha256 = "0z21wb82m3sds4sjkkadb48zxcfj1qbab07i3cs3g3a730zdj5ld";
-      name = "ktouch-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktouch-17.12.0.tar.xz";
+      sha256 = "089wy9apy2i3y4w83barfhwigcpp35idiav023wx6zy9dj63gl2p";
+      name = "ktouch-17.12.0.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-accounts-kcm-17.08.3.tar.xz";
-      sha256 = "17h75xkavyl2920j57nm6zp81l70ksyjndrrrqxv8clig1bqfc89";
-      name = "ktp-accounts-kcm-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-accounts-kcm-17.12.0.tar.xz";
+      sha256 = "0q840r44i0bwj7b55ck6id5v5vl3f18r86diaihqawy600k32f0r";
+      name = "ktp-accounts-kcm-17.12.0.tar.xz";
     };
   };
   ktp-approver = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-approver-17.08.3.tar.xz";
-      sha256 = "0dvwwpy50ixylacrxnfh4aqpsbc4nfsqkwr358917w5mambfji42";
-      name = "ktp-approver-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-approver-17.12.0.tar.xz";
+      sha256 = "1ryyfnxksfvyfgpi4q0qzv1mdlrfbp9scbnxgi1br599wqxk4va9";
+      name = "ktp-approver-17.12.0.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-auth-handler-17.08.3.tar.xz";
-      sha256 = "0pm0bvivwlaq083sql74qq5wrlm7wix1k9i4cr3fck73am9h526b";
-      name = "ktp-auth-handler-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-auth-handler-17.12.0.tar.xz";
+      sha256 = "1qjc2vh1533wh9pv634m9s6j9a0q5k0chvh1f1w2s0mrayhis4kq";
+      name = "ktp-auth-handler-17.12.0.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-call-ui-17.08.3.tar.xz";
-      sha256 = "1kwprh9g97hraywjcv2ppddaxh7cw6gsy4zs8mjvh0zpnn3cy7xm";
-      name = "ktp-call-ui-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-call-ui-17.12.0.tar.xz";
+      sha256 = "0qg2l3040ayi1znfqk8l1bpmnqknpjb5spmlyqgjmn5cf6xv7pgq";
+      name = "ktp-call-ui-17.12.0.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-common-internals-17.08.3.tar.xz";
-      sha256 = "10r5flyy4vph1x39dp2mskqksnf5h0qvskl31ln65vz9m8zrhq3w";
-      name = "ktp-common-internals-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-common-internals-17.12.0.tar.xz";
+      sha256 = "1ixsj8dr15zf9hxrmngrz4839yk4dvll0gj059yq2nigfzibmh8d";
+      name = "ktp-common-internals-17.12.0.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-contact-list-17.08.3.tar.xz";
-      sha256 = "04j2swlqwzppxsbqnwyrz60lgi9l8d7x8hf4xmmhrv1al6vzmb5q";
-      name = "ktp-contact-list-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-contact-list-17.12.0.tar.xz";
+      sha256 = "1mx9cm6hh7k6n61wl9x1shmyl10am5y0kj7gz5df0p8p9fnwfqz9";
+      name = "ktp-contact-list-17.12.0.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-contact-runner-17.08.3.tar.xz";
-      sha256 = "1sh0arsy3z413ng0b89sc6a4rh2rnh50k2mhkrdzcvfbwlf74bhw";
-      name = "ktp-contact-runner-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-contact-runner-17.12.0.tar.xz";
+      sha256 = "14ljix2rbwq1n29hli2qy5kvnw058205ydq2bqif4w8v83wg1af6";
+      name = "ktp-contact-runner-17.12.0.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-desktop-applets-17.08.3.tar.xz";
-      sha256 = "03m834rh9v6ash8vm1cs2jpyxma6jaag61h5a51s3ykp0rgv984c";
-      name = "ktp-desktop-applets-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-desktop-applets-17.12.0.tar.xz";
+      sha256 = "1ns03f2zhmwqc4wigi5clykyyaydlikk92f6k7b42410v0s0vqvc";
+      name = "ktp-desktop-applets-17.12.0.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-filetransfer-handler-17.08.3.tar.xz";
-      sha256 = "0vpl977p9lv58p04v6f9v0g4fda7xkhdggf3n4sjnwhis3n0nnx6";
-      name = "ktp-filetransfer-handler-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-filetransfer-handler-17.12.0.tar.xz";
+      sha256 = "1pmvm5r1ik310cif954ka2l6abkr269akhwgk9s5ldpzgzc726b8";
+      name = "ktp-filetransfer-handler-17.12.0.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-kded-module-17.08.3.tar.xz";
-      sha256 = "0mzzbi50ad2z11wi77957fhmwmqnqhfwjll4s7bj4fq6i3kpncmb";
-      name = "ktp-kded-module-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-kded-module-17.12.0.tar.xz";
+      sha256 = "028jr1dfq3mpj0lmwhdb351dg50rqr1m5y8dyil3mgcgfvgda5cn";
+      name = "ktp-kded-module-17.12.0.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-send-file-17.08.3.tar.xz";
-      sha256 = "1al9w5n0w6i3x0izylx2jviakj3j19izlys9j7phc2gnm99g8mfa";
-      name = "ktp-send-file-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-send-file-17.12.0.tar.xz";
+      sha256 = "0zsxs11zk1d5wni9nmf92mwy63c3b69l8964ph9hiqqr0gd3vqba";
+      name = "ktp-send-file-17.12.0.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktp-text-ui-17.08.3.tar.xz";
-      sha256 = "1ib9hskw3qdrpnb0caj12wqkzg0vh2i9wlx582zchn4k4hqkwsxw";
-      name = "ktp-text-ui-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktp-text-ui-17.12.0.tar.xz";
+      sha256 = "1lvc989l1lmgbfqk6z91cpj96lkhqlf75384qx3ynkmqpjrkyv41";
+      name = "ktp-text-ui-17.12.0.tar.xz";
     };
   };
   ktuberling = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/ktuberling-17.08.3.tar.xz";
-      sha256 = "1jvyg09c5458m066sd0x6p2z41rpgbdvkgmw1f6wiybqwxg82h43";
-      name = "ktuberling-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/ktuberling-17.12.0.tar.xz";
+      sha256 = "0wj6nf4zsvf65zyi15dcw7jzzznw03gxi07gjzv2ncak48i9si0v";
+      name = "ktuberling-17.12.0.tar.xz";
     };
   };
   kturtle = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kturtle-17.08.3.tar.xz";
-      sha256 = "1ral1y1s2jsc8zm1bwiliblywlpsb7q79cjqafz31r6cb72rkcs4";
-      name = "kturtle-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kturtle-17.12.0.tar.xz";
+      sha256 = "0qc7clrqc75xqs7iyl44qp2z6pswp7kmwdf55zwv4pq2phvssxvf";
+      name = "kturtle-17.12.0.tar.xz";
     };
   };
   kubrick = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kubrick-17.08.3.tar.xz";
-      sha256 = "02hzlkqrb55dc45zgqx3r58r7syb3kr2dfwws3s96j5i4q1bp5p8";
-      name = "kubrick-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kubrick-17.12.0.tar.xz";
+      sha256 = "0dd6g4kah0kvlavy5swiz1a81ms63wzwp045zliay5i4x1bf8jjj";
+      name = "kubrick-17.12.0.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kwalletmanager-17.08.3.tar.xz";
-      sha256 = "1ggrswys6ip3lxj6qjy32i36rlmzn2cxddjildlb2b2hk6c3k36r";
-      name = "kwalletmanager-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kwalletmanager-17.12.0.tar.xz";
+      sha256 = "0jvbyyqqhz7gz2szwx2gb00xxgazczb52331s3sb1rscxb1dbmxq";
+      name = "kwalletmanager-17.12.0.tar.xz";
     };
   };
   kwave = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kwave-17.08.3.tar.xz";
-      sha256 = "0gxmmz5ry6gjfrxwksrxvqyff8f3p807q5s4rcpfh975f10ixqqi";
-      name = "kwave-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kwave-17.12.0.tar.xz";
+      sha256 = "1iwpqnl92y3js4x43wkvxnhlc6ql8jkbacbj1qrlwxv3d8cm8rb9";
+      name = "kwave-17.12.0.tar.xz";
     };
   };
   kwordquiz = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/kwordquiz-17.08.3.tar.xz";
-      sha256 = "0bzfil8pml6jmc0zgszxybyxvkdgzzq37l97z2qvhmjw8pfk0zsr";
-      name = "kwordquiz-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/kwordquiz-17.12.0.tar.xz";
+      sha256 = "1zb6y85bgwvc3z016bq7x687yfvs45kh7h3lj9g2r3bh4l14aggx";
+      name = "kwordquiz-17.12.0.tar.xz";
     };
   };
   libgravatar = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libgravatar-17.08.3.tar.xz";
-      sha256 = "0xx9xik5xcg9gs2hjf0z24v7bqqf5qk8x0743qlspyc35i8jq7hx";
-      name = "libgravatar-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libgravatar-17.12.0.tar.xz";
+      sha256 = "1rnhvg2s622vpm9b2nvfxl16d2rm2vjjqd9g6k0jsdj15gd6i22q";
+      name = "libgravatar-17.12.0.tar.xz";
     };
   };
   libkcddb = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkcddb-17.08.3.tar.xz";
-      sha256 = "0yhs9acv87i8635dw79hpsiywgxcbnaa4vx0l95v50r3v2pknx7h";
-      name = "libkcddb-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkcddb-17.12.0.tar.xz";
+      sha256 = "0xr97hmqhnjlybhlr73j3p1i7skg17cbm0269rpwg52pqk7w1hg5";
+      name = "libkcddb-17.12.0.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkcompactdisc-17.08.3.tar.xz";
-      sha256 = "0r0w7qwi1pqcs9fv5rnpf7d2zjvaqd3yj2x12z2vc81qz4vrdr19";
-      name = "libkcompactdisc-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkcompactdisc-17.12.0.tar.xz";
+      sha256 = "1pz652n7rmyjf0m4i67y5wv423fnpif18vvqdbawhij58vh3cfxj";
+      name = "libkcompactdisc-17.12.0.tar.xz";
     };
   };
   libkdcraw = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkdcraw-17.08.3.tar.xz";
-      sha256 = "0hnbphkdmz3yd0callcwk2bqnkr2i9ljck63rz6yn4adnfdclkad";
-      name = "libkdcraw-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkdcraw-17.12.0.tar.xz";
+      sha256 = "1w8gwvi42kin58dx7scsbg9wfmqi7917dvx4gi6s0k6m7arg4w97";
+      name = "libkdcraw-17.12.0.tar.xz";
     };
   };
   libkdegames = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkdegames-17.08.3.tar.xz";
-      sha256 = "1sc6y01z0alxdgrm3rlki6n5a3gblrim7cbxj9xbsghy6s8s3pn0";
-      name = "libkdegames-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkdegames-17.12.0.tar.xz";
+      sha256 = "0l1iwpngwsqs11scx2pbafkxgjazcj86qwc3fznrq0h3zg22zzxk";
+      name = "libkdegames-17.12.0.tar.xz";
     };
   };
   libkdepim = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkdepim-17.08.3.tar.xz";
-      sha256 = "19njszdhca7lk6cmkj4nnvj8zk7nakb9gq8bg34dqhhiq3nc6si5";
-      name = "libkdepim-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkdepim-17.12.0.tar.xz";
+      sha256 = "1dmbs48xfy50dmfyfkglphlakn3bg4ww2rqkbwv68qy6hwkj750m";
+      name = "libkdepim-17.12.0.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkeduvocdocument-17.08.3.tar.xz";
-      sha256 = "0q978wn4brcszlf47iqnc93fqgcsvfcw2292n2hapf0cv8j8vzbm";
-      name = "libkeduvocdocument-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkeduvocdocument-17.12.0.tar.xz";
+      sha256 = "1m9ff4qswjlczv7j5ravfagjw8dga5iw8x2d3mxyalgffc3810ab";
+      name = "libkeduvocdocument-17.12.0.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "17.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkexiv2-17.08.3.tar.xz";
-      sha256 = "0j906k63j30sajb70kqglhz9lhai98bh9x2bcwma711b2f30q2r2";
-      name = "libkexiv2-17.08.3.tar.xz";
-    };
-  };
-  libkface = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkface-17.08.3.tar.xz";
-      sha256 = "0im9k72rxpk17m8ckl06rvylsxwjhgh3yxji1visvxljwkdscbmx";
-      name = "libkface-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkexiv2-17.12.0.tar.xz";
+      sha256 = "0isqxj8c8inxdjs1gqvc1wv17nzvm8y9ga85n45417hxcfccrdrd";
+      name = "libkexiv2-17.12.0.tar.xz";
     };
   };
   libkgapi = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkgapi-17.08.3.tar.xz";
-      sha256 = "1yw00c16g2h59x5wzaaicv8b9dvdhbp0mqv49m8krnw07awh7isz";
-      name = "libkgapi-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkgapi-17.12.0.tar.xz";
+      sha256 = "0nsn2kicdparjwqncian7v1b4m0jr5z99cc6ijycp3agg07lvppi";
+      name = "libkgapi-17.12.0.tar.xz";
     };
   };
   libkgeomap = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkgeomap-17.08.3.tar.xz";
-      sha256 = "0k0ndgwwm78z8hybyi0clfpkvmrpaj9b3xyda57c410m73fbdr0m";
-      name = "libkgeomap-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkgeomap-17.12.0.tar.xz";
+      sha256 = "11mcqqcjmspjyskxd8r1vzrg2zcyx2cwdamwv40x4jmcx4g4nijp";
+      name = "libkgeomap-17.12.0.tar.xz";
     };
   };
   libkipi = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkipi-17.08.3.tar.xz";
-      sha256 = "0c0bhw0wpm6y21wj15cs73150dh0vxddl4lypj3xjpknxspiv32x";
-      name = "libkipi-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkipi-17.12.0.tar.xz";
+      sha256 = "0fmjjy49cl8qam1bm335fvm8mzn68dli6nnx1d3m4kxffrzzi9gy";
+      name = "libkipi-17.12.0.tar.xz";
     };
   };
   libkleo = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkleo-17.08.3.tar.xz";
-      sha256 = "1nyf7c1q7dngk28852lkhz3h1cvi5xy4ydshkm376h32ps905yb7";
-      name = "libkleo-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkleo-17.12.0.tar.xz";
+      sha256 = "0b15z81g6062qh9x7fqmn04gx7z7xkncbpf0ngp2m6795k38rp0s";
+      name = "libkleo-17.12.0.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkmahjongg-17.08.3.tar.xz";
-      sha256 = "1w7fzvp44dl74m5pl206mrwxpj3fh4fd0fwfinxps616jx1q76fd";
-      name = "libkmahjongg-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkmahjongg-17.12.0.tar.xz";
+      sha256 = "0vg9041q5yp6ld7sn5pnzldxlci1kxzpq66vx4c67s81lpr3hqlm";
+      name = "libkmahjongg-17.12.0.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libkomparediff2-17.08.3.tar.xz";
-      sha256 = "01bd04av3jnsc2kxirfi4d8k2baaskdk2kasmbih1gml2mw9sbff";
-      name = "libkomparediff2-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libkomparediff2-17.12.0.tar.xz";
+      sha256 = "0ylhw5vj6frrffr27q4s5zidaxviggxwj592s3hxpy9np8avf7mq";
+      name = "libkomparediff2-17.12.0.tar.xz";
     };
   };
   libksane = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libksane-17.08.3.tar.xz";
-      sha256 = "1skmqiw3j8jsdaj2haridslkx27wf55swjkzgjk4cxsk96j7y4ib";
-      name = "libksane-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libksane-17.12.0.tar.xz";
+      sha256 = "1qznn9s203ny37khg4lj8mpy9z3qblp8skh0lyw6s4wd46ni0vxw";
+      name = "libksane-17.12.0.tar.xz";
     };
   };
   libksieve = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/libksieve-17.08.3.tar.xz";
-      sha256 = "1nphwghis0mmmb92nr4f5d364nd5jyi1has9dc1hx6qz8p0wphwg";
-      name = "libksieve-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/libksieve-17.12.0.tar.xz";
+      sha256 = "1yvs69c7lz5kqcnb16lq8sbykr22l0bmxsbgl7a1wzg3fqwnqlyn";
+      name = "libksieve-17.12.0.tar.xz";
     };
   };
   lokalize = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/lokalize-17.08.3.tar.xz";
-      sha256 = "0d4ym1vif1ggdlbs2k3ralc6lsm81xnlfp3z3mlkvg0vv77sfbra";
-      name = "lokalize-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/lokalize-17.12.0.tar.xz";
+      sha256 = "189vrvdmavlnpk8cqyclwyqf2xml2fismfrncnh3nnaawr99mxmb";
+      name = "lokalize-17.12.0.tar.xz";
     };
   };
   lskat = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/lskat-17.08.3.tar.xz";
-      sha256 = "07vhmk03z2jw6mlfv5mdhzafcqa06skzm6ssk70y3whkwkck385b";
-      name = "lskat-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/lskat-17.12.0.tar.xz";
+      sha256 = "0bfp2h566xry428b77a8wz91w2hxd7jwjzfgvvzj4rjajrydkr1m";
+      name = "lskat-17.12.0.tar.xz";
     };
   };
   mailcommon = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/mailcommon-17.08.3.tar.xz";
-      sha256 = "1zgy8sjng40w8m0b8fdy62p9sng7nld84py1k8zjw8mzhqqzqxs5";
-      name = "mailcommon-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/mailcommon-17.12.0.tar.xz";
+      sha256 = "03jwf8g646wlxw5qxdcn4hghbrb7176zcchisky7mpb4cpkbl148";
+      name = "mailcommon-17.12.0.tar.xz";
     };
   };
   mailimporter = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/mailimporter-17.08.3.tar.xz";
-      sha256 = "0h3wsbca2lhw1zjv2l1q6fhdwnx9kznyiykcn7jgzsh6f7grzqa8";
-      name = "mailimporter-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/mailimporter-17.12.0.tar.xz";
+      sha256 = "18f2zp63y95f14b9bwqgq68q4s5lqa9kv0l5xq4mylk4cdsb76kx";
+      name = "mailimporter-17.12.0.tar.xz";
     };
   };
   marble = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/marble-17.08.3.tar.xz";
-      sha256 = "0qmzy9b1gd40xzw4i978315dxf1ay1937wplb9nc670gmlrqnzy2";
-      name = "marble-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/marble-17.12.0.tar.xz";
+      sha256 = "0zqwyf2lmdsf1cc7c9ld8agmp7fd9rdh2v2jn0p2ghzm578d0r34";
+      name = "marble-17.12.0.tar.xz";
     };
   };
   mbox-importer = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/mbox-importer-17.08.3.tar.xz";
-      sha256 = "1nlzjvzwp4jalqbql39q9lszfxg9cba5bcbi4wgiv580pyq38h28";
-      name = "mbox-importer-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/mbox-importer-17.12.0.tar.xz";
+      sha256 = "0zw6qslsr0rdhz3crq7h5ngaz0g0v6c12v7bz3749pm4pqd4wri9";
+      name = "mbox-importer-17.12.0.tar.xz";
     };
   };
   messagelib = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/messagelib-17.08.3.tar.xz";
-      sha256 = "1nxi79dyavjvgn83bjjrdwg0ry298ib126dxyl7inx7qgc4nhddn";
-      name = "messagelib-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/messagelib-17.12.0.tar.xz";
+      sha256 = "1rz81bpf5s0nsf823l467p3dcyb7h746ipiv514frxddahh2kikz";
+      name = "messagelib-17.12.0.tar.xz";
     };
   };
   minuet = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/minuet-17.08.3.tar.xz";
-      sha256 = "1jg47mb5wnpw60is5zmdrqhjwsq6bnd5vw0pfiiw1arws50rv2h6";
-      name = "minuet-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/minuet-17.12.0.tar.xz";
+      sha256 = "12ih1x8dl7w581jkagp59l8430gd7iip6m4pj3gh79sldsy3hkiq";
+      name = "minuet-17.12.0.tar.xz";
     };
   };
   okteta = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/okteta-17.08.3.tar.xz";
-      sha256 = "1zs0g5mnlj2fd0wipxgajnvbl5s24a37v6zdkixck5fmvlj6g14v";
-      name = "okteta-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/okteta-17.12.0.tar.xz";
+      sha256 = "0zyhm8kbi064iics3f53k0g8z3j6kk9cy0cbmpn1bpwl481hkk7k";
+      name = "okteta-17.12.0.tar.xz";
     };
   };
   okular = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/okular-17.08.3.tar.xz";
-      sha256 = "1zalj2v9fgxc50b339i3j4n3gpf87pjnnqbgvkmd041apsv6jbnk";
-      name = "okular-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/okular-17.12.0.tar.xz";
+      sha256 = "0czzh1djmmxmj8fa3sy3601i4mmd2hmnhsj1lmp5k6lkpmhyp505";
+      name = "okular-17.12.0.tar.xz";
     };
   };
   palapeli = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/palapeli-17.08.3.tar.xz";
-      sha256 = "1i689gycqlpi83wfy9l2dqzdypaizdx7cx069fbm4akv8r4xfjfz";
-      name = "palapeli-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/palapeli-17.12.0.tar.xz";
+      sha256 = "1988z8ggchxbzqqrigybvx0hkpj0ikvzlzskk84s2wmm5nvvqwpq";
+      name = "palapeli-17.12.0.tar.xz";
     };
   };
   parley = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/parley-17.08.3.tar.xz";
-      sha256 = "0crrf7k8p9rz72q4zfbyxxfza5dm0z4nhhc4jqafra8vvbjyja2j";
-      name = "parley-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/parley-17.12.0.tar.xz";
+      sha256 = "0qhx7wbk7wl6mdzv7arjidn80bagrxi4y8rpvylmpacn3skl1p55";
+      name = "parley-17.12.0.tar.xz";
     };
   };
   picmi = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/picmi-17.08.3.tar.xz";
-      sha256 = "0zj3ang96rwzpjr3y8lig1dhqxd2ipcs3q873plra0lxmlhnzq6b";
-      name = "picmi-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/picmi-17.12.0.tar.xz";
+      sha256 = "04ykhzdwpgq34i7inqs9a29v9dkmnh9sj44vv5m97xqpsg64pkj8";
+      name = "picmi-17.12.0.tar.xz";
     };
   };
   pimcommon = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/pimcommon-17.08.3.tar.xz";
-      sha256 = "0d1avdhm78kfjvl8sybjqsmp7k1wl961bqlzgbxk9wq6411p9r8r";
-      name = "pimcommon-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/pimcommon-17.12.0.tar.xz";
+      sha256 = "1naxg9954vd0j7n4j9dyjwn3jbx6n1ngc3apm0gxr49b9m6shbfj";
+      name = "pimcommon-17.12.0.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/pim-data-exporter-17.08.3.tar.xz";
-      sha256 = "0afn6rjz7vmz9q16a487ssns6nj7sbqbz4ydbhh1i3c8xhlnxg1m";
-      name = "pim-data-exporter-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/pim-data-exporter-17.12.0.tar.xz";
+      sha256 = "09q7rwsnc0hinag48y54mfkw642nqgnvvw2dnzn8bvc76jvjy4xc";
+      name = "pim-data-exporter-17.12.0.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/pim-sieve-editor-17.08.3.tar.xz";
-      sha256 = "0fw976hdrvw68025bs1bff47d4cs95ws7p4viacmz4na9m0cag7n";
-      name = "pim-sieve-editor-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/pim-sieve-editor-17.12.0.tar.xz";
+      sha256 = "0mjs8daycp7g287hfidixw13g83pclsz5k22m7vx4swa8hnsw885";
+      name = "pim-sieve-editor-17.12.0.tar.xz";
     };
   };
   poxml = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/poxml-17.08.3.tar.xz";
-      sha256 = "0vgh77rdqp8pq5k20794fl8m12azx6r2pkl0rijmwar2ln5k0k25";
-      name = "poxml-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/poxml-17.12.0.tar.xz";
+      sha256 = "0v5ydzcpr4khbwwz9170ag7hdyqxsqamnhgr4nn4xhsdl3wxf36m";
+      name = "poxml-17.12.0.tar.xz";
     };
   };
   print-manager = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/print-manager-17.08.3.tar.xz";
-      sha256 = "0ncda47pk225hn45rv1wwibn0s974mm4s5fpi54hyanba6ganll5";
-      name = "print-manager-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/print-manager-17.12.0.tar.xz";
+      sha256 = "1v43kmlbyvmm5s4yijqizypzjar9ang4czbm8zk4k1pspbwvqm9v";
+      name = "print-manager-17.12.0.tar.xz";
     };
   };
   rocs = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/rocs-17.08.3.tar.xz";
-      sha256 = "1nvwjxsfqccrig25m9qkivrjn302g6blb6h2p3q1qnlszcw8b9wd";
-      name = "rocs-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/rocs-17.12.0.tar.xz";
+      sha256 = "1ii2v9mhj42ydvgalc8xj1liy93xlf39bcc64vc6f7l76786kbvr";
+      name = "rocs-17.12.0.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/signon-kwallet-extension-17.08.3.tar.xz";
-      sha256 = "0hpalgz4xfd9qh5mxgrs638v0as4x0a5133caci6lwaydrhgwrxg";
-      name = "signon-kwallet-extension-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/signon-kwallet-extension-17.12.0.tar.xz";
+      sha256 = "1iv26ny02qamnyxk7r3m1fiyqqmxi75y65vavxqqngdqrx5h9s45";
+      name = "signon-kwallet-extension-17.12.0.tar.xz";
     };
   };
   spectacle = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/spectacle-17.08.3.tar.xz";
-      sha256 = "18z0sqd38146nc73kmwvshjxl0wgm1fh4zzxai1hcp7yiipndzm6";
-      name = "spectacle-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/spectacle-17.12.0.tar.xz";
+      sha256 = "008j8nl26phr24329wqj9z4bw078bj81mpy267pwzaqf411xfgd5";
+      name = "spectacle-17.12.0.tar.xz";
     };
   };
   step = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/step-17.08.3.tar.xz";
-      sha256 = "1gnsfn2iz2lax30pdyqvm6s5b8zjsn4gs031dlr1xgsd98c1xq87";
-      name = "step-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/step-17.12.0.tar.xz";
+      sha256 = "0krd8kl29sk1ib6kszhkz6328d3ap2fl7lw4hcycl1z0cnrpf1b0";
+      name = "step-17.12.0.tar.xz";
     };
   };
   svgpart = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/svgpart-17.08.3.tar.xz";
-      sha256 = "07i3ny0bl1fjfia2rbrb7n4qycdpz4gjpvx6v540ghq58dy7nfgw";
-      name = "svgpart-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/svgpart-17.12.0.tar.xz";
+      sha256 = "0q157qnyl6sabd879200s1fp22qb3rc940pw70dyy03sd16vb0k0";
+      name = "svgpart-17.12.0.tar.xz";
     };
   };
   sweeper = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/sweeper-17.08.3.tar.xz";
-      sha256 = "0jymkz024ywss8y2xpyndpr7pk89v7bbgr5anpnywfkgx3lv06xn";
-      name = "sweeper-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/sweeper-17.12.0.tar.xz";
+      sha256 = "0csccxd3pjw2ih2h4m168vkmiyyzvqzqx8pyhxjc2jgqkmqy0njj";
+      name = "sweeper-17.12.0.tar.xz";
     };
   };
   syndication = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/syndication-17.08.3.tar.xz";
-      sha256 = "0yakzq927prd9pd1g7gld90pz1cxjwzic2c2cw9bw17x19yr748h";
-      name = "syndication-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/syndication-17.12.0.tar.xz";
+      sha256 = "1cxbrckgpbzgj791c97840yy011x6vii0nzxd6sc7sp5sh8y2k6l";
+      name = "syndication-17.12.0.tar.xz";
     };
   };
   umbrello = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/umbrello-17.08.3.tar.xz";
-      sha256 = "1g149nkp02b1sgsq83r0p3vfii8jsc4kx79znglcjlf20dg89j70";
-      name = "umbrello-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/umbrello-17.12.0.tar.xz";
+      sha256 = "1i6rvxgpk166gpjm91g1d87lhcswpfvsysa4jc1bmxw8qyzd6yc9";
+      name = "umbrello-17.12.0.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "17.08.3";
+    version = "17.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.3/src/zeroconf-ioslave-17.08.3.tar.xz";
-      sha256 = "14prm7qjqh4xrgdxzbs8z8a8p2jjf2amcx7r1qx62fkhfbh6gw01";
-      name = "zeroconf-ioslave-17.08.3.tar.xz";
+      url = "${mirror}/stable/applications/17.12.0/src/zeroconf-ioslave-17.12.0.tar.xz";
+      sha256 = "07mxy2wg5f92zv2vcy72d2z73jfm0w6rzs2vlixsyzmig3v8azga";
+      name = "zeroconf-ioslave-17.12.0.tar.xz";
     };
   };
 }
