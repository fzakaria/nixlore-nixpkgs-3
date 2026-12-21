From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] schildi-revenge: 26.10.26 -> 26.11.22
Date: Mon, 21 Dec 2026 16:19:39 +0000
Message-ID: <605602.patch.b89ccd78a229@nixpkgs.nixlore.dev>
In-Reply-To: <605602@nixpkgs.nixlore.dev>
References: <605602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605602/commits/b89ccd78a2295a383ab5d7f2301f9c783858fecf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 26.11.22 and rework package to deal with the fact that it now contains 2 rust
subpackages that require separate cargo lockfiles.
This is not compatible with the regular update-script, and we still
need to write a new one to replace it
1. update the source
2. update matrix-rust-sdk and matrix-rust-rtc lockfiles
3. update gradle cache

(cherry picked from commit 292d5992a0c0383e28092c8735198998459682ee)
---
 pkgs/by-name/sc/schildi-revenge/deps.json   | 945 +++++++++++---------
 pkgs/by-name/sc/schildi-revenge/package.nix | 310 +++++--
 2 files changed, 720 insertions(+), 535 deletions(-)

diff --git a/pkgs/by-name/sc/schildi-revenge/deps.json b/pkgs/by-name/sc/schildi-revenge/deps.json
index 34688a9a5994..000f03f2099e 100644
--- a/pkgs/by-name/sc/schildi-revenge/deps.json
+++ b/pkgs/by-name/sc/schildi-revenge/deps.json
@@ -50,6 +50,11 @@
    "module": "sha256-Qq/KN0GUJz5AZ7k3z8RHvTyMT9RB9B1E+VQFDf1hBt0=",
    "pom": "sha256-XuzgkDtIEKodqFQU3EwnRgRth4pUOqEt1PH+dBcfdQY="
   },
+  "androidx/annotation#annotation-jvm/1.11.0": {
+   "jar": "sha256-qDuCfMF/1rQce/XnoqK0CgiVsAs+MP39uCC0nce2Z/M=",
+   "module": "sha256-DIqG8qjiASDME1RPEBBH9CKE3h8d18omyQBWkB3kwto=",
+   "pom": "sha256-P3q6MAKO7UCGbs2T5uHiYY/3IV4v6peDfXVpqSxoKGU="
+  },
   "androidx/annotation#annotation-jvm/1.8.1": {
    "module": "sha256-yVnjsM3HXBXv4BYF+laqefAz45I44VBji4+r3mqhIaA=",
    "pom": "sha256-1JIDczqm+uBGw6PeTnlu7TR1lXVUhqZCc5iYRHWXULQ="
@@ -64,9 +69,10 @@
    "module": "sha256-Wy1Dh/OE5ZE6SuyXmiDs4Tu1zpkryQqWLeof7qf6iek=",
    "pom": "sha256-iA979LNdBgdGy+8xnUoFK0vYJrtxtAUA5VMZch/6TnY="
   },
-  "androidx/annotation#annotation/1.2.0": {
-   "module": "sha256-Lvyrge+RshG6zSBuqs2ZWlH2M6Lpa1eo/AAUTF+cVrM=",
-   "pom": "sha256-Yvttyid37+COcHfWuHLWkRBhnff8Icmab1QGZJnMA4M="
+  "androidx/annotation#annotation/1.11.0": {
+   "jar": "sha256-zvXy897p1sfwe/cJdpUXYbvdvaTeOXTeZjbX8GXyuQs=",
+   "module": "sha256-rIQQvqetqryecShfBifJy5KcWt3QDPxtDr1CHcLaHuA=",
+   "pom": "sha256-X5++Om+gBONSPVu+y7nzTRcn58hprqpQrjTv0hvQ4OU="
   },
   "androidx/annotation#annotation/1.8.1": {
    "module": "sha256-5jhuha/dhlBE4hZXXkk+05pjpjJb2SU3miFCnDlByLU=",
@@ -124,11 +130,25 @@
    "module": "sha256-3eheKSUJIxtUcbsJG1dQmdT0MWHrKB6HOFA4oBYQcuY=",
    "pom": "sha256-EcQVhk00AvYdQm5nIQFY3OGwRoBBJSaplPGCPs08s4g="
   },
+  "androidx/collection#collection-jvm/1.6.0": {
+   "jar": "sha256-g5/OwUdwRhGiIhWfqE4+Bi9o7ugMqlSd3RIi1SEKE98=",
+   "module": "sha256-KNiK7lXBtcAmQM/NoTSnk+LO5A6oFVYd2PYXTeiD3Fk=",
+   "pom": "sha256-h6lLs+i2oUcvOw3cF3qfEh73GqAeHjBJHRoGW1fXBxI="
+  },
+  "androidx/collection#collection-ktx/1.4.2": {
+   "module": "sha256-imjil82SyAeJrMAz4rPXy9eUH5I0M18AwDcgXfIAvPU=",
+   "pom": "sha256-Sy1fkpoPBN2ntQaXop9RNDIX4lfweYKJcSwTfg3EFVY="
+  },
   "androidx/collection#collection-ktx/1.5.0": {
    "jar": "sha256-k5tKhpdkDnfYPk6LTEqdGPgTAZjFlhGUr43Z253Hw1M=",
    "module": "sha256-QiiJTiXux+FzKbIGunLoqtJVvFNQGNxirMXv87XHqqU=",
    "pom": "sha256-mD+NBjDQctW/zRZqSYrHIT86RKmMCQUQBM6WQp2GfOo="
   },
+  "androidx/collection#collection-ktx/1.6.0": {
+   "jar": "sha256-k5tKhpdkDnfYPk6LTEqdGPgTAZjFlhGUr43Z253Hw1M=",
+   "module": "sha256-nXntgCONFxJerSSlf9f5AyrEzaccmXEPYNfrYqNP/64=",
+   "pom": "sha256-OrRiS3HtIpTe3KBQrGhDd5nR7DyQG3NFlCwn2wFPYlg="
+  },
   "androidx/collection#collection/1.0.0": {
    "jar": "sha256-nI0Re1wrwSChzf64V+BbSVsWw2ATVwNypwj3gn46yfk=",
    "pom": "sha256-p5E6UnWtaOVV0mEuvowUw2exU+FMpIoYcqZImQIOVO8="
@@ -145,6 +165,10 @@
    "module": "sha256-v+t72E8/fdp71ztnCdSh9h9aN/hDcouuCKBn49+aCu8=",
    "pom": "sha256-LWXI0LNtS0+q3ESv+breI9hx1xWe7fKz8C2AKzS3elc="
   },
+  "androidx/collection#collection/1.6.0": {
+   "module": "sha256-LK2Tl78czhYvFHMrPPzvo2CBtCLjWhe2w8nA1hfsUjs=",
+   "pom": "sha256-DhL8UVsz7elC8uCIGWCp02/UOSrT5ai4IRjlQwZxMjQ="
+  },
   "androidx/compose/animation#animation-android/1.12.0": {
    "module": "sha256-Fj6IovkHYJTq1WN5txYLkM/ZX9eu4vAaM0y3Su48a34=",
    "pom": "sha256-vfi/rJLCQa35lfSOd7P70OcYHnna046v8UUDl4XhcC4="
@@ -801,67 +825,67 @@
   "androidx/customview/customview-poolingcontainer/1.0.0/customview-poolingcontainer-1.0.0": {
    "aar": "sha256-NYQQL8Sb85nFbjt75L/hIADEYRIyDNjPhcwKj5Pz51I="
   },
-  "androidx/databinding#databinding-common/9.4.1": {
+  "androidx/databinding#databinding-common/9.5.1": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-bkNybcuXbwOvJ4GSKuohM/NDBELxvgcxZKq5fjUNj7U="
-  },
-  "androidx/databinding#databinding-compiler-common/9.4.1": {
-   "jar": "sha256-uVW2IBhn8A2/w294GAHpCKxgGWVUf0eZcPMgY5tBt34=",
-   "pom": "sha256-N9Abr28IafCZ69xvs58909Jn8X8kdT0lh8zEO8RWhaE="
-  },
-  "androidx/datastore#datastore-core-android/1.2.1": {
-   "module": "sha256-bQdjAukJZcxR2STEtnplqfqRvd59EHvFeco6IhVQhtU=",
-   "pom": "sha256-w/79rLpSc2DXs1Zane9mZ1MANJbOkOOYrasWfNfGME8="
-  },
-  "androidx/datastore#datastore-core-jvm/1.2.1": {
-   "jar": "sha256-3S0ID8FusL6h4C5VUdQ0lvueUXeFXFtyxqr24WqxxcE=",
-   "module": "sha256-n5XebiGnr+uq44H79ZKtcX0PipLdfhVISq3z6SUaSoY=",
-   "pom": "sha256-/HfBwerbtG10A85wFKe7JbQ55JuHr1OW24NF5OjQHUg="
-  },
-  "androidx/datastore#datastore-core-okio-jvm/1.2.1": {
-   "jar": "sha256-et5iOaZ2dINPVyRCjncsQXYintML4lOsflIIKikH7gU=",
-   "module": "sha256-h1PfOHGdyVNabVODRmi5E30+EWcQghuya3h6hcn8v8o=",
-   "pom": "sha256-9jvfHz3Gn4wQi57GB8QznRIVm9lbamqtNKNAriG1N+s="
-  },
-  "androidx/datastore#datastore-core-okio/1.2.1": {
-   "jar": "sha256-qqFaAMdoj/Xobp6fbCj4fexa/plcRVA18lEBTSmMNMY=",
-   "module": "sha256-Uio4O9pYJQuWCKnOZ2L8oPVL6aOPlEay0uJhwsnOsqg=",
-   "pom": "sha256-l6IMy9DxVBo743GsqYmHKPZS/hpYg/9SuUg8YSvS5yg="
-  },
-  "androidx/datastore#datastore-core/1.2.1": {
-   "jar": "sha256-724F4UniVvNgr6IJhajKUtjhGXBlfqKSpvu1cT95R9o=",
-   "module": "sha256-PsuQuyXi5OZ09U4VSWSZINGzHPOcjKLCyREV6Pivje0=",
-   "pom": "sha256-xQ8uSECCuGNRBn74OB07ApFTWjzbnlIgiRBZMPhNI7M="
-  },
-  "androidx/datastore#datastore-preferences-core-android/1.2.1": {
-   "module": "sha256-HjuwBxdFtHOiaOJLoiPE2vhn0OQJQGiRFvy4h3DKnZ8=",
-   "pom": "sha256-Y7r+U4pEUmkdWtfcZ4MYeegV5Ml822vzzHr8mBSpYbc="
-  },
-  "androidx/datastore#datastore-preferences-core-jvm/1.2.1": {
-   "jar": "sha256-vINQxaOCo/aCYBSG9UUdYSLV/YwVr6Maznsi+pgAXqY=",
-   "module": "sha256-yO1zm8SUsu88iTP+qBqItqpgNfEu/7R0BAdmYQ//hE0=",
-   "pom": "sha256-I7MC9Tjee7D+DuOTnTBXQVB0rMzb3iubCbi2nOpxuns="
-  },
-  "androidx/datastore#datastore-preferences-core/1.2.1": {
-   "jar": "sha256-/mJsICueo7bqzo2q6w5pL6XYL1Vx0sA3Wo3RT508ymY=",
-   "module": "sha256-RhuLV+aHzDFW7/tPrayde7XadyMm7mo0hE61nrCR2Yw=",
-   "pom": "sha256-lGmC5zev6Fn5A5+6GFdcodTx520Yghu3M9O0C0LeCvk="
-  },
-  "androidx/datastore#datastore-preferences-external-protobuf/1.2.1": {
-   "jar": "sha256-Twm6f8oqBzpcVSeptjdYK5PiYsK2qJl3xYTSjOqDjrw=",
-   "module": "sha256-AJRV3Ob24zyLPvmkSFn3u+o51JBKUjqibFtmYOAyZrI=",
-   "pom": "sha256-f3iN+Yvsc2EbIW+0vqYl2RMwBUIit4nnYmoUb4b7Iyc="
-  },
-  "androidx/datastore#datastore-preferences-proto/1.2.1": {
-   "jar": "sha256-2bvZT3jppskzCO7Sa4p+1GsfEooZwoL+NvloBOnXwYQ=",
-   "module": "sha256-XrEsUlySObPJ6F2WsXea3Qy4ZrD7AC+MBvWyh6DvkbQ=",
-   "pom": "sha256-4vhhHTXgwleKQzM84/5eHLXlFo3XNDgQ0QrLZIhWbQY="
-  },
-  "androidx/datastore/datastore-core-android/1.2.1/datastore-core-android-1.2.1": {
-   "aar": "sha256-Q17a17yx+7GipG3nvk1trymUebMyjr91fr3+AoEMvdg="
-  },
-  "androidx/datastore/datastore-preferences-core-android/1.2.1/datastore-preferences-core-android-1.2.1": {
-   "aar": "sha256-SMIjXldvsBX4YXJuee6UdJSON9ox0siHwW6+tGgXBZ8="
+   "pom": "sha256-QL6T2G1dWA+Bes5O9IqhaXIgaUAhP9INvTxIuX7UKvs="
+  },
+  "androidx/databinding#databinding-compiler-common/9.5.1": {
+   "jar": "sha256-2ptaApfX0NOPooIrAdD9In5B6WiDy995zN3U5a9XL8k=",
+   "pom": "sha256-haW7TyLJDc9w6tMlcFkyV87Dfnfa6ncas2qeAKebsIE="
+  },
+  "androidx/datastore#datastore-core-android/1.3.0": {
+   "module": "sha256-maRVbYsR7a6KzD4SDYrFirgTeKTem0984+LHDZ+N2oY=",
+   "pom": "sha256-8/MFg4hjTQ8BJGfmEjoRwglanYZvzYKBmejNUmL591k="
+  },
+  "androidx/datastore#datastore-core-jvm/1.3.0": {
+   "jar": "sha256-ICnB/Pxt/grMJEvP4QsF4zopFbY4RDG0/D8ABexzqRU=",
+   "module": "sha256-AsTvh2DBTDVFHzj4wZBc8RxSmTmrnQst7ZNohVHXfWw=",
+   "pom": "sha256-tNzWVh/upoyAiC6XM0GqqB88ActOuu9b5TcRUbgb5Ls="
+  },
+  "androidx/datastore#datastore-core-okio-jvm/1.3.0": {
+   "jar": "sha256-VMvcPm1HcHii8dukO2Mohw3+4jzDVtpaobInEVHMKaQ=",
+   "module": "sha256-o4JUXeeTSPVSylZNiTvR9NVQugLduHkbZqZ4W7+knwU=",
+   "pom": "sha256-WR8NsTV7MDeKAzhoJAQjUjL5bl9zXM+xagFjnOv7RLA="
+  },
+  "androidx/datastore#datastore-core-okio/1.3.0": {
+   "jar": "sha256-Mab08Jjba3qYkSTyEIJcpLYc6xw+sYS+GwDUTJDrFFc=",
+   "module": "sha256-jEupdSPeXu42GHi8TH3THXo6KGU84e5pIFNY3X5xAM0=",
+   "pom": "sha256-LW3+/B6CUNHYAL510BeUja62aydPEy+D1n1PlH2S+wA="
+  },
+  "androidx/datastore#datastore-core/1.3.0": {
+   "jar": "sha256-IzSq//kKEA8Zp+T9mDPL8BVujhfM80Y+oWImv6woOrQ=",
+   "module": "sha256-0QpGAL7cF1gQSuBiWhREpS5AWEr8Qb+vK/lQGzAW3ao=",
+   "pom": "sha256-izdR+Zx67akc1bc6jbT/9RZgcVGb5eHEjOCJnB6z62o="
+  },
+  "androidx/datastore#datastore-preferences-core-android/1.3.0": {
+   "module": "sha256-Nkxs0geRgGeoyQJ4s2IYULkGktZIz8ygWj0XVkYM38U=",
+   "pom": "sha256-YauJyz6oDnK1BWZvR3Wc9aAJS/JNvIM4F3eBebxu8js="
+  },
+  "androidx/datastore#datastore-preferences-core-jvm/1.3.0": {
+   "jar": "sha256-9vAU+9FlphyOTIlqVmlMXybpi2jBmT/jL1FaWFAI9qs=",
+   "module": "sha256-2PdDQDM5BqeHO04dJtZnf9a/c+8+fGmYNPvlzEcKluU=",
+   "pom": "sha256-DDrd5EZO/PXzVwvzuCKu2Mt/xyQ+Cn9ypHeNgqEed5c="
+  },
+  "androidx/datastore#datastore-preferences-core/1.3.0": {
+   "jar": "sha256-hlNbErAUuquqvVFbV+8IZ4BLK2gmB+OlGXz7ke8lgaQ=",
+   "module": "sha256-rW6aUlJD+Q9MxwoGpX06jMWgMShOSh3taYB1s8MjPpY=",
+   "pom": "sha256-TghPJyCuOfBye07pFw8gr37qSbgK9kJQI37p3QbIEJw="
+  },
+  "androidx/datastore#datastore-preferences-external-protobuf/1.3.0": {
+   "jar": "sha256-WSJoCfRJ40CQWNqY3zhKGNJDFkQ+Sh1lfmN3G1/YfjY=",
+   "module": "sha256-YBh/cZ8oE6y53jj4zOhCYbDnidXZ7Gr9xgp7v28negU=",
+   "pom": "sha256-YqLQgNAns/1lgfHdSbErYw15MD3ZixQ7HgKeyMv8rx0="
+  },
+  "androidx/datastore#datastore-preferences-proto/1.3.0": {
+   "jar": "sha256-3MehNVj0OpdCrvzy7OkLRPEsD2yHPRnwtkRgGY4tTu0=",
+   "module": "sha256-BTiV9Sjf3qMtmmSpICZk/S+ak7wyngQCz2od3gh38Ww=",
+   "pom": "sha256-ZWuUigPKDByV8mzWe/LypAkCgu2H4p9cvnK+G9lwQS4="
+  },
+  "androidx/datastore/datastore-core-android/1.3.0/datastore-core-android-1.3.0": {
+   "aar": "sha256-tRj+A/vIzdG/rdwcCriii6dXDEJGKsCoxsrtejicyHU="
+  },
+  "androidx/datastore/datastore-preferences-core-android/1.3.0/datastore-preferences-core-android-1.3.0": {
+   "aar": "sha256-RfmyuJ6BIsNH5T7Rz9bzCFB3dSHweNcH1bBv+lM3h2o="
   },
   "androidx/emoji2#emoji2/1.2.0": {
    "module": "sha256-nRmWzKA3d7qh8nzRVTHbmDpjPa43uQ+FvVNQGstWaZ0=",
@@ -1581,10 +1605,18 @@
   "androidx/startup/startup-runtime/1.1.1/startup-runtime-1.1.1": {
    "aar": "sha256-4KYymjcSYv5MRQNytw/a8zt2nvaRcJRyN4fPzolrHdM="
   },
+  "androidx/tracing#tracing-android/2.0.1": {
+   "module": "sha256-yBC6WIobHmE0CIxyx9BwYzGwCORhjAJLrWHKDSO2ONU=",
+   "pom": "sha256-OyBktQNg9sYjVvztAyfpx5/rdLBCV8bP0CUELZfe0vs="
+  },
   "androidx/tracing#tracing-ktx/1.2.0": {
    "module": "sha256-OSiLI8caQ5ETKuyZUfXif0Fyeizf9pxuS07OSfY+VAw=",
    "pom": "sha256-iVi1oBU8GoLLEzcD09ERVYmHOCgKNU6SyhgX18pvTLc="
   },
+  "androidx/tracing#tracing-ktx/2.0.1": {
+   "module": "sha256-ds/nrN0IwzRrIQ5pe1JQjWXzkxK179ErAlZ7oGL8gDA=",
+   "pom": "sha256-LcR2tPYFe3Xw5mIvQJK6lfZZ71Fy6HScqw9pzlm2xCw="
+  },
   "androidx/tracing#tracing/1.0.0": {
    "module": "sha256-/Ish6+X6OnyW7gmLzc0A8HfrznPyQ/qFjisGcWFfddg=",
    "pom": "sha256-zQKZqQ1HINePHPtf91BfTbwacNBf4j/Z9NS3fqWcoF4="
@@ -1593,8 +1625,15 @@
    "module": "sha256-0NjUhra9MyBtvz8abRZ+m0PCaOpjwzIciGsVQ60F7OM=",
    "pom": "sha256-80vsTrWIcdMQApATdxCKqh6/53+m2IK4uGIAsVjibqE="
   },
-  "androidx/tracing/tracing-ktx/1.2.0/tracing-ktx-1.2.0": {
-   "aar": "sha256-wz+cvZMeYZDKOKoJv4p6ihk5HUsPt6dgWmtZ8tQlgNE="
+  "androidx/tracing#tracing/2.0.1": {
+   "module": "sha256-UwiSFTr5hUfzuUFgBlef+1d2Jb//L2FOZf4iI6Xp62k=",
+   "pom": "sha256-v4dGYJ1ToQZSGW35yl4nXOChhpMP3EHLJeQRyoSdYtY="
+  },
+  "androidx/tracing/tracing-android/2.0.1/tracing-android-2.0.1": {
+   "aar": "sha256-0JRAjTVuXSVW2zM2Lq6QxP4PIoVscpgt1fdEY0/esYw="
+  },
+  "androidx/tracing/tracing-ktx/2.0.1/tracing-ktx-2.0.1": {
+   "aar": "sha256-Zbn11Ou8fChjedDdnXDGix7WjHRSwiVB9QHoRnwxKC0="
   },
   "androidx/tracing/tracing/1.2.0/tracing-1.2.0": {
    "aar": "sha256-b6qQOQ0f2/Ctuamb+Z3me5TGxvNa6pUQWTqdF5c3NqI="
@@ -1663,34 +1702,34 @@
   "androidx/work/work-runtime/2.12.0/work-runtime-2.12.0": {
    "aar": "sha256-qWfHdtLC/5p6VBZ50vtRzv3HjUAQ/PaPP91MV8Keidw="
   },
-  "com/android#signflinger/9.4.1": {
+  "com/android#signflinger/9.5.1": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-lwtQBV5nTTAvDRH24oipGCpC7OPsGS58aZ+lSJXUb9g="
+   "pom": "sha256-2lffPHwoZcjv89C+8THCSAI6aZjT8iP8z7wIJ9x0qO4="
   },
-  "com/android#zipflinger/9.4.1": {
+  "com/android#zipflinger/9.5.1": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-t2VRyXfcCrCeW0xLY5fkmUSxe7RY7tFT9GgJ/3Qtn9M="
+   "pom": "sha256-CRK5Pa+PbGhJQpcvXf+D2RAXKyRB0PIcvm4BdeBF2ow="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.4.1": {
-   "pom": "sha256-Dkt/BdqP+i8CUVvR1MCQVDIZqTqxr4vJFctysOUdvXY="
+  "com/android/application#com.android.application.gradle.plugin/9.5.1": {
+   "pom": "sha256-ZHrqxcU0f1juLaATou9qI4MB2k9qnUKMGhLT6JVnB2Y="
   },
-  "com/android/databinding#baseLibrary/9.4.1": {
+  "com/android/databinding#baseLibrary/9.5.1": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-VI6CmqMVp2rKKXIJHFf53YBusvHAivNf9MSfx7IVgxs="
+   "pom": "sha256-F858NVJ0bhzrTTeyd0xxx/sNsYFSTRaWnFicO8Hw8wc="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.4.1": {
-   "pom": "sha256-xEP4YkfLBZiNKdGE0vPsqttN5tE45agPBySglwCF8jw="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.1": {
+   "pom": "sha256-h7ifxaKqDOFN2ox/FD15etsgZb6XEbcpDyBH06smla4="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.4.1": {
-   "pom": "sha256-HiOKfPfUtc1yyLJnLpTwL+ISnVP0bnukEwF+8n6Eu8I="
+  "com/android/library#com.android.library.gradle.plugin/9.5.1": {
+   "pom": "sha256-WtOdWym7C8Eu50PdFp8XT1i4KwQv5vkNZPSRH5PULrQ="
   },
-  "com/android/tools#annotations/32.4.1": {
-   "jar": "sha256-MukCJq5Me1ntYbBmia6DVrqwgM159laUVf2SklQ5ozk=",
-   "pom": "sha256-T+bVyKRDJxq+mKDIAu3WmgKHZSa/lr55pM3ePinx5gw="
+  "com/android/tools#annotations/32.5.1": {
+   "jar": "sha256-wsivrpCqcs8blONF95P0fkxGM28e1bBQOvxhMmA1Fjo=",
+   "pom": "sha256-muFk6+t0qAl1IHpXinw5ItzTkzwZ7F7v6qY4Vr5zasI="
   },
-  "com/android/tools#common/32.4.1": {
-   "jar": "sha256-ys5bKPI0IRn+Gi21uqNvi9M5GghniOBPuDJrtw1sSYk=",
-   "pom": "sha256-nQRWozh8chVwSaQ9GifMc8hZr+TS0E2sHmc4sKhuSik="
+  "com/android/tools#common/32.5.1": {
+   "jar": "sha256-z5wp6qHDkL4/I1oIlj30edD3ywJ9T+kzR2LBvVTBmhY=",
+   "pom": "sha256-Glo5+rv+I/vkCNenCj0xuMn2Ddv+9IPCJQIIaV9M0qQ="
   },
   "com/android/tools#desugar_jdk_libs/2.1.5": {
    "jar": "sha256-2ARL764JV4G5qAvx+qku3DA4LXXUN0dnhMG/mRWYqXY=",
@@ -1700,119 +1739,119 @@
    "jar": "sha256-e8kFGzoewZgGMR3Laqm5un75wiyqb0gQ2lW94oX7d3A=",
    "pom": "sha256-sgmXNbk5BdbwG1LhNtE2QoDNanLG5+o74nSmxncD8rQ="
   },
-  "com/android/tools#dvlib/32.4.1": {
+  "com/android/tools#dvlib/32.5.1": {
    "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
-   "pom": "sha256-xY3d/0YCrfx61D9p/P2xBXCgty2HB56a4ZtrLlP+Ooo="
+   "pom": "sha256-kQ2DnWpLT4PLr/RB7G/LiFKS4EWD56YSB8/yDUSxS6A="
   },
-  "com/android/tools#play-sdk-proto/32.4.1": {
-   "jar": "sha256-z3e0eQgpCJ8S78ihHVNKxZzOpOjayyoeehTTYf0RBgI=",
-   "pom": "sha256-3tNRaWlAkFUaTctPL1vRgyGExTx23/cRY6T9d8rBJzU="
+  "com/android/tools#play-sdk-proto/32.5.1": {
+   "jar": "sha256-e7ybXjCL8B0WmEkS7WNW4rf69oj2xiY637tVVGcG/Ms=",
+   "pom": "sha256-Yd0YMQG17fBa2W0+Exq/WTrr/WqLCgYKgHHVFPuQDoI="
   },
-  "com/android/tools#repository/32.4.1": {
-   "jar": "sha256-n9QZ8zB75jOq97ArUoMlIcEwDUv5BYzug7sRE5mQp/k=",
-   "pom": "sha256-hsiHrd+NRBLGKyzrQib9nwUfMEraR9JCvJHDbQ3bsi8="
+  "com/android/tools#repository/32.5.1": {
+   "jar": "sha256-+kdvyZRWEHjKB7LSLXIKmOWKa75PsZThABj++fFwUj8=",
+   "pom": "sha256-Pj29Tjnsma/hM0cdl16cZkFSvumbrCK5LbyeMOFaLDQ="
   },
-  "com/android/tools#sdk-common/32.4.1": {
-   "jar": "sha256-Dvg/XyEvL86DAKFnuiVtHNgeTNpq3IaPcCWo290q4U8=",
-   "pom": "sha256-VoJUyLMYjIxw6Nh+kgcaj/RhL0OtfKpXlLNWY8Cs64g="
+  "com/android/tools#sdk-common/32.5.1": {
+   "jar": "sha256-HDGuTa1f0i1sq8k4y9JKSELBM80kUvna+MoySJyQmwk=",
+   "pom": "sha256-WoiScu0/XNpeTaPKWVilVgENmBaytFJCenbu0dQKV1w="
   },
-  "com/android/tools#sdklib/32.4.1": {
-   "jar": "sha256-0Lvg4DFVp73ZusA1Z7ayZ5f4GnePVdXq3D5x56CidDQ=",
-   "pom": "sha256-DFfgkLY/3KRpRkrqV0FfVPqbMBNF7OGIgB1v+eTE9dI="
+  "com/android/tools#sdklib/32.5.1": {
+   "jar": "sha256-SezFIi7VLjZTGRNYCJMtfyeaIhkEquxcz6dSk3NIctQ=",
+   "pom": "sha256-UfuF5+NPbMi/l6wD/TsUx/6DZUf8GQBqBiVPmxx65iA="
   },
-  "com/android/tools/analytics-library#crash/32.4.1": {
+  "com/android/tools/analytics-library#crash/32.5.1": {
    "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
-   "pom": "sha256-vrdE+y1OvpHoVaNTTYbPJTlBarVDxDgPWGDiLS6ydys="
+   "pom": "sha256-g3RJCKLkQFvnStSDSuVcnAXUvykM0GLB0iNGHug6S9c="
   },
-  "com/android/tools/analytics-library#protos/32.4.1": {
-   "jar": "sha256-VKky4VWeO0po39DVLyK89DaALwY/72yzIAP5HH3UPGA=",
-   "pom": "sha256-N0kPbtTY7gwJBIGItlU9wXmNcmbT2B+ztsnt/+QVnEg="
+  "com/android/tools/analytics-library#protos/32.5.1": {
+   "jar": "sha256-FPjVgAdFSxk/8YnzrGdDNz44TbOzJlnpMU3WjZLReHY=",
+   "pom": "sha256-2+uEj1ArEwGOQLFOzB3bbmDlDVIs1P88r74lFoecpNQ="
   },
-  "com/android/tools/analytics-library#shared/32.4.1": {
-   "jar": "sha256-bR6f5D0n/BqpnleSKFkFx/jQgdlnR6rbHnbMCN/9tT0=",
-   "pom": "sha256-4+OipBhorclGL5zmPFZY4WFZ+1ZtPVz7BD0rhaY0GjY="
+  "com/android/tools/analytics-library#shared/32.5.1": {
+   "jar": "sha256-JC35EJ3gius2+8d6sm2y7ka5sCKsTvU/GrnLCPf0F44=",
+   "pom": "sha256-UEMDVu0HBICfa8VySqAFRNOZ2wPeKPyzss5dFQf2GZE="
   },
-  "com/android/tools/analytics-library#tracker/32.4.1": {
-   "jar": "sha256-qbAtqsMtD1kIpepi+9FA+dOmulE61xhn2+77suK/3RM=",
-   "pom": "sha256-yFmnQnQGs1z2vMzgpBSR9s9VxZe4sanbyErXnh+/HaE="
+  "com/android/tools/analytics-library#tracker/32.5.1": {
+   "jar": "sha256-lZIMdprRdc0Q9TS3bpWc5kZijd70gJ0VHCD6IL1aauo=",
+   "pom": "sha256-rrZUU7PglYIePv3XEEdwvFI4WGnLT2LinzWSmyzGsWg="
   },
-  "com/android/tools/androidtest#android-test-engine-result-listener/1.0.1": {
-   "jar": "sha256-BLWMlW3NGg34fOsw7/RUEsUx88oKsm2hmjhjZThvjAM=",
-   "pom": "sha256-FnE5OYeA9EiVOY1K6QakjJbhD6O6r+fKjede08cVGPk="
+  "com/android/tools/androidtest#android-test-engine-result-listener/1.0.8": {
+   "jar": "sha256-Ti48wsQgq86N1u8oZ/I1/oaCkMJ0kGhXBY2lCZ5iQ5g=",
+   "pom": "sha256-R+q8VqmtFA/afLJzGGkErG795tESko1tb7OTEj+WfBA="
   },
-  "com/android/tools/androidtest#android-test-engine/1.0.1": {
-   "jar": "sha256-oM1OJq2XJhJagoLdyEuTq596dqREitzv1PUcqPqhqNk=",
-   "pom": "sha256-McYAd5UOVn7fm+ApULXX4C/jnirJTB4GcM0/7crZQf4="
+  "com/android/tools/androidtest#android-test-engine/1.0.8": {
+   "jar": "sha256-F6dColmEHfkfNkh+fiCHVZgfqajPKk1pSvin8KsypC4=",
+   "pom": "sha256-nBC+qghUHVxp7GvyWJ54M/S38X/ftF4cQkeP1vqo5UY="
   },
-  "com/android/tools/androidtest#test-result-event-proto/1.0.1": {
-   "jar": "sha256-HKM+H5rNHzX082lrQhClLqtPSpHTu8gmqs7nMYbus9w=",
-   "pom": "sha256-qMylnWSTRKFmShm0440tX1C6QP+e0C8Idl841NKTD4Y="
+  "com/android/tools/androidtest#test-result-event-proto/1.0.8": {
+   "jar": "sha256-Xc/KwZ48QiArqhpYn4FWFwD3Ja3MS+d1P4bg2hMl13w=",
+   "pom": "sha256-fNlKv6VLuBS6wBMmtIeH4zOiymASobVNalmB6lBk+f4="
   },
-  "com/android/tools/androidtest#test-result-proto/1.0.1": {
-   "jar": "sha256-N6ev7nmfY0mXOBo/9XcaWLNjmVXvn7IOBIQN//FzSHk=",
-   "pom": "sha256-+v14ViNTNvMQOg4i4mtahxelSJh5CxcA401l1zT/yAM="
+  "com/android/tools/androidtest#test-result-proto/1.0.8": {
+   "jar": "sha256-jallx1hg8TPuH1LEtkYi+jyvqfvjEsWkdVmLlbr11+s=",
+   "pom": "sha256-VkZTdZS5gyyk9v0EGOzqTpjUHgF935XJxf9ex+cgja0="
   },
-  "com/android/tools/build#aapt2-proto/9.4.1-15978811": {
-   "jar": "sha256-W83XH954Y8aMZ+5Kac+GIG+9Oi3mb1o+RiXOX7Tq0rU=",
-   "module": "sha256-WgW/lm5byqJG7IEQgadcmqrYJvtuwmW4MZswpxzeQpU=",
-   "pom": "sha256-C4QT3t9c16H65tjwrjJF/9YDVHeNdi3+fWcKrbo8+Aw="
+  "com/android/tools/build#aapt2-proto/9.5.1-16666295": {
+   "jar": "sha256-sYMakQD660aqNTusWxRFGLrqbraRYmWJaeIuYp9fj1Q=",
+   "module": "sha256-WYhcdDGoFUPXwIWGKzoibX3oa0/EMWyCcPYNZBKJBgU=",
+   "pom": "sha256-ayXbj1P3G/5VKuj6fPBfLsI8E2czCAzl02dg8nuxEKc="
   },
-  "com/android/tools/build#aaptcompiler/9.4.1": {
-   "jar": "sha256-4q2jI2kkULb93bPpe9ZZXAONelgIN3scDwtjrieS0t0=",
-   "module": "sha256-kMsHgHWkdR4DAWLCYAF8L+tFYb52TB3M1lUaQynDTHE=",
-   "pom": "sha256-g/tZDdsTpqxHuQJYUotNxlNhXqdaYDPE42C+Av9ogOM="
+  "com/android/tools/build#aaptcompiler/9.5.1": {
+   "jar": "sha256-A5lt82CC8Q8cce5X/XU9RZNbyTUuYpUpS0cq3v/rNcg=",
+   "module": "sha256-ONruelafLeq0iPWQ7dfB3Sp6RWjNRkeD0Zem6IrrYL4=",
+   "pom": "sha256-6bH8TkVeLY+A42qiQRCcuEQH9mb+pclV2pZxoK4hxRQ="
   },
-  "com/android/tools/build#apksig/9.4.1": {
+  "com/android/tools/build#apksig/9.5.1": {
    "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
-   "pom": "sha256-1R/l0d7EqHPc+0oyzz98Ex1bIYOSa2sdmsbIeO4ir6M="
+   "pom": "sha256-IMrCrXWj86IV3nJf3rwMmHAxexHctDCRRCzlyo1/cJY="
   },
-  "com/android/tools/build#apkzlib/9.4.1": {
-   "jar": "sha256-SxYYnuYKY6srBN363k6FHIWX+tkXkjxNsUBsEFckEH4=",
-   "pom": "sha256-5k/iNg/XMcVJ4IrrIcEKD2bRArgtKSyf1GX6lih6zLM="
+  "com/android/tools/build#apkzlib/9.5.1": {
+   "jar": "sha256-Znounf/1br0ttE2HRZ1mGFhXnp6WY2XH74+GHbPWMbI=",
+   "pom": "sha256-QHdKxruf8yesa4MLwYnfD7xmoJ/ZwJZo66RQEdMXUoI="
   },
-  "com/android/tools/build#builder-model/9.4.1": {
-   "jar": "sha256-b8rjzzj6BsSy1eq+VhbI4PXJ2oZRLLmx77tpsvgBm2A=",
-   "module": "sha256-rldEzRgAdknd3VuqfWNxZ7TnCpVAY3k/xNeH+tKZBOQ=",
-   "pom": "sha256-fs4Xw6eDwZux3SnUmQPxthMjPU4zRWPPgID2B0CEdsE="
+  "com/android/tools/build#builder-model/9.5.1": {
+   "jar": "sha256-d/qYSOniVISdd2BVvOLd7vPrl0bvk/Fkn5bLwahMdSg=",
+   "module": "sha256-pReY/4eZyxaq1SbHLny76cBYE7GTCAvdfr7x7V4hnDs=",
+   "pom": "sha256-SsAcjdPXFuvlz+o0YAISVrFNymfy3ZXglSkgrxEFVMA="
   },
-  "com/android/tools/build#builder-test-api/9.4.1": {
+  "com/android/tools/build#builder-test-api/9.5.1": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-JCe72KS+D9sWWcC1NF74qiZK5tcXzMQygDFFPKtNx/c=",
-   "pom": "sha256-0qVFgWblyBCmGspUUKEpV2twMj6mEt+p6ydPE6pehZk="
+   "module": "sha256-Q3XpQjlaqcK5c97spQlH2rtbuqOfRgFGvlPIru6Xh9g=",
+   "pom": "sha256-vwSj/1Jp52h8qnPoMxbaq5xxUDDMHDo+Ld8JJRB39ic="
   },
-  "com/android/tools/build#builder/9.4.1": {
-   "jar": "sha256-OsbM6OmqpCaD1mzzsNELC7ROQPnepKTbUSSB6FgZe3U=",
-   "module": "sha256-9cCZD4Y5df6hXpbPmKifXOP593NS466ME3GTEEOsPmI=",
-   "pom": "sha256-f7/NGEuOqdVTi7q4e12X3KUpGH4w6FN8Tg569kjiWsg="
+  "com/android/tools/build#builder/9.5.1": {
+   "jar": "sha256-lmMoDcqn9M/Gl7lNbuD/XZ9NELx23wguT3NtpLCQyF0=",
+   "module": "sha256-lWN3j5ramrHrQs4MtIWxDDgAXgePWSBhPOpAP5KfWus=",
+   "pom": "sha256-p9pRphOsOlyZC/q50oYg5MZW5dy/Xy4LpOOIDumeSVI="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.4.1": {
-   "jar": "sha256-8plsFBwrNt2KAgdTlferw9KnpkjWsI+GdwC6iNKbGOg=",
-   "module": "sha256-4zN+XNuV6Pakfx77I7avIWtR+9fHA2y90dvCohRZ/FE=",
-   "pom": "sha256-50rozh9btpie2qmX9LcGkW234lorOz5pk3mWagR5aog="
+  "com/android/tools/build#gradle-api/9.5.1": {
+   "jar": "sha256-4VOSQknSM6VxrGtDLCScVjnR/MucrMWJ9Dz/611OE/g=",
+   "module": "sha256-M+i04AU39x5VroczamjecaPBcW4m8D0Rbl+XpqOQWWs=",
+   "pom": "sha256-UuUagMdZEPocNC9/b7URsX+M/86Wx2aCSFRSBiAw270="
   },
-  "com/android/tools/build#gradle-common-api/9.4.1": {
-   "jar": "sha256-X4zrFzgDdwfRZvebE73gUgJKY/xSuK0RrSy8eA77uNI=",
-   "module": "sha256-P+zcaqlKnGC0g2wCKa3wIMRP48q4j4AVtqv3nfUOBxs=",
-   "pom": "sha256-9wm1iXxEMriAxEKybXQjzYvjNyFCch2Eo16dubjNqCA="
+  "com/android/tools/build#gradle-common-api/9.5.1": {
+   "jar": "sha256-TQugeyV4dcpjgTFv9GOnb+6q1vs52BC6J9tt/okGZ6M=",
+   "module": "sha256-Kk6r2c6OE2ac29ahMC+hzt8rt2UDqBJhnwssWheWpl0=",
+   "pom": "sha256-GoObddx6a8NUKwPM+K1KyqzxZFl1EEiAssKJwdagIhc="
   },
-  "com/android/tools/build#gradle-settings-api/9.4.1": {
+  "com/android/tools/build#gradle-settings-api/9.5.1": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-B31CYHz5YbSU3XLzAEbRN6EBj6jyOka0Agdc8Oia6FU=",
-   "pom": "sha256-olFwzvg4EIwwCTNGMUlf12Nf60EVO1zdL7HLM1lz9QE="
+   "module": "sha256-+eVgcMSJd6vtZgIMrl3lR/ZfYByRopeT3+cuudn2qOI=",
+   "pom": "sha256-5Rg7qcQ5/Jch93Ko96UtZYbhSMZmrxJNL73eXb9Fu9Y="
   },
-  "com/android/tools/build#gradle/9.4.1": {
-   "jar": "sha256-QCH6bqdrb6wHbdC9rLs+G3bDHzO2w5LhpJouQgchlr8=",
-   "module": "sha256-zLmbwAVhI7YU4aN2x6eE5pWx1QJc2pA84VGsIsPeHa8=",
-   "pom": "sha256-7n0p59Qcs4ncZbAlGP+oyAbFIspWVRBpTrjuja1/k4o="
+  "com/android/tools/build#gradle/9.5.1": {
+   "jar": "sha256-n1A7T9tOIjTRg+VsJallma8dnfR/IXGqYcxZVQ3zVP8=",
+   "module": "sha256-NpZhkzy37iz8gM8krOvr0kjuDLKKJwILU1c8weiy8AI=",
+   "pom": "sha256-J/ecVIkNhwiTI5aW9hNqQCYAG1xZvWur8s1ukMD1Ow0="
   },
-  "com/android/tools/build#manifest-merger/32.4.1": {
-   "jar": "sha256-qK3hNSPM8yif20lG/PI4MdLqyK2LIW9jp0hQ1GzcjdQ=",
-   "module": "sha256-g4KF2Jsl22Up2JSwMRLxFEF9H4qwEISCsfnYjy+KFqA=",
-   "pom": "sha256-DDVP3Y5U0h37Tro+kDNgcUSPVa8sfocBp2qeK5m6Lz4="
+  "com/android/tools/build#manifest-merger/32.5.1": {
+   "jar": "sha256-12qEpW5N0eXSnjhipaYDqNWyng9/CfjiLKXueBHZUV0=",
+   "module": "sha256-l1yXFhuwvPIdOymjf1vpkRP1JLoY5Z8ndMjs68eMwPQ=",
+   "pom": "sha256-3TCq299HEhMtqaoMmYxGQZwh9sM1eGVXr2Neor7hn60="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -1824,69 +1863,76 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.4.1": {
-   "jar": "sha256-rXtJ/AfKNB0gX7frF80GEKGM0WeOVba0qGm73uP78OM=",
-   "pom": "sha256-GwF4+jcw9nQeNwqz+oM8zMHSjnE65J/Cym13kmFznig="
+  "com/android/tools/ddms#ddmlib/32.5.1": {
+   "jar": "sha256-qBbVuxIHf8syDJSc9GlWqD5o++uRVYGGO3fw8lInHWU=",
+   "pom": "sha256-wpBXOIvNe4jwPIcB3JqtzZaMEX81XXpp20/8Yu9Yxyg="
   },
-  "com/android/tools/external/com-intellij#intellij-core/32.4.1": {
-   "jar": "sha256-OqbtPBDTxEum0udZdcsFIwhRts6BjOY/INf/u7w83ao=",
-   "pom": "sha256-KOTC3Zq731vWMESf19/Rz/t/BF9X873h82TOdMQLZv0="
+  "com/android/tools/external/com-intellij#intellij-core/32.5.1": {
+   "jar": "sha256-pg3zXY2RBNMXkPZF2tlxBbyUg6E23VNeZd22+kolNdM=",
+   "pom": "sha256-1G8CsJnvE6FGfkCp1l9llA755zYqkyCYw924UKv40Yg="
   },
-  "com/android/tools/external/com-intellij#kotlin-compiler/32.4.1": {
-   "jar": "sha256-92BezY5RV/HfaJlR4PIA/3zLCxRD6MSrNaWVyxzNyIY=",
-   "pom": "sha256-Q7go3tiMd5RMY7WT/PTjiR4dQiUzb9RP3zvXD7p/y+g="
+  "com/android/tools/external/com-intellij#kotlin-compiler/32.5.1": {
+   "jar": "sha256-XNjZ2AdvobgRyBsXBMLF1wuz1bCBn+NreMHXGnjqiIM=",
+   "pom": "sha256-IsofRpUBP0cjdvZUevLRHDA4RJgHP3hQmDGNJvsgAPw="
   },
-  "com/android/tools/external/org-jetbrains#uast/32.4.1": {
-   "jar": "sha256-kkelmLXNvTLtYY8xKx3WTS2yR9h///5VZtMTq1Wfhuw=",
-   "pom": "sha256-is/FFztXZV47JJPdI4V1i+DmtaBfno8jesywqdwLUK0="
+  "com/android/tools/external/org-jetbrains#uast/32.5.1": {
+   "jar": "sha256-laGYALD/NrBsFjn5ASoGoH8LmzKTFLJqebCg5lw1vvw=",
+   "pom": "sha256-Seh4Gd2Ff2HdzBgM+y3AnSSL5kfZutwTB7+FRZBRhRg="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.4.1": {
+  "com/android/tools/layoutlib#layoutlib-api/32.5.1": {
    "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
-   "pom": "sha256-hdAcQuiqZjNM4DQ8ZJ8HNloNRHxncqhgihE6evlCQM0="
+   "pom": "sha256-7Zk961UJthcI432sTWdsKVv+D8AG87E35LCxMoamMS4="
   },
-  "com/android/tools/lint#lint-api/32.4.1": {
-   "jar": "sha256-5qbgJEtamjJVgMCokBuU4aizfgzKcDD1/LBhhvf0a2E=",
-   "pom": "sha256-XeuZfNq7+iL9TL/02tPesoZQfDwBHBfOwCNftG6TYEI="
+  "com/android/tools/lint#lint-api/32.5.1": {
+   "jar": "sha256-a2lD9PYyGtROtjRznwpn55kSVTlNdItCQ7mZc1opxSk=",
+   "pom": "sha256-EtIvDP/woiwiX2qOsYRaU+hnhjryegDzTpjDZDYK3rE="
   },
-  "com/android/tools/lint#lint-checks/32.4.1": {
-   "jar": "sha256-YeawqQ1v6KWsXU2FGfsRNP0GT7uhJSXc/AjOS0P/0K4=",
-   "pom": "sha256-sERGSL80AfQVer3ir+eTRijY5UKSG4TY/QX1JVU9k+8="
+  "com/android/tools/lint#lint-checks/32.5.1": {
+   "jar": "sha256-XoZPvh8pov5IJYs39F1bk69ktVtt6Rjad3BLTZcyvUQ=",
+   "pom": "sha256-CAeozB7XssLBTj+T6Ig83yiXEOI09vZrjnSI7fxEoEQ="
   },
-  "com/android/tools/lint#lint-gradle/32.4.1": {
+  "com/android/tools/lint#lint-gradle/32.5.1": {
    "jar": "sha256-6PjtBjt6YmKMjd5pt0L4qG3Utzo3Gs69FMeyHDBiS2M=",
-   "pom": "sha256-K24se1pFmxeXAyfmq82lbMoYyLJ6t6nB6hdxX7ek6eU="
+   "pom": "sha256-RX3C550dom1JnVpvUDP3zV9jD7fhRMXh1FpMbO2tzCw="
   },
-  "com/android/tools/lint#lint-model/32.4.1": {
+  "com/android/tools/lint#lint-model/32.5.1": {
    "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
-   "pom": "sha256-oQdgrn2waG1ZqpZDupazHRRz746IfK3OhRFd4KpoUK4="
+   "pom": "sha256-eKHoy8pwxL55uSc+fmhg+y3n9avtM2fOYmUYKQn2tjA="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.4.1": {
+  "com/android/tools/lint#lint-typedef-remover/32.5.1": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-gSWj98hDAtVGGNVnByzmrNe7KCUbPXuz2T+Afyb/WrU="
+   "pom": "sha256-0WVEqnVvHBMU0HXmverGfWNm2LQVghMO4SPzsPzNI7c="
   },
-  "com/android/tools/lint#lint/32.4.1": {
-   "jar": "sha256-6FxVLVmn1p5/RJvQSoyGhz2hpDa4xgFcQv+FzlrP40E=",
-   "pom": "sha256-2GUc3MWZMu5d1+7g/FRx3qwvVwP1tP5UpFRExBEAWuw="
+  "com/android/tools/lint#lint/32.5.1": {
+   "jar": "sha256-We4JtJc+gNTn4m64CuiFIcpPAohSilOyjTguV3Wd9Qg=",
+   "pom": "sha256-ZzxXUOtOEsuTLHWDz6lozL4dT7LzNAk1OiRqqUoOK3Q="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.4.1": {
-   "jar": "sha256-1HBWbNGp+v/OiPtCnHNcLcKlHQi7YyPKjs+gKmgo0q8=",
-   "module": "sha256-vLS2tocjv4z0Y1zw8fbKVrK3Zjgojyj/0jAzaPg31kc=",
-   "pom": "sha256-hHhB9gu2WQYGXXjdmeGX9HYYUtRdRyd7qIs+bu+zE7c="
+  "com/android/tools/utp#gradle-work-action-api/32.5.1": {
+   "jar": "sha256-9JtoaFMUH1i/NGUdSS78zEq6xd4EmrrB+ZEHuHRyPCA=",
+   "module": "sha256-+s7JadZ+TaIguQu0JNhQ77tRGhh8ryME4XYsaoijCBc=",
+   "pom": "sha256-fOmIXZQEWQdGtLJRJIHcK6x3MxZtyx/A3EdfVPgyBlY="
   },
-  "com/android/tools/utp#gradle-work-action/32.4.1": {
-   "jar": "sha256-DA8xRyEBD8SX6I+68xMfJ0tDVv529WmpS8RDqhCyeq0=",
-   "module": "sha256-7Uvrnc9Fwi9HKr/ZbCXODLYXnVqN+jP86uyFEMsevig=",
-   "pom": "sha256-HgiAfmI5ptl2LB7sDz5ZyIlrrm3O27iCLhlpyZzMpQE="
+  "com/android/tools/utp#gradle-work-action/32.5.1": {
+   "jar": "sha256-TZySPYSx3yvgrDVyuLZvc4z+1EMmnN6+VY9URvEz3fM=",
+   "pom": "sha256-0Wwwj1V49H+v5lVNyjAe1NdH1Lo05U5HfrHU9PLVLMY="
+  }
+ },
+ "https://github.com/rustls/rustls-platform-verifier/raw/maven-archive/android-release-support/maven/org": {
+  "rustls#rustls-platform-verifier/0.2.0": {
+   "pom": "sha256-eNy2mhog6R5yAX3ppnEEu6GHSn7Mjm3N+y/hqF3ms2I="
+  },
+  "rustls/rustls-platform-verifier/0.2.0/rustls-platform-verifier-0.2.0": {
+   "aar": "sha256-qgIXlCMPvC8L41WZniz2c5jdVj3gZqLhcAH/vQtpEBs="
   }
  },
  "https://plugins.gradle.org/m2": {
-  "com/github/jk1#gradle-license-report/3.1.4": {
-   "jar": "sha256-ZV7WKJxTwQVB+uHzru1F0HPpu6rdVfUqjrIsc1TPvpE=",
-   "module": "sha256-OVpezsP5ep89Q0GynnF84l0MCciDJ+NF70M/moPPLUU=",
-   "pom": "sha256-vRptNIeECKI5NtuBcEdu6QN4RuaqaVpFQuEu4naKia0="
+  "com/github/jk1#gradle-license-report/3.1.5": {
+   "jar": "sha256-wK7glYFuU7NWAoR0f2n7p88pM3W30YEzaAX0OGpOBlQ=",
+   "module": "sha256-NJqgUEYOGyZrGhNVKjKh3imMmlYllzWw94y1kpp5Qpw=",
+   "pom": "sha256-m5JgzNahHtJ4shg1Dv7gfOAhbX612ebSYmrTsEiVsXo="
   },
-  "com/github/jk1/dependency-license-report#com.github.jk1.dependency-license-report.gradle.plugin/3.1.4": {
-   "pom": "sha256-IP8VMlnx10bXHZ0iUVlEBu2cuP2sH3IGSESIfVRwZzc="
+  "com/github/jk1/dependency-license-report#com.github.jk1.dependency-license-report.gradle.plugin/3.1.5": {
+   "pom": "sha256-UJDFFX6Wu+QCLn1NnrY4h7aYs8Z9gyhelYFtFfOZHms="
   },
   "com/google/code/gson#gson-parent/2.11.0": {
    "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
@@ -1902,13 +1948,13 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "io/github/ben-manes#gradle-versions-plugin/0.66.0": {
-   "jar": "sha256-4x/3kgfn8bAxQ1c9hYemaM4dnhOCGIqDIPcEMufajAc=",
-   "module": "sha256-5xNRPtnQNB/i28m1trA57cqgUSHA2j1u0p1XtM248Xg=",
-   "pom": "sha256-VzjnEq2p6Kbs7aGQvvLtzzppeHf6hMjEvci+X3Qv8vw="
+  "io/github/ben-manes#gradle-versions-plugin/0.67.0": {
+   "jar": "sha256-GUlMRT4a2Dme34402vHgSX7bUpwZbBO/JDmH9D+iGuM=",
+   "module": "sha256-QaHH0AdRLSPekrrlQlOTUmUdDZjoAFY6JBOienD64Uw=",
+   "pom": "sha256-2lk3qIN1I8a2JHwWjI/lJyKtTRRQMFzPMzLhoNf7tDA="
   },
-  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.66.0": {
-   "pom": "sha256-OGnfIgEqxBicFYYPJjtTwjpZSyTxuUBDtMqJ3fZtZuY="
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.67.0": {
+   "pom": "sha256-2vAtXwxdFR9nG4GI08/n1z2T5/FBpb4oNgmgKYm0SO0="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.13": {
    "jar": "sha256-CW1ZltTISwtdGJ1Oos9CD2AAWhzUw+npbLC6OlOgo8Y=",
@@ -2104,82 +2150,82 @@
   "com/caverock/androidsvg-aar/1.4/androidsvg-aar-1.4": {
    "aar": "sha256-AqWwiis10tWOsurKnYSsAPs0Hacl/b1lPqPtEwQ36Vo="
   },
-  "com/github/ajalt/clikt#clikt-core-jvm/5.1.0": {
-   "jar": "sha256-f3gEn6gVm6wFzgnd70MTJI1MrQAUp0QhTBFQ0U42Yec=",
-   "module": "sha256-PGmchzr/jisrbNfNIsxUnupCkyePOPUxrDMXYy13tMI=",
-   "pom": "sha256-OKjX8Hz0pmZsFh29e6/uHXqFtKt3eSRsJ2LRbrcA2p4="
-  },
-  "com/github/ajalt/clikt#clikt-core/5.1.0": {
-   "jar": "sha256-Lv9Z62+f9azWNSRtZnN9JYaZW5MqnqrX5wsnESLjfAQ=",
-   "module": "sha256-tkXCUaJtPniCiBtsNH+FzJH/xg72yOwXhJRQLay7gw4=",
-   "pom": "sha256-2/rrFPlGzTHdwJDWvJmXoQTTPLV2oxu/5zWdvIerDSg="
-  },
-  "com/github/ajalt/clikt#clikt-jvm/5.1.0": {
-   "jar": "sha256-dcMwln2xWlxZH7pp/DsY/7aCcdVPkPIcHJxS6G+uudY=",
-   "module": "sha256-stbl8VmP1is31/28VSsNa0x93t+xvEoP7uziO/nFOTs=",
-   "pom": "sha256-LXaI+5VyidIY9du0gIen2aKdIyYKbkI63pFHywb+YnM="
-  },
-  "com/github/ajalt/clikt#clikt/5.1.0": {
-   "jar": "sha256-+oSo1XuQmSGh/WcZzxcU5NqF8UPUePYjR2uzYcwhq9w=",
-   "module": "sha256-CHn2eCFvk4T60/wR2tW1o+sdYyQ3eymlkjL0Vlu6D1A=",
-   "pom": "sha256-r9m7PkSlICN/3zIOYbrwUW6cGFZYEkJA0uDmZmI96og="
-  },
-  "com/github/ajalt/colormath#colormath-jvm/3.6.0": {
-   "jar": "sha256-WfdBrf5iBTBmeC2LGkWv0GaFpLxkszJ35Uh2uZPtiFw=",
-   "module": "sha256-P6dnMPmJ4ChN8YL87IViDZtIrjIhOYhBrGyviEYvYvg=",
-   "pom": "sha256-8Dw11QURDQZzNF9HQOVbzZdqmp+lobE8qirTmPO8Hl0="
-  },
-  "com/github/ajalt/colormath#colormath/3.6.0": {
-   "jar": "sha256-49ox0EqJXlNfXQh2TM9fODQcQr99aNqW6h8ACfclmdY=",
-   "module": "sha256-aQeqSXrbmvY4EsdTZjic7T5ruL7oDnsjmttMU2c/iIQ=",
-   "pom": "sha256-zh3tjA259LxNNjS64Vn9jVu2qWDyzTuWoAyPDnnOZAs="
-  },
-  "com/github/ajalt/mordant#mordant-core-jvm/3.0.2": {
-   "jar": "sha256-ZRw710/06Y201Y49z0sU6Ame4NIg5nL1cfjP7uRJOQU=",
-   "module": "sha256-5ye2C+d8MTeuuy+nqdhdGF+rt5BNlE3CFTnULAEdNZA=",
-   "pom": "sha256-BOsXQTz97is1U2zyHDT5pD/4u/7J7BAURbLuKsnh/7k="
-  },
-  "com/github/ajalt/mordant#mordant-core/3.0.2": {
-   "jar": "sha256-RyqVWswFRZLut06lYmFaaJxnTmPSbRLovo2nqF4bs3w=",
-   "module": "sha256-0flx5bMpTkS//zr6RA1843pR1Yg1aw+vsJDARrDpzgc=",
-   "pom": "sha256-Oh+bdkH+E7uMTwdCaSPmW5iPZqsPK5w5NwYn8qjZGis="
-  },
-  "com/github/ajalt/mordant#mordant-jvm-ffm-jvm/3.0.2": {
-   "jar": "sha256-ECJHhBJcnxeCwdTx0489VCNvzFXAMKKtAMvkMG4WK6Q=",
-   "module": "sha256-S4/mRlOuA7eSFrXFoOwm1Uyg+VMr3HKY3kCCpaOIcZI=",
-   "pom": "sha256-1quALOXImBg+w59ikbupM2s6e19+Hb0uuC++QZ5amjM="
-  },
-  "com/github/ajalt/mordant#mordant-jvm-ffm/3.0.2": {
-   "module": "sha256-G9cU09l4urfa1Wt8lIWwH7ta3brEnUvpyDVKw3bOP3Y=",
-   "pom": "sha256-q57bn0Sq3RRIEnJSwVhKgWIfhFxXKcPZn+JJNO6YpEw="
-  },
-  "com/github/ajalt/mordant#mordant-jvm-graal-ffi-jvm/3.0.2": {
-   "jar": "sha256-bdS+vBZK6s3azI+Y6Phx4A/SHOe8LrDRgjDqg73fyGo=",
-   "module": "sha256-zTCkXAow9xwszIyDuOx+TO7DOHGPZoWT+MN839OYwbA=",
-   "pom": "sha256-jrQ4E5SEKRUjq2iWHlZIJmqu8dHvROHF7n0FBLta33A="
-  },
-  "com/github/ajalt/mordant#mordant-jvm-graal-ffi/3.0.2": {
-   "module": "sha256-5QTKuCsTKnisa5by3i8IjmP1XHiDfPqdoufR3uDp3y0=",
-   "pom": "sha256-+046A/nMtnRJ2FPS40ZX6eComtgiDVEX5Kq91dn9bmU="
-  },
-  "com/github/ajalt/mordant#mordant-jvm-jna-jvm/3.0.2": {
-   "jar": "sha256-QQY0QsiJGyd0U2qbh6UGKn/SDm8ZSZdMbacvSUctb00=",
-   "module": "sha256-Qx5V+e+NeSxaeF4BRtg19MKuDphY+kIPneBgJoKncSY=",
-   "pom": "sha256-HyiNXD3pQTR2DhhZRwlKvWXv2mqNIfk/Mvq+9olO5Is="
-  },
-  "com/github/ajalt/mordant#mordant-jvm-jna/3.0.2": {
-   "module": "sha256-uAoLhp3AhMEeELXnFg6/GJ521ulQgweRanhWf6dnw+U=",
-   "pom": "sha256-uWV/1B1fmGNAXdJ1zzm5PQ+rwJj7lEHAoV3HZcFTaDw="
-  },
-  "com/github/ajalt/mordant#mordant-jvm/3.0.2": {
-   "jar": "sha256-ntO5dvzMx42nRtSYZvqOu48QUwqTxUTqBCAlmmB92V4=",
-   "module": "sha256-ePaERgODJINNruNw9ZfWJIsDz6/pZAWtwrbdZs38P4w=",
-   "pom": "sha256-O3C9sHYLuSTrdwmcb8f0kyLFkbZ39YHvS7i+xYhbnEI="
-  },
-  "com/github/ajalt/mordant#mordant/3.0.2": {
-   "jar": "sha256-CQmE0gJpL/70R+iN/ixjaTpd4pZw2ggxuGO8KE2hR+I=",
-   "module": "sha256-1JvlTnf/S5YQ3C8ij4HcBlaqklvHJYj2JFjbWZiVCVE=",
-   "pom": "sha256-5cbZkBgl3gKJ5J0tt1A+A546FmCq2sY3Oyp2zd9eZRM="
+  "com/github/ajalt/clikt#clikt-core-jvm/5.2.0": {
+   "jar": "sha256-HJGouLJGen7vkT83RoNLG5D+x9XO83jM3qNzdh/VX6g=",
+   "module": "sha256-E2a7FNS8ebJSlyjFLo6OKUKgdUPDapQnv8hfvwas4k8=",
+   "pom": "sha256-Qh55+IYeWmpu5GHj9HBwltQg8szlJYtwBBI/pF9qIPY="
+  },
+  "com/github/ajalt/clikt#clikt-core/5.2.0": {
+   "jar": "sha256-bFLBjtc2loNKxEM9PU4xNZ63rYif9l0LQOx0kvJW3Gw=",
+   "module": "sha256-WLgKKuGvSt4niOlQTnZ8kbQm3v/jkytFNKTLXLxqRKs=",
+   "pom": "sha256-jzWqWTmfQIX2uOAi0/Vv0QftpSwEV9FBFVZpIzYJ8DI="
+  },
+  "com/github/ajalt/clikt#clikt-jvm/5.2.0": {
+   "jar": "sha256-c4HoMTtSM3+A3/8B2sgkQ+uv8jJDP0uU880ouwhl3vc=",
+   "module": "sha256-qFU1SQcj2oeeuppCPvszTFvgHiU5HS6kNsYZmeliqEo=",
+   "pom": "sha256-a1bV3fDmsjGG9+SFzVpFvoWGXMgPWWv0I9Kj9oTFoSM="
+  },
+  "com/github/ajalt/clikt#clikt/5.2.0": {
+   "jar": "sha256-5xzjutwssChjcIr3dVChBAY6Zf/zhjZJ3+lwBitqCro=",
+   "module": "sha256-jeEb9BlO6apoz/6NflZetRZeVcXF0uFW9nw3afwy/HU=",
+   "pom": "sha256-c1ezLbcLiTTIPO3XnWy8tpaMAf4IUfVb+q/m/tzWMLY="
+  },
+  "com/github/ajalt/colormath#colormath-jvm/3.7.0": {
+   "jar": "sha256-4V8E8KttoMv6QzJtEvxeWdFZIA4o1y/b8qcrRyJ3kX0=",
+   "module": "sha256-K4twPl9j1U7OTa9FAkywLzPxdnJPmgKbOR0U6epvf6s=",
+   "pom": "sha256-KluWizWcM4/VdESkag6itW784droRFhsbn91WHrp6Es="
+  },
+  "com/github/ajalt/colormath#colormath/3.7.0": {
+   "jar": "sha256-6JK8Kg4bZgeO2Favs8eahkUhKQkEy/MfoEd56NZWf8s=",
+   "module": "sha256-CSo9wxuSRYaASHHCgRE48MSAyjoch0z0okKwZ//bJ9c=",
+   "pom": "sha256-EmzbZ7MLBwT/ykf8sJ2efpojmthR9W2flbDhjJ+Fc5k="
+  },
+  "com/github/ajalt/mordant#mordant-core-jvm/3.1.1": {
+   "jar": "sha256-cgpxe+xByVX6d179VXp5YGOG0CTDWeFfDAqZRttBNKY=",
+   "module": "sha256-spMhV94BlU9PmNT1TYXhpU32f/KACqBHF2uCzGdiGEA=",
+   "pom": "sha256-HRHI+Pw8WXQIbLAs2uEicgMQ9UNeRYXhp5koIEY8sco="
+  },
+  "com/github/ajalt/mordant#mordant-core/3.1.1": {
+   "jar": "sha256-3QTn16FzLSL3JMpRVeV85b2YmtYVYG4TRl9S0wjyxJI=",
+   "module": "sha256-2n1mRf8+EeZn6rsJyOJoRITr/lQkPtVwJIiA0QwRXsI=",
+   "pom": "sha256-m4PHRsW4Gp7KGQVP/S5m2M1WHfou3W2ceuvTsfsRU8c="
+  },
+  "com/github/ajalt/mordant#mordant-jvm-ffm-jvm/3.1.1": {
+   "jar": "sha256-agZ3b2KcWs6E6q+k1AftuABRxyJYFe+O1oQLQObVH/I=",
+   "module": "sha256-WDhlUzlfC6kK6wrHW32oxR9DmNx7rfDRwa/sx2kLLR4=",
+   "pom": "sha256-qZPupN0BZVE2JuNIakQdBk3fGJQe399es+1hjGNMUOc="
+  },
+  "com/github/ajalt/mordant#mordant-jvm-ffm/3.1.1": {
+   "module": "sha256-nQ8/LhMWrbpNs8HNk1Bj1h1+JJoz5EFeHPzrqWU8v7c=",
+   "pom": "sha256-KBf3dF8pPx7KHMJMCXmiopKvAKSiM9V82tf9+zAAnXM="
+  },
+  "com/github/ajalt/mordant#mordant-jvm-graal-ffi-jvm/3.1.1": {
+   "jar": "sha256-mlBxa977rYxPIzqmgr8PI/b+KN20j5sei53dQ22yFD0=",
+   "module": "sha256-WT1InD/h+K0yw+Yym9ZInxOFbyc8GbHTqM46a6e09Jc=",
+   "pom": "sha256-s/yrOZzii/bOlA1qQcTuQb8lZ9B1govfrBI3rRr+8mg="
+  },
+  "com/github/ajalt/mordant#mordant-jvm-graal-ffi/3.1.1": {
+   "module": "sha256-jWYbNL75ax7sTHoUHPZQK/q0ckN9JlbFzVQYqJTDyeg=",
+   "pom": "sha256-ORpdmIuhTiwIobm0XejkoQya6jU0k2+BpkEyHB7SZhM="
+  },
+  "com/github/ajalt/mordant#mordant-jvm-jna-jvm/3.1.1": {
+   "jar": "sha256-nOgksNoNKKL/zSGAJBV4KYiu7ULeruXFkJVhzXbLhO4=",
+   "module": "sha256-TkNPnG/SbwUz7DusRCDKE0NFTwTt8OEbOOTJ/WY1zuM=",
+   "pom": "sha256-wBX0QYxwgCSCDqOFS5ZU9Y354rKvLoQjbMFNbpygHks="
+  },
+  "com/github/ajalt/mordant#mordant-jvm-jna/3.1.1": {
+   "module": "sha256-mxoDtE+WBnTb65JunuFweexihJcZiX/YJoXieiB0skA=",
+   "pom": "sha256-NuislSHZFlJ/qu0GLGK2Va5BXf3t5VTCXpEObSziUBs="
+  },
+  "com/github/ajalt/mordant#mordant-jvm/3.1.1": {
+   "jar": "sha256-nRtMCoMIrdnoO6J1lDkh3M+W6FXuyCHQJ6ximV2zVwU=",
+   "module": "sha256-Upr1GklAwpceytZm2YGsjFQKUS9n7NddPshpYxDtJ4c=",
+   "pom": "sha256-/8aZXCge3KnsvlECpaEDb3QoF+l6uX9ty+5RKTJddew="
+  },
+  "com/github/ajalt/mordant#mordant/3.1.1": {
+   "jar": "sha256-hbqK+OK0yFxDcV+jLANjYJPRRHFcYLC/AcUO2ZINdWU=",
+   "module": "sha256-Ov3/g+7eYf8s9qdOdGjy+CNeEEN3nsa0cHtpVbVt8Wo=",
+   "pom": "sha256-TqPMDa+s0yk/vBdlDa9qjJuFM6ao/fi7XAlUTopdzGo="
   },
   "com/github/hypfvieh#dbus-java-core/5.2.2": {
    "jar": "sha256-3WJbpZpjK30F1xLynuBFUXNtWE0PbEDR2KCeq67cnPA=",
@@ -2451,6 +2497,11 @@
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
    "pom": "sha256-fHNwQKlBlSLnxQzAJ0FqcP58dinlKyGZNa3mtBGcfTg="
   },
+  "com/squareup/okio#okio-jvm/3.17.0": {
+   "jar": "sha256-OxPcw+FXMEfC1Qf8T3/LC7DLzZ05XaIdIOCUBuLNanM=",
+   "module": "sha256-1GF9DfcfIC5ymUcYSOYl9PNtf6ZNRsNQP3Cs9IIaRd4=",
+   "pom": "sha256-5ORCN6ZvQJG8D1sdWiu+IorAFKs8D5GM1vwCujGZkDA="
+  },
   "com/squareup/okio#okio-jvm/3.18.1": {
    "jar": "sha256-uXtkBVemUNFUEfK+Ka71WMTkIqg2U8sYuklDEdvtGL4=",
    "module": "sha256-NYGGUUPL51VuGXW+TII4NKe3dVNN6FbQs1XHevlGAns=",
@@ -2466,10 +2517,10 @@
    "module": "sha256-b64CAbCuSKGWBt4Ab/6YQtjQ/CoeQ04Hhc7Ni3Wr5HQ=",
    "pom": "sha256-d07LnSsHlLT7J+eeCHYMpWC39U+qlRm5GDxn/rRfLJc="
   },
-  "com/squareup/okio#okio-jvm/3.9.1": {
-   "jar": "sha256-/m/pE3j5v6ewjDhkgozkGABc8orMoS6IR+tlxWXDdQA=",
-   "module": "sha256-sK+pGSxC18Rj3jjWMlk2xpAdnjtxSXNf/RihHfMQNKs=",
-   "pom": "sha256-VXZInO8kBTNoAPxt6VhUU18zVxpO/lpa0OybmwkNIdU="
+  "com/squareup/okio#okio/3.17.0": {
+   "jar": "sha256-iSiY/xOwz9pfC/aJ6zO3wAyFOyUx/NT+IP5TAtN5gdg=",
+   "module": "sha256-PYeNuf/U6VnDD5qDZqiMItAB6bMkN419vu2YVo5+xVk=",
+   "pom": "sha256-FbSDHoT1ylLdN8HW4XCaKQfi6bwqnD6hPyggMd4MATU="
   },
   "com/squareup/okio#okio/3.18.1": {
    "jar": "sha256-bZdGWSFw3ubbh3lptSCl952XQIODXJEaPhpYKV7lH2c=",
@@ -2488,11 +2539,6 @@
    "module": "sha256-88rgCfC2yEL7vFLOd1QsGdGdVu6ZpeVVZH8Lr8nVDPo=",
    "pom": "sha256-H2KMRSg726uM4DwHps+3akeLjdrhgL2PNKusJz5Id24="
   },
-  "com/squareup/okio#okio/3.9.1": {
-   "jar": "sha256-mcjrvEmV8p3ViwXXVYP8yLlX2yHu64xdiXM/DTSVWJc=",
-   "module": "sha256-m5C0J0pa1gLdV01tS0iQNmOy3ppgufw0AiSCk9hD4SE=",
-   "pom": "sha256-06DDd+epr8zbsCqrXgUNwhL/2pQNvUcOo5cSpDQt8I4="
-  },
   "com/sun/activation#all/1.2.1": {
    "pom": "sha256-NgiDv2RIbs7xYbjygvZQNTbdGmcNU6Coccj7IBcOZ5U="
   },
@@ -2579,51 +2625,51 @@
    "module": "sha256-MEvqtmqh3/Il4RNmKEgKqYqVLZaUEQB93LbC16dGHaM=",
    "pom": "sha256-S7hmAi5lZfKx5LvPIPZx1zTMOQqMOWU6WdYcDgF/nVQ="
   },
-  "dev/zacsweers/metro#compiler/1.4.5": {
-   "jar": "sha256-6UJG8POvH36LNNQjj1yVGHq/acuUC/ltI51Kcx67gk4=",
-   "module": "sha256-mhURgOoCSCWTwMPaybaR0QvW8dyv2s5ov3zduIx2Rrc=",
-   "pom": "sha256-2k1ROj+NTYu4xbbzVADs5jEUdltxBN16zxXDbM7NVa4="
+  "dev/zacsweers/metro#compiler/1.6.0": {
+   "jar": "sha256-IEUELE8efRyZBb8mmDKviE1WXY8yRo3dip/d8hjlSm0=",
+   "module": "sha256-WqOKIgh1xn644hQg4S3CEauA8dgVSrN6TAROvQnNKFg=",
+   "pom": "sha256-jK5H9H3jGGLYe98e3y5EOluLNXO/LwsC+BAz5i48vPE="
   },
-  "dev/zacsweers/metro#dev.zacsweers.metro.gradle.plugin/1.4.5": {
-   "pom": "sha256-d1wqhvhHv+ocOetsbOeW0RUTMwWkChWsE04Lph50mAg="
+  "dev/zacsweers/metro#dev.zacsweers.metro.gradle.plugin/1.6.0": {
+   "pom": "sha256-Z8SvlzBMZUCLk0nqIocNWSF5Otn2A75gz2/xAqfmric="
   },
-  "dev/zacsweers/metro#gradle-plugin/1.4.5": {
-   "jar": "sha256-l43mctWsS0AxmtuDkjYwTRVc65SfWtZcdlenKYaUAns=",
-   "module": "sha256-GyiQWVKCnNIrv2WuS+n2ZYr1QSjONerg7je0845KVqU=",
-   "pom": "sha256-wvmxD9OkynVMeKR94xSOZ0H1SCGgWxGV8pV9ZLNLjv4="
+  "dev/zacsweers/metro#gradle-plugin/1.6.0": {
+   "jar": "sha256-GrOYb6+TH5uXhhFpDW2GNSA6ljKzJVo/KO+VVSdtMEA=",
+   "module": "sha256-6d4ET1IzbDqBbrNGCPajL9ARs01ZXNnnSkT+TlyI6SA=",
+   "pom": "sha256-jQokNBAtgJASFZgzNUjK1oNLzFUi7wobA9GQX3F7iXM="
   },
-  "dev/zacsweers/metro#graph-viewer-jvm/1.4.5": {
-   "jar": "sha256-ZMDi4/IuCU+MWOLO70APDpdwCUlgIg7f4kUtfFD/XUU=",
-   "module": "sha256-NStZWzIFNX6PL4qUHIGkgsmOqMGEXLl9YpU3p9yRNhI=",
-   "pom": "sha256-57dRW6hMDUprH8C0N+fYvxkMbBw/H7RhB4MqvG7fa9I="
+  "dev/zacsweers/metro#graph-viewer-jvm/1.6.0": {
+   "jar": "sha256-iVXxSJXpKRyy/tDk3M+Nhn2X4p6afJvpuvI8N0WuAGE=",
+   "module": "sha256-B0h6feyosgMsCIHEuRG417IP9Hh5ZKHz7vqmsS8nbTE=",
+   "pom": "sha256-H3Vs0GbTOWME7DhnPRxKOULoNtuOT5IPLVIO3cUMagw="
   },
-  "dev/zacsweers/metro#graph-viewer/1.4.5": {
-   "module": "sha256-Mr5FIWN7Szb4hHgeCzigQGJ/Zu7jZfWhVLOw66SuFF8=",
-   "pom": "sha256-BEPd/ACaSmihFNy1YjQ55o2AMYV4ekMV8FkA4d24vuI="
+  "dev/zacsweers/metro#graph-viewer/1.6.0": {
+   "module": "sha256-RywbWDysvJr/YWkvanMdptnmR5V9Ti48CpJ04pJmKck=",
+   "pom": "sha256-5SwJbwd36ve1KeIhtA9r8WBEoxIMWbRgToyxSnpsruc="
   },
-  "dev/zacsweers/metro#graphs-jvm/1.4.5": {
-   "jar": "sha256-tbrvkA+xZvNZEsSoZRZbHm1YMhfetfU+hl9AAyNvatg=",
-   "module": "sha256-vuia91dQi3TJIk5kitcKvmV2tW8NlLuB6vJw7GGCm8Q=",
-   "pom": "sha256-gZ83wQY2gJ2cCE6F+z2evTZTuOSxZm1qVEeE7y+mWQc="
+  "dev/zacsweers/metro#graphs-jvm/1.6.0": {
+   "jar": "sha256-t1GPPY/ewpxE2W9CWBvSesOcNb4nv6rz5/GQ+7cosNI=",
+   "module": "sha256-dYNw1GeYG+dN0JuLBIQRqCsGWFsFtzUVha1sD4pqydA=",
+   "pom": "sha256-1qZB1atzj0x4ZyjntOnEeofjeGwXYHU70GbKTUiAy48="
   },
-  "dev/zacsweers/metro#graphs/1.4.5": {
-   "module": "sha256-NWtYLkdZWuWYhUIviO+m5iLdg7mTs/fCYtdNSWej9yM=",
-   "pom": "sha256-7WNgojzc8zfHa64OtUtBWEy3g1/gsq7WQcSS3XuaWpY="
+  "dev/zacsweers/metro#graphs/1.6.0": {
+   "module": "sha256-91reaygaGrTqG/uTRVCTSA1S+2zRRaUHDQhox/Tnr+E=",
+   "pom": "sha256-1NQF8aKLAiFBlKCenC/E7MdneDCrfX7Tm3Kak/iV84s="
   },
-  "dev/zacsweers/metro#metro-common/1.4.5": {
-   "jar": "sha256-uJaoQVpQao/2MkVl4ZeXlmrK2TXU0ymb1LAz9I7j4cY=",
-   "module": "sha256-qDGifrZrDO/0Qj7bkm9CPKRQM4W/msVtdGx9N7m/ocI=",
-   "pom": "sha256-b9lqzNIZMn2KstL5CPlgzer5/xAY8K+ek7zt/3cE94s="
+  "dev/zacsweers/metro#metro-common/1.6.0": {
+   "jar": "sha256-AMKrVua4I9JaA3t7RbdaurQlBtUtAMyRk3d4GlK41hU=",
+   "module": "sha256-Oh73nWH063OtjobgNGmwO1vYVSo/Qa+ZMtlUZ6eTcuI=",
+   "pom": "sha256-aYqJS/1nl5S0Q5XK59uWakmDXPwENJ++lcGk9UNGhS8="
   },
-  "dev/zacsweers/metro#runtime-jvm/1.4.5": {
-   "jar": "sha256-mri/WtyJk2745wYSMc+isDt5ayLPbi6wvyzHSGxC+80=",
-   "module": "sha256-h9gewE0c/oj0Hps7cepBfwTo7YmX4xvW55RCXe48NNY=",
-   "pom": "sha256-NRZ/Yen2cDYgwq5fbEq+tTr/IRykNvzFt4zqCw5l5xM="
+  "dev/zacsweers/metro#runtime-jvm/1.6.0": {
+   "jar": "sha256-Yf8oT8SvWQJZUggLJAQYclCwmZS5lo+BoSBwgV2Nn9U=",
+   "module": "sha256-CcdUP4gmM9fJ1czGc7fP2hb3QS1rE4tTzo6VbO/duhg=",
+   "pom": "sha256-yCwfiJDG+7EkZzLrdnMz0rrD1UBVFBvTYN7BE6CBil4="
   },
-  "dev/zacsweers/metro#runtime/1.4.5": {
-   "jar": "sha256-uSzfVzglHmsxST/qtLA2lB4fiBCgGPG5sTq2KAREBrU=",
-   "module": "sha256-mtHel7acFv+hq+5yrqTiqF7J3TagTOKJ6/8VXf9V1w8=",
-   "pom": "sha256-Khhq/1r/AYX5fVROk9zJw01vKFwz88dl41NTWKhSFGk="
+  "dev/zacsweers/metro#runtime/1.6.0": {
+   "jar": "sha256-xFc7rYPdVwRuVXvjkFn8TCVn6G2gWel5m31s86+h05E=",
+   "module": "sha256-TwAd8l/wJ76HZujok9Qgc9CBHEZHC5nrnE2Q9hHVDv8=",
+   "pom": "sha256-hFk7rZQPgigIxb6Wwv7OiXatO4Vec8RKeWLi4Pz/92E="
   },
   "io/coil-kt/coil3#coil-android/3.6.3": {
    "module": "sha256-qZ/f/TbNApW2GE9Rl6wBjjPzwx0diqA12QjurE9uNR0=",
@@ -2811,119 +2857,119 @@
    "module": "sha256-r47Cbzag83hN4HfkIUgh96EVS1RuFZEba3YZmzNqPIM=",
    "pom": "sha256-ybI+IQltbdj+K3ATr0SlejCwIm+xAtwvGWNF02vc+Ng="
   },
-  "io/ktor#ktor-client-core-jvm/3.6.0": {
-   "jar": "sha256-fcmjx2v0P2cugzGq0eywaGT2n0ZKsVF8JO2KOMhvgS8=",
-   "module": "sha256-6hn2X9eEEesDBZIVnuK9JCcMW8GYqmhuuABnL5YZB3g=",
-   "pom": "sha256-tdFO8HInNj20ARABVlVFuFH9XPJZtjUXdWINjG2wv2Y="
+  "io/ktor#ktor-client-core-jvm/3.6.1": {
+   "jar": "sha256-OiiLTXWlLTskYHZQZ8L8A1vNGP/KoKIpb0uZg80vBB8=",
+   "module": "sha256-Qk4vN0hocsnN8C06tFJCcTYnX+Tn3e6CuT1iVsBSAp4=",
+   "pom": "sha256-FP4WjBPHUc922dkj5CuDPY0yiwqQZ3tvD9GAVoskFNo="
   },
-  "io/ktor#ktor-client-core/3.6.0": {
-   "jar": "sha256-UMyt4eV02UZgNAe+cAuIuUqGX0cxHtgzdOeiTlf2elc=",
-   "module": "sha256-0qI3nsPfiQIuw8Q4FhENH8VZ1jV6pTMXSS1m2VNlj44=",
-   "pom": "sha256-4VXLLxrZC24jGKqKznGGAPia/xc1a7kExCdzcvg7Nso="
+  "io/ktor#ktor-client-core/3.6.1": {
+   "jar": "sha256-wPIKHFhKjCO91btK/OSaT/BhejcfHn8f3bJtIhm52r4=",
+   "module": "sha256-fA9jPIH07eDCR4OKCvQA0LKalrBjifXDokaCZUdisbI=",
+   "pom": "sha256-yJC5dAgtpN+kQPRUPLpTCVZs4spe2mLqwbll6GxPu4Y="
   },
   "io/ktor#ktor-events-jvm/3.4.3": {
    "jar": "sha256-DwShuDgBMaFOlwW/HcvJ3yMvEkFTP8W40avYMHR93KQ=",
    "module": "sha256-eeEIV/SWgUg1Pei+2HDfZqifPr8d6K4LaM9ff2T2+Gg=",
    "pom": "sha256-9UhK45rMTWxivK2R+LbzroYqxrxoaemh8s8bo+7jalA="
   },
-  "io/ktor#ktor-events-jvm/3.6.0": {
-   "jar": "sha256-05YvSkJEEC0e+LhLIUKf/Ca+NRK18flsYHJlyhzsXAs=",
-   "module": "sha256-r/Qp2SSQvt7j6gk5FBO0IO7qPfAeUtPzhUF9SxmCwO0=",
-   "pom": "sha256-8NKgRA+lMlSezEMyekrdLu3tUUsUzWJQzY7WX2nTrnk="
+  "io/ktor#ktor-events-jvm/3.6.1": {
+   "jar": "sha256-l1nQ453LhoJHnFMDYlGAuQuc/5TXClyveAgboz940VQ=",
+   "module": "sha256-/26Q6hPJBjaktCNVJX/QkEzC7ZMWrdHqiFmMMb9iamM=",
+   "pom": "sha256-ULrD0ME5tj2AGi7CZvUEmjO6DlYaVRUnIktB9OTPuDc="
   },
   "io/ktor#ktor-events/3.4.3": {
    "module": "sha256-iFOMVNRUJlYsI/dtPg0Xh5dQu2dJla0gERa4UrAIhdU=",
    "pom": "sha256-AMiqw04HLRxxjWn5e7Xaejg0YvaNiOoMHFp+3kd95+k="
   },
-  "io/ktor#ktor-events/3.6.0": {
+  "io/ktor#ktor-events/3.6.1": {
    "jar": "sha256-y2t/GV/ZyDsXJxL7E2i7me5gHCM66+/7nt8XK2oQKkA=",
-   "module": "sha256-6tOLuZiwqO/X8aNt1xeF6Quo7Rz30sNcEVEuOcggoSA=",
-   "pom": "sha256-2pmoEJEbbVQ3qd84B9t/hpbXserTkJtQMZgOfzcPwc0="
+   "module": "sha256-WG8T2/27U6R1mLUKxL2DDX5ET1NXwHbGYBEoYRiGhr0=",
+   "pom": "sha256-wBlg5WcaYRFRHoV+ckbUxwrLEP+qFl3eSy1UUTmVpag="
   },
   "io/ktor#ktor-http-cio-jvm/3.4.3": {
    "jar": "sha256-8ElYQSa29Nouk9fUMzYpYxLiqI1dUmPx0dJPG41m/zo=",
    "module": "sha256-ySfYy+G12KCFyJRlS4rLwJoHkn0cGhxjW1VtN+NBTFQ=",
    "pom": "sha256-JZ9NsLXMSaR1c0v3hIehFaGS6S/AmJHhHhlhqmiaDwM="
   },
-  "io/ktor#ktor-http-cio-jvm/3.6.0": {
-   "jar": "sha256-TKvoPLNn4KgH+Eny1DE7neVjz/zsDSYoRKeD1RpHc40=",
-   "module": "sha256-ZBrgsYjxZJnJQh29JCJd5mrTK8XZUPqrhXvRVAe+/Hc=",
-   "pom": "sha256-YW25swlvmctXkOl2CtTWZX2YkFJxYM38yx6sgrXEWy4="
+  "io/ktor#ktor-http-cio-jvm/3.6.1": {
+   "jar": "sha256-zvLE9pOT7qOTe/Pe7KRiKgSJUbdvOPaZ6h1wbvX107c=",
+   "module": "sha256-seRdtpYrNvtf8TwOzCed/LNAX8f5DwxqxiRfc5Fhw6M=",
+   "pom": "sha256-y39hU9G48iN1OUlxntxofbw/iTufCf4cGCGB8OdaMsQ="
   },
   "io/ktor#ktor-http-cio/3.4.3": {
    "module": "sha256-bJGF/f35izzYbLpwez4NoUr7ihTePe20hccafwPMyuU=",
    "pom": "sha256-62gfWQOGEvNs8oXWt6bpyuWDBCTwrPmaAWUUu8nYjp8="
   },
-  "io/ktor#ktor-http-cio/3.6.0": {
-   "jar": "sha256-Nln+vYEghtF8QN3chYifHY18Nx6bjPqOFsZfPJfVZQ8=",
-   "module": "sha256-y0fGq7js7y6z8gZNmFYHOQjMfBO38fSYFGBV16c8ZOo=",
-   "pom": "sha256-TGV4ALzCILP0I5LOhY599dqSRfbuoADHJnqExHR/8Ww="
+  "io/ktor#ktor-http-cio/3.6.1": {
+   "jar": "sha256-7Ee9uaYQiijB2WXmtlanV8vZUzY2N5NnfRYh7oXyNiU=",
+   "module": "sha256-KEnU3OnUn55dwaKMIp4rkjKOa3hR9JIERNt6KXA3McY=",
+   "pom": "sha256-EG7qoqp7OOlJNKS9D8qI/uTr5TjoH9D/y5s6OjnEQcs="
   },
   "io/ktor#ktor-http-jvm/3.4.3": {
    "jar": "sha256-sxNMLGxJvMl0ekJCeNByPtuiSiU7NkUOq8x/pWLirak=",
    "module": "sha256-gq5sIoutescyEwStMduZdvPP0zOPOazWtPNIKEAkvpo=",
    "pom": "sha256-wdL9ezT+PT/mFSZXkZJvIBeAwfUHJk1uodKk3AHdmsU="
   },
-  "io/ktor#ktor-http-jvm/3.6.0": {
-   "jar": "sha256-KhTLFgQ2sTTBB5Nyeu7TBVrnAU/xcMef+82Qsm3ZDeI=",
-   "module": "sha256-hYeosEhOMMa8BbQp62GFxrkh2kuYcQBNYWlWKQ7OdTA=",
-   "pom": "sha256-yK2wycb4uDVjxQm96F8OVTvpwpkWR5wN69LxtTs7pQs="
+  "io/ktor#ktor-http-jvm/3.6.1": {
+   "jar": "sha256-d7zS+SvpwibCQ0vNoEyV7cXUB/w9Gzd0pkAbjZW39nE=",
+   "module": "sha256-X+Pni671qrqYU7PjSpY6hPEo71nyQxaPcv5/MSIRsqs=",
+   "pom": "sha256-sxEJFutFiFR6hyHAO58LusmbZ8jCQOnaLAG9NM4McK8="
   },
   "io/ktor#ktor-http/3.4.3": {
    "module": "sha256-N0VSChyPVCRmCovRJ34JlqH/Ehp1aVJmqR7PEti5/iM=",
    "pom": "sha256-TRz1iMxd+vLlf1+yrnMjxA3pY22q2/5lLofqmPW8VkM="
   },
-  "io/ktor#ktor-http/3.6.0": {
+  "io/ktor#ktor-http/3.6.1": {
    "jar": "sha256-3IzYSwpZLvYJwJzWUjUWxMbSxqbySVTMKkHt0Xjd4Dc=",
-   "module": "sha256-ldziJMBreLbVjtrzSfxJAaTiQnVmueg/S0LbcaF5cf8=",
-   "pom": "sha256-wV6O4Ahi4Nc3M30pMFMCRw+ZyQC5EvxtpmLeF/Hi6yk="
+   "module": "sha256-VIXVjYM4qTU1rS2SZIOBqtb9cJz8Cplk8Ar4NoRqOw0=",
+   "pom": "sha256-I3zFrz1HGm4i7p7IHeIB+HTfa1OmlFGMDKix/gQoZ+I="
   },
   "io/ktor#ktor-io-jvm/3.4.3": {
    "jar": "sha256-RdpGKS4cKwWAxIfrp2fX28tQRg3y1uiTf0PoddkrRN8=",
    "module": "sha256-nc98up0ZHkVwxE1EP5TWCyhJiIkc40feWWBXocNsppE=",
    "pom": "sha256-LtT6ft1CHFIGV2/wlOXwHodDjonSYqVOZZmSMlKGCWk="
   },
-  "io/ktor#ktor-io-jvm/3.6.0": {
-   "jar": "sha256-dCatF1mDNGBQfucGXxcIVBDcezIIGh2u6Mkc9vQOJXw=",
-   "module": "sha256-TWHr+VLuthUAxMEuEqXyKMWM6z0cD3q/OjHFBk24aMg=",
-   "pom": "sha256-Wz6P+zwhuyomzLbIexbjDKEeiGgA4kM9IhDVU5MS13U="
+  "io/ktor#ktor-io-jvm/3.6.1": {
+   "jar": "sha256-lJNNlrN8OPF919+q+cUM2cAlW+pa5g/UzSR2g4vVJdg=",
+   "module": "sha256-NUUy4xM4TA98YFpRHMrbeq8zmz/J3322eCjNDzlUtU0=",
+   "pom": "sha256-jI7UFuxFMDepXtizJLi0TXJoxkWv61jN4elulqPa8NY="
   },
   "io/ktor#ktor-io/3.4.3": {
    "module": "sha256-//2lHn3hMeIpcl+0IVMSi++p5rkRNAmxD4gZ0ehhdi0=",
    "pom": "sha256-vqyeo/zmS0cuMVI2afPLIX0xnqs8qd5LHq26ZBZV1Jo="
   },
-  "io/ktor#ktor-io/3.6.0": {
-   "jar": "sha256-MqdQ7TRqH0SXqidpbmjKRet9KUw8q6CPMI13/jErM5U=",
-   "module": "sha256-DtHquU0NkqvbxIW6IkDuiN55VFivPIEjH4otHuiBLsk=",
-   "pom": "sha256-QZTAodMp5NT4/TATas1s1ese8Qt8aUrdYq27a667zAU="
+  "io/ktor#ktor-io/3.6.1": {
+   "jar": "sha256-tZh0dDMyb8Ztzbusy3MJgU61ruqaTDGUEatkU8niEvg=",
+   "module": "sha256-fvTgF+GcK/8X2svOaVWd4llq5whO/9yUadiNMK81wlU=",
+   "pom": "sha256-SUfmkzVkbocH3Rctu/D7Lix/DkaEZBSAHKLBt2n8Pxo="
   },
   "io/ktor#ktor-network-jvm/3.4.3": {
    "jar": "sha256-pro+Kta7OKI7CPCO3DLjpgBArZUsbDqeCIctXZbdi0U=",
    "module": "sha256-3wYcaZ9FR9LhGCepP0+I/lEfDK6/hXNOAU32gIkiqKA=",
    "pom": "sha256-T8kNVYjgG5tXc+5MG6C9r80a1mLksHtXWLBMTR38FZU="
   },
-  "io/ktor#ktor-network-jvm/3.6.0": {
-   "jar": "sha256-dGp1EUbWGGX1HW3Vaxjj4Ppos2WHVh7hI/985zDYxZA=",
-   "module": "sha256-5+lnPIRuOAZm8eHBb+DnI9gda01BBILka+ksCqx3E/I=",
-   "pom": "sha256-nvyfr3K7WXnKVSoBEbvr3pOzZfHo1yMMdrCZm1VI+aQ="
+  "io/ktor#ktor-network-jvm/3.6.1": {
+   "jar": "sha256-PRyNugfi2JOQFf24Q24tKPPHRl5Xirk4+f9ny6Wk9TU=",
+   "module": "sha256-ViF/3b4JaVnvvbZz4jcUqGFp3sM3CSwu/bWFkIUGzlY=",
+   "pom": "sha256-7PFpD+gqAy99nnm/LGoEvkIQwMO8ik9ijbr7NvPWs14="
   },
   "io/ktor#ktor-network/3.4.3": {
    "module": "sha256-Mo0KmmgMefqIDSvcGGBNuOB3U2sT/lb2KM/ILbRWAxw=",
    "pom": "sha256-9HGimig98gDhJT/vCsw+yOMPGtSyFLFvWnQJy6zzZko="
   },
-  "io/ktor#ktor-network/3.6.0": {
-   "module": "sha256-1Hbx5Zd4/TNYSRc9sy2QJ+qvOJPoXNsNh/WwYF3hJpo=",
-   "pom": "sha256-7CfyNTYgzsYkszhtYS9YHdP0yZ3p0jC9tsbolNz8+pY="
+  "io/ktor#ktor-network/3.6.1": {
+   "module": "sha256-3E0BEsdRgZ+om1nDzywoudVhblWaLan5HYGH8kW/k9k=",
+   "pom": "sha256-58GHPyLKl+08C9FDZ0VocVfaKSq/aKVF3gj96dFFiCc="
   },
   "io/ktor#ktor-serialization-jvm/3.4.3": {
    "jar": "sha256-WH37qUYnL2W0El/QpoJCxC2E3jn/wrguN7q/N+QtaRk=",
    "module": "sha256-1tWshNysj1H91xB5cm0Wec8XSUxIF9VEfmY68pGgIMU=",
    "pom": "sha256-23rkKbgpGlRXi4djqD0LJItBM64l6HjibDUGIHbluCo="
   },
-  "io/ktor#ktor-serialization-jvm/3.6.0": {
-   "jar": "sha256-1n9Gz2T4yXouFNTVwMGkvjFci8EovMWDcMBxY2PCWNs=",
-   "module": "sha256-G2L1VqjjrwAlYauPo3GBOf6HuqU+t94yPWShJWBjMe8=",
-   "pom": "sha256-J6YoU9d4/MAtM+zmHhKzfNuwrqZZZ7IPZSpHTKD9gMs="
+  "io/ktor#ktor-serialization-jvm/3.6.1": {
+   "jar": "sha256-xFPqXFNFbBCwzKTIZHcZCIUELP2SxoWWvTbjSDLaTlc=",
+   "module": "sha256-Kd6mfgB+FOwIi33tKXxc1T3pEJ36O+qAZDCbanHVvrw=",
+   "pom": "sha256-yKgEu4gOdHKuYZRkBDnL7t3Ya+ckWH+awvU/tUtkbu4="
   },
   "io/ktor#ktor-serialization-kotlinx-json-jvm/3.4.3": {
    "jar": "sha256-MoonKE5M3A0VVCFrfkrPhZ/jsM/UIcwgdcQ8E+PHYSc=",
@@ -2947,10 +2993,10 @@
    "module": "sha256-T+4wl1yw6S4NYqMkioF0sfB7uI62DF1laKNRJedWCPs=",
    "pom": "sha256-4upPJ0roD+p5VYJDWkOJ1cmH15Uanb5aYJsUMWrmFGw="
   },
-  "io/ktor#ktor-serialization/3.6.0": {
+  "io/ktor#ktor-serialization/3.6.1": {
    "jar": "sha256-/SrvFQlzPKSOhMeVPMdy52gWhCiVyTc6ctQqzPbBDlY=",
-   "module": "sha256-1Q3ElMVhGi6yG6Fgm0vo0S1V7ZNO03yrVzgtrHnNbNU=",
-   "pom": "sha256-LI/AnyrwxtIBa6Q99o7Ziz6kXIz16tl3AU6UWib2jRo="
+   "module": "sha256-VDRe67xtgG7IBsOV1uihbx9eK2rB7i362Cqedspi7pw=",
+   "pom": "sha256-llIILv4MKrLBt1boghVMiPSPI/3aCHc+1B+s44S4fPc="
   },
   "io/ktor#ktor-server-content-negotiation-jvm/3.4.3": {
    "jar": "sha256-oEuI4lcu/C5+85bZ3kpDzwdeBt6iXhk7mS4SR4tCHBw=",
@@ -2993,76 +3039,76 @@
    "module": "sha256-GAzZFl4HYVhbtTmjRTR9zKw8hqE8dMRnL0ytITfoGsw=",
    "pom": "sha256-clI40vwgtKittZB6vTOQcUa2LJJG3UFp8Tp4pikskaA="
   },
-  "io/ktor#ktor-sse-jvm/3.6.0": {
-   "jar": "sha256-n8tQdLdNFLnxis5O6azWJjF2rgG06OXI9ytqqXjCeeo=",
-   "module": "sha256-tNwrJ0u2nGKpDheD73eAszSl9Krk2lZ4JXEEu5RBRjI=",
-   "pom": "sha256-q9G0oUeyntgtc0pnjTwI1nItLWYLRLDphKzKBTqjB04="
+  "io/ktor#ktor-sse-jvm/3.6.1": {
+   "jar": "sha256-Nl9U2VcIHeOnxNF5N6ns4nrYzDFArjWl6BWeoBlQhEU=",
+   "module": "sha256-/0/cLgJ10Jt6ZUj1mCtSl3M5jFd0gpmpf7dWP/WEDmA=",
+   "pom": "sha256-VAzmqYysfCDt+LDO7I9gq+Iv2vU+H5iyy80mphxf6qU="
   },
   "io/ktor#ktor-sse/3.4.3": {
    "module": "sha256-44dTyTiU/6SGb2ftjhDjd9xwCdJPdsJ3aIsu6dEsTMs=",
    "pom": "sha256-iZfzk4e1n8qxvvFcfuQ7eymDJOs5U+MXOfDJ7hDDn4Q="
   },
-  "io/ktor#ktor-sse/3.6.0": {
+  "io/ktor#ktor-sse/3.6.1": {
    "jar": "sha256-H0g43bfVfoS905E69LQGJ2Yqvbyi+6iSG4Z/GmLQv10=",
-   "module": "sha256-IcuEW/fqYobV54d/EC3x3YXAt/cxDf8zoZoWHiyoACU=",
-   "pom": "sha256-i2KFpV7Cj07Tat90i0+3iuXf6MN+deMAIh3r8epraFg="
+   "module": "sha256-xuajgMdVuM+689Wbm/gA312N9Y/6P4lPGI2WU4aVJtA=",
+   "pom": "sha256-U1YkrPy3MQ0t5xtNHrxzxXXUhlLFJVQqrNc6AMBkM2E="
   },
   "io/ktor#ktor-utils-jvm/3.4.3": {
    "jar": "sha256-5Iuc5Rhw9BDHq1wEDI5tAmlIJ+v9/ForhPCGrQSbtWE=",
    "module": "sha256-OxfQWvPm0mTnYqh9wor5ipRcvXIJtqbu0/KrXIH5Xx4=",
    "pom": "sha256-M0ozEdk/iJ0R9D4Mt5/jq8TZjaYVTTt/z7oXbbmDS6w="
   },
-  "io/ktor#ktor-utils-jvm/3.6.0": {
-   "jar": "sha256-BWmOI8BTnHBCZ2qYVX4zWOd+Ge+p+k/CFF8grYchrvw=",
-   "module": "sha256-YP9L30fCBWwqToc27R7ANIxkuXumpOnIrUQpSQjLgzA=",
-   "pom": "sha256-OSLeZ0akYniPo+3Pc5LxPCXcXBg3dy3/iGnP0QIUsGc="
+  "io/ktor#ktor-utils-jvm/3.6.1": {
+   "jar": "sha256-DfIo9NE0+s1JIYpaMJ+yChb/U3WdvN9ScUtxKVcr6vw=",
+   "module": "sha256-1IfxQnmntHVDf1rwm78P3JuRfCS0npK3MUbr4bOYcL4=",
+   "pom": "sha256-6onk7/P6rk2D5H1NPwuQl/mzQ5jUJS0tK2OcRG6O2wo="
   },
   "io/ktor#ktor-utils/3.4.3": {
    "module": "sha256-NRoL9TGXRIj0tH82hNfiMJK4+epGwWDw7TCl89NQgQE=",
    "pom": "sha256-nKnA3GjHIk2iLx4uM7LvPmXLBOtL8SaJwZcLX3JIzbs="
   },
-  "io/ktor#ktor-utils/3.6.0": {
+  "io/ktor#ktor-utils/3.6.1": {
    "jar": "sha256-WsqTKocrc1tK83rPx0t5kyynO5Ic72YXrSgAHa77c6U=",
-   "module": "sha256-EY4KzWPWL1+osrE8OKog/4gLzMP50Let7Sv0kH0uv/o=",
-   "pom": "sha256-wmHKMgGpnz00tP7o2hOT38tPMs91CIx0Qh4T6v/YVEk="
+   "module": "sha256-HiTEbG7XCJL2wsUDKWGAWWqalGc8FExHV8wl5M3UqKA=",
+   "pom": "sha256-Y34x9KBJlmcEscgqS/fSXrrGBlLc8OPbp630Xc0muWY="
   },
   "io/ktor#ktor-websocket-serialization-jvm/3.4.3": {
    "jar": "sha256-2ZmnuQs9mtLvDRF8Ss5isQvXrBNFzRxqdoCkP/++DtA=",
    "module": "sha256-aA7NoHNJxf+3FzVwVRd7fehIpu690bXIhvlzzzpwgDg=",
    "pom": "sha256-uFOTESsUbe6LlrdxuoyiCjY9bmtO8W5T1ZP1bgXPcnU="
   },
-  "io/ktor#ktor-websocket-serialization-jvm/3.6.0": {
-   "jar": "sha256-yH/jcMF4aNyMEBlHRSv4qGIjY89Ng6NCM0Zmu0b+Yns=",
-   "module": "sha256-JoBIiQWG93S6ApI5Pe2WsjrJ5EOVOfA+s11PDwCOgDw=",
-   "pom": "sha256-anGj61IRVOPs5J+aIuWu8CeMUJAJeaJBL4C/MQxMC7Y="
+  "io/ktor#ktor-websocket-serialization-jvm/3.6.1": {
+   "jar": "sha256-2N0y7XIM1vlA7133Sp8IGkLGxTfmsKN2K8efaHMNho4=",
+   "module": "sha256-b6KrMpDy7AP/w28R0nKLyG7Uc9tlHAxtu51EHjIbmMM=",
+   "pom": "sha256-s7mSp/jvTZqBzx2fNUD8oRFNQVuFXqo4t3xIRCQnolM="
   },
   "io/ktor#ktor-websocket-serialization/3.4.3": {
    "module": "sha256-13WjyEC6DDt9WOtQZ33kG0OtZbBsrVlBAhF+XlxRXZc=",
    "pom": "sha256-QSPdZhKyV50uomw1TwhNJyxDkZw0ansWvUNedYK4hNA="
   },
-  "io/ktor#ktor-websocket-serialization/3.6.0": {
+  "io/ktor#ktor-websocket-serialization/3.6.1": {
    "jar": "sha256-t0VVWddBP5wLMIiSCfgkQBokNNj1zF6grTiLSFQ7dTs=",
-   "module": "sha256-VKQ0Y/aVGDQFq/ylHpwguyEgD0kKk3RZXL1otfb9sbA=",
-   "pom": "sha256-BY6NVt9XTcdkN77o1/xfATLbw5dY5P4pfwbMdfyL3Os="
+   "module": "sha256-L/nQV/rmL/72WIU1ZwqJ2CQ7Mb+WImTyIat/A9iVNDw=",
+   "pom": "sha256-TqKcg9YTXSSRhOnryUySJ/b9iHMNFVvsxWbLF71pZsI="
   },
   "io/ktor#ktor-websockets-jvm/3.4.3": {
    "jar": "sha256-7S+/uB0wKc8FpirHttRbOKhzoC+O5gsErmU0btUpnuQ=",
    "module": "sha256-eXohs+3Xxgs6GiMKYbEfkoEAJVD9LwCnmB73XUblJkc=",
    "pom": "sha256-k2UZSibMt2zh5QG+UngqZRULt0XdzUibgcFHwL6r44U="
   },
-  "io/ktor#ktor-websockets-jvm/3.6.0": {
-   "jar": "sha256-Pvi11UTcf5vQQaJFu4wv9mR9D9HhEaZbe+VJd0dqVGQ=",
-   "module": "sha256-hkYQGw/Oz5WcXp4uHL0ogsikmkrEOhCZgCnoY99hn9U=",
-   "pom": "sha256-YYl04z1dlRNz1AGMymJajtrs7NIzZ8sG+5eRz+N75oM="
+  "io/ktor#ktor-websockets-jvm/3.6.1": {
+   "jar": "sha256-WKO4h9PyIL/PHmQFOGQJ28jszFBy/5ux51xwz2OI+y0=",
+   "module": "sha256-GI6muRSIwG6sCxVYR1kRa+feCoKKwDKCGM9mIADUXBA=",
+   "pom": "sha256-2vSIzh2NWYl8KsS2SV5tBlsiFJgMclw08ir+nBXoR/I="
   },
   "io/ktor#ktor-websockets/3.4.3": {
    "module": "sha256-xTwREBNT5YY31k9EevyRPGVUHbgDOeB+q7PeWiGD8BI=",
    "pom": "sha256-UWoi9aLNpSqE9e4WFcfKtvKABy9GqYNY5bRjS2zh/mQ="
   },
-  "io/ktor#ktor-websockets/3.6.0": {
+  "io/ktor#ktor-websockets/3.6.1": {
    "jar": "sha256-5jkUCw2w0A0n9kN/6LQ4dDAztCTkOhqb5h+RZDyfEtA=",
-   "module": "sha256-zVTcgJ+EeXS6m8ywmEjIHvcdA8n+tjaa6XTAnX0uKxE=",
-   "pom": "sha256-R7xJ3MHXpqJZTlSSstvvQplgpkS2rnI3fFQVRB5ASuI="
+   "module": "sha256-PQE3bjJLXSj527HVkm4AiwIhKg1Uxo/DKSqjUCAsNoo=",
+   "pom": "sha256-zn0+95yKc76QMol2q5jZAPFa4fPdbqHskE0WZIPeqek="
   },
   "io/modelcontextprotocol#kotlin-sdk-core-jvm/0.13.0": {
    "jar": "sha256-hT1iH4gmbDHtIcN0OvzVSR3dKjS5tabAixixpuoSXls=",
@@ -3082,8 +3128,8 @@
    "module": "sha256-2auRGosY8R3/V+OqjgpuPeli7tFcnQvsOwc2yagHmvI=",
    "pom": "sha256-YwAYy6jHAcr8goiZ7JrLLcBEVGB0NHUO2b4hUknx2Zg="
   },
-  "io/netty#netty-bom/4.2.17.Final": {
-   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
+  "io/netty#netty-bom/4.2.19.Final": {
+   "pom": "sha256-eM1BXc/c1VDXgcZMmgO3Psc9w0ymX7nlZ7a4Tk3+QaM="
   },
   "jakarta/activation#jakarta.activation-api/1.2.1": {
    "jar": "sha256-iwoPUvqLBcVDGSGgY+2GbvqkHa3y46fuPhlh8rDZZFs=",
@@ -3229,6 +3275,10 @@
    "jar": "sha256-gI+zFm8+Z9rZgRwzECmrFoEkL9Urc1vD8z8oEWf8xy4=",
    "pom": "sha256-utAkGAobRpy9lOXy2xKEG8rFRD2VRWB/Zzz95nfB2HI="
   },
+  "org/bouncycastle#bc-jdk18on-bom/1.80.2": {
+   "module": "sha256-3WUvejFB3YrYFAauXvyevrR8mcCrE2kx0c0Ie8zYBHQ=",
+   "pom": "sha256-X1nMUbIdkt3AjMk7SImD6kPdIR/o2VAzXvMbzdexW0c="
+  },
   "org/bouncycastle#bcpkix-jdk18on/1.80.2": {
    "jar": "sha256-1DusrLVX5+ndbgPwPKViEyFKZGzuWE4sZXsOCw20o/U=",
    "pom": "sha256-KyXM81mWZJeDvHjCn0d44UDjP3zvOWXD3KwNtUFHQ0A="
@@ -4452,10 +4502,6 @@
    "module": "sha256-Pokf5ja1UQgZIQD884saObzRwlM+I8Ri/AdkTur8sg8=",
    "pom": "sha256-aIt5ABn0F87APmldZWexc7o7skGJVBZi8U/2ZEG1Pas="
   },
-  "org/jetbrains/kotlinx#atomicfu/0.27.0": {
-   "module": "sha256-umecB1fjmeaKmfl9c4QosvtwB3F93/Dx3uuoYrr0RpA=",
-   "pom": "sha256-e3Fbn9t9MTr8hRjV/Kv0LrSfzNbNf/RHNqEF6AmUBdg="
-  },
   "org/jetbrains/kotlinx#atomicfu/0.28.0": {
    "jar": "sha256-09oifhoGwZVcEQFM3vpZlpqwygUHqB6ooP0Fq2xNvJw=",
    "module": "sha256-U1VoySkaPadwXEtAU16s7fhrJI31cKxSZpyQfUu4VYs=",
@@ -4626,6 +4672,9 @@
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.11.0": {
    "pom": "sha256-O+IhttqG3NpRysbEskBLielasJzI0GoFaJvi7zZzXew="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.13.0": {
+   "pom": "sha256-T45VujEvPqk3I+Izej8sOy0npm5xXSJfoe1VIPLwvtA="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.7.3": {
    "pom": "sha256-QiakkcW1nOkJ9ztlqpiUQZHI3Kw4JWN8a+EGnmtYmkY="
   },
@@ -4640,6 +4689,11 @@
    "module": "sha256-2L7m6KUdfBab1gYKu8ay1Oe8QZomXNcF1HgkuD8b0LY=",
    "pom": "sha256-gwOThZdv3ElCQfRXJVihNueyERbXJ5sm2vM1R4v6y1c="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.13.0": {
+   "jar": "sha256-2y65j1haQIlwznJq+d+6zL3+XfSYzNnbqZGNIIl0MC0=",
+   "module": "sha256-JliXa4dAjyHuAXu5n7v69ipp/JSjQPyS3jKr0ICX6HI=",
+   "pom": "sha256-IUXtynpQZznkFmIqh+iGSZrH7gKvkTOCloZD5KR74Fk="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.7.3": {
    "jar": "sha256-8K3eRYZBREdThc9Kp+C3/rJ/Yfz5RyZl7ZjMlxsGses=",
    "module": "sha256-c7tMAnk/h8Ke9kvqS6AlgHb01Mlj/NpjPRJI7yS0tO8=",
@@ -4651,10 +4705,14 @@
    "pom": "sha256-RGZV6NQ4KL+7OHzp0VGpNxowkrSLkJ6AYGtT/FiXnig="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-core/1.11.0": {
-   "jar": "sha256-Xw0W3F0IA7c+FLupBFUHVl0vp7AYbQ3DgkqUA6Bx0Hs=",
    "module": "sha256-TgEUBvLCKFpam6jDtkcawWj26Cr4KxqTtxoHMdJwNk4=",
    "pom": "sha256-MTN3P7z5gip/Ol6FqxmUHme9KJv1/DGC2dtNHKuG6yI="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.13.0": {
+   "jar": "sha256-5NSyQxji3W1v/4vyqS6TJwI3Q41sqX0TVCzBv9HrejQ=",
+   "module": "sha256-JYWSVZbRWWcvp9d7fy3dshhOtoFLoKUJ3qsJCe4FSeo=",
+   "pom": "sha256-Gsv4qztDGLAgQCBCX5PoydVTzdBw9Rdc2PfSan5sGHg="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-core/1.7.3": {
    "jar": "sha256-SFBoLg5ZdoYmlTMNhOuGmfHcXVCEn2JSY5lcyIvG83s=",
    "module": "sha256-OdCabgLfKzJVhECmTGKPnGBfroxPYJAyF5gzTIIXfmQ=",
@@ -4686,10 +4744,10 @@
    "module": "sha256-RM5rdW+TyQrD2nPzXtCrA29Dtz9X81Y8ysnhUvQRJy0=",
    "pom": "sha256-3G/845DzKNm8p0CmO5EJKv0J9Ec6HyqA131ks8W1BdM="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.7.3": {
-   "jar": "sha256-sekThJntjSA3Xt2j8rHJXzEDoljv9q+e3F6gcQDyspw=",
-   "module": "sha256-D/cOITHypldYIvdhHAXig8SuCBczA/QQSUy0Eom9PvY=",
-   "pom": "sha256-0zRdKAgXvgfpwnrNYHPUleF73/VxxHADTglmQgeGp90="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.13.0": {
+   "jar": "sha256-OJsN2bS5UtuInBYKJHixy+VGgIBPUxV1YQg4nb6d8lE=",
+   "module": "sha256-M68FlUDXiDfqS3jnyR9oC36o07NsldBaw0cH9axeoSo=",
+   "pom": "sha256-y3aeXFdyeYbL4wBCujSW3qJKEg5hkJ5D3qnV+JK7WQ4="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.8.1": {
    "jar": "sha256-h2nlZHVX43AJGcMtUI9cXa1TxdgjTNEIRjVPvP8UqiQ=",
@@ -4697,14 +4755,13 @@
    "pom": "sha256-1mXWtB/gWPZmpvOGrS5JzBAe+P0u7+/vy8ER6R7oJDY="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.11.0": {
-   "jar": "sha256-V3iMNxB/VfqYDvNsFX5w7O9XMVinYng7/TDtSCRBnoA=",
    "module": "sha256-kxa2Th0N4KjHQTS0YJFtz20Z5ieUG0xO62PgfpBxEa8=",
    "pom": "sha256-K9jF550v7oGDpF7YaQJOHXRXGTaWCxgSXWA7Bxj1NuM="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.7.3": {
-   "jar": "sha256-qpP6PJY5LLE5WTE0Qw3C1RNn9Z1VPl43R+vYAHsmPxs=",
-   "module": "sha256-HPAiijWIcx1rrzvLvbCKMiUB9wQg1Q4pKrUB5V2Mz08=",
-   "pom": "sha256-BaiftqSvoKHUB51YgsrTSaF/4IqYv5a30A0GplUh3H0="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.13.0": {
+   "jar": "sha256-tAoNiTu1u667xX8gJmzXSVH84Ii4rSHB6Bm0GXMRmn0=",
+   "module": "sha256-tWPfhhkGCmSACoUkfL4jYwceblOF0UVgQ5Qy6WcRfnY=",
+   "pom": "sha256-I7QmA32j/xhYh1uGGctktePif5yK9bxITEJYlp2aeqQ="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.8.1": {
    "module": "sha256-f33wBUM932BPUqq9avsh65YJMZfLS90Hk8SEydPEtnU=",
@@ -4747,9 +4804,9 @@
    "module": "sha256-yQ1wmadSo8btP2mbGZrpd8niKrrlgbfBpcRDcpMXX3U=",
    "pom": "sha256-SLvV34G10o2rVs0WYRPu9hZavhrC2P6iE8KN+26SDKw="
   },
-  "org/jsoup#jsoup/1.23.2": {
-   "jar": "sha256-6djIVoVmgEJ/CW0VbwKkFCiZhckwmY/LUZzlvjm0IAM=",
-   "pom": "sha256-P/KL6v1ITpw0XgdJ1pfSqjHyms5UtdTaToN15tj+GAI="
+  "org/jsoup#jsoup/1.24.1": {
+   "jar": "sha256-+ru0qvf7U0Cu0GE4JuzREEJ5mddl2OA2fO3eKVDXCXw=",
+   "pom": "sha256-OH8B4ariVaMP7K4bg3fsWKnjvcYACL/pNBNxAaTJUiU="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -4890,22 +4947,22 @@
   }
  },
  "https://www.jitpack.io/com/github/beeper": {
-  "matrix-messageformat-compose#messageformat-android/cdcb822431691abccad09c58ef8c253b1208375b": {
-   "module": "sha256-qwwv62/KvGzOJhNXpt7MY+y4s4JzbXlckDUVKUbz3YQ=",
-   "pom": "sha256-CiRlw2CAu//j0NWumIzJmM3EuKBaMDNWyXltmyXdWWM="
+  "matrix-messageformat-compose#messageformat-android/e456ae11238598a5bb72642b7f91f5e2057954de": {
+   "module": "sha256-kncPibt40WbRdBQLcuug3i6Ah5lb0b5FequzeYwh924=",
+   "pom": "sha256-pDEMyntDV5ElMXwjYEUFiZ8wZNgkVQyoguDLpE+Zmvw="
   },
-  "matrix-messageformat-compose#messageformat-jvm/cdcb822431691abccad09c58ef8c253b1208375b": {
-   "jar": "sha256-7NXgjaMomedo0uhuQ0+m5EMh+K15fTp78FctUtT3Qk0=",
-   "module": "sha256-BimBQbFzKmiQKLfxHAUe+H28c4hAtFRG2CtH7dmEa2w=",
-   "pom": "sha256-yXLJnt0sweu73SlH6et3rli+woPZ4W2/413SIOSgKug="
+  "matrix-messageformat-compose#messageformat-jvm/e456ae11238598a5bb72642b7f91f5e2057954de": {
+   "jar": "sha256-hGXPZejsYG5VooOjkztP9YX0DGzKLnOyulwfJNVDf4g=",
+   "module": "sha256-mZcSAYr9uUY3HbCqWHY0FBtP7NRb+7XH7iWK0IqxqVI=",
+   "pom": "sha256-ZphNT6UFuwLk0lfIewTYxVd+bKyvwWp3speH6drTEXA="
   },
-  "matrix-messageformat-compose#messageformat/cdcb822431691abccad09c58ef8c253b1208375b": {
+  "matrix-messageformat-compose#messageformat/e456ae11238598a5bb72642b7f91f5e2057954de": {
    "jar": "sha256-swtSuuU+MpS8OiDuKQqxIvX8j/5M1+maux3D93XE8j0=",
-   "module": "sha256-q/vfB6Hmu6d/fPFBgKaj4CLPGVHQjVWoKLpcVRoiKfw=",
-   "pom": "sha256-+mnGh9wtaoOJel8RVKfVd6evVuNvUlo/hO82ZHxs4uo="
+   "module": "sha256-YhqBw1Gap5X1mijZ4NUVR/pzpUIO52lS+YRt2W9+uMc=",
+   "pom": "sha256-OvUHovo59WMZiqgf6qIonqcHCK0Dtgq43awH6y0MRP0="
   },
-  "matrix-messageformat-compose/messageformat-android/cdcb822431691abccad09c58ef8c253b1208375b/messageformat-android-cdcb822431691abccad09c58ef8c253b1208375b": {
-   "aar": "sha256-39nah/2R5k/udZPIHqsdhlBFch1yxVgldtyYBX8WnxE="
+  "matrix-messageformat-compose/messageformat-android/e456ae11238598a5bb72642b7f91f5e2057954de/messageformat-android-e456ae11238598a5bb72642b7f91f5e2057954de": {
+   "aar": "sha256-ObWC1cjkzen29VWmXaOW/D873WgH8cHDKJ2+xNZ44aY="
   }
  }
 }
diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
index 740dcdd12f4c..6d22735705a3 100644
--- a/pkgs/by-name/sc/schildi-revenge/package.nix
+++ b/pkgs/by-name/sc/schildi-revenge/package.nix
@@ -3,106 +3,234 @@
   stdenv,
   fetchFromGitHub,
   gradle_9,
-  nix-update-script,
   libGL,
   jetbrains,
   git,
-  cargo,
-  rustc,
   rustPlatform,
   pkg-config,
   aws-lc,
   sqlite,
   zstd,
+  writeShellScriptBin,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "schildi-revenge";
-  version = "26.10.26";
-
-  src = fetchFromGitHub {
-    owner = "SchildiChat";
-    repo = "schildi-revenge";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fpfLgmLXmM7SGSp6qZtEQc3WK+fd8++Toi0Jad37ZYE=";
-    fetchSubmodules = true;
-  };
-
-  cargoRoot = "matrix-rust-sdk";
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-OhASitog//ojP4zy/u05x9nN4+KhQKgYDEjItCgAwJo=";
-  };
-
-  nativeBuildInputs = [
-    jetbrains.jdk-no-jcef
-    gradle_9
-    git
-    cargo
-    rustc
-    rustPlatform.cargoSetupHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    aws-lc
-    sqlite
-    zstd
-  ];
-
-  # Workaround for a Vergen related build failure
-  env = {
-    VERGEN_GIT_SHA = "0000000000000000000000000000000000000000";
-  };
-
-  gradleBuildTask = "createReleaseDistributable";
-
-  gradleUpdateScript = ''
-    runHook preBuild
-
-    gradle createReleaseDistributable composeApp:kspCommonMainKotlinMetadata --write-verification-metadata sha256
-  '';
-
-  mitmCache = gradle_9.fetchDeps {
-    pkg = finalAttrs.finalPackage;
-    data = ./deps.json;
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    BUILD_DIR="composeApp/build/compose/binaries/main-release/app/schildichat-revenge"
-
-    mkdir -p $out/share/{applications,icons/scalable}
-    cp -r $BUILD_DIR/bin $out/bin
-    cp -r $BUILD_DIR/lib $out/lib
-
-    cp -r graphics/ic_launcher_foreground.svg $out/share/icons/scalable/ic_launcher.svg
-    cp -r launcher/schildichat-revenge.desktop $out/share/applications
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    patchelf $out/lib/app/libskiko-linux-*.so \
-    --add-rpath ${lib.makeLibraryPath [ libGL ]}
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Matrix client for desktop written in Kotlin and using the Matrix Rust SDK";
-    mainProgram = "schildichat-revenge";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-    homepage = "https://schildi.chat/revenge";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryBytecode # mitm cache
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    fakeCargo = writeShellScriptBin "cargo" ''
+      echo "$@"
+
+      function sdkCopy () {
+        target=$(basename $(pwd))
+
+        if [ $target == "matrix-rust-sdk" ]; then
+          copySource=${matrix-rust-sdk}
+
+        elif [ $target == "matrix-rust-rtc" ]; then
+          copySource=${matrix-rust-rtc}
+        else
+          echo "$target is not a known target to build rust-ffi"
+          exit -1
+        fi
+
+        cp -r $copySource/target ./
+        chmod -R 755 ./target
+      }
+
+      function bindgenCopy () {
+        target=$(basename $(pwd))
+
+        if [ $target == "matrix-rust-sdk" ]; then
+          copySource=${matrix-rust-sdk}
+          copyTarget="matrixRustBindings"
+
+        elif [ $target == "matrix-rust-rtc" ]; then
+          copySource=${matrix-rust-rtc}
+          copyTarget="rtcRustBindings"
+        else
+          echo "$target is not a known target to build kotlin-bindings"
+          exit -1
+        fi
+
+        cp -r $copySource/build ../$copyTarget
+        chmod -R 755 ../$copyTarget/build
+      }
+
+      if [ "$1" == "build" ]; then
+          sdkCopy
+      elif [ "$1" == "run" ]; then
+          bindgenCopy
+      else
+          echo "unsupported build command"
+          exit -1
+      fi
+    '';
+
+    buildInputs = [
+      aws-lc
+      sqlite
+      zstd
     ];
-    maintainers = with lib.maintainers; [
-      _71rd
-      xeni
+
+    env = {
+      VERGEN_IDEMPOTENT = "true";
+      ORG_GRADLE_PROJECT_releaseBuild = "true";
+      ORG_GRADLE_PROJECT_buildTimestamp = "20${finalAttrs.version}";
+    };
+    matrix-rust-rtc = rustPlatform.buildRustPackage (f2: {
+      name = "matrix-rust-rtc";
+      src = finalAttrs.src;
+
+      buildAndTestSubdir = f2.cargoRoot;
+      cargoRoot = "./matrix-rust-rtc";
+      cargoDeps = rustPlatform.fetchCargoVendor {
+        inherit (f2) src cargoRoot;
+        hash = "sha256-XmN7SMy2+1FURFCR6fcHXNXcBOzZyqXbOAMlOdiVirU=";
+      };
+      inherit env;
+
+      nativeBuildInputs = [
+        git
+        pkg-config
+      ];
+
+      buildInputs = buildInputs;
+
+      cargoBuildFlags = [
+        "--package"
+        "matrix-rtc-ffi"
+      ];
+
+      installPhase = ''
+        install -d $out/target/debug $out/target/release
+        install -d $out/build/generated/uniffi/kotlin
+
+        cp ./target/${stdenv.hostPlatform.config}/release/libmatrix*  $out/target/release
+      '';
+
+      doCheck = false;
+
+      fixupPhase = ''
+        cd ./${f2.cargoRoot}
+        cargo run --package uniffi-bindgen -- generate --no-format --library --language kotlin \
+        --out-dir $out/build/generated/uniffi/jvm/kotlin  ../target/${stdenv.hostPlatform.config}/release/libmatrix_rtc_ffi.so
+
+        cp ../target/debug/uniffi* $out/target/debug
+      '';
+    });
+
+    matrix-rust-sdk = rustPlatform.buildRustPackage (f2: {
+      name = "matrix-rust-sdk";
+      src = finalAttrs.src;
+
+      buildAndTestSubdir = f2.cargoRoot;
+      cargoRoot = "./matrix-rust-sdk";
+      cargoDeps = rustPlatform.fetchCargoVendor {
+        inherit (f2) src cargoRoot;
+        hash = "sha256-26N8ll2Bla+Gs/ON9kEeBRJKpnhvse0uI2UexyEGrtQ=";
+      };
+      inherit env;
+
+      nativeBuildInputs = [
+        git
+        pkg-config
+      ];
+
+      buildInputs = buildInputs;
+
+      cargoBuildFlags = [
+        "--package"
+        "matrix-sdk-ffi"
+      ];
+
+      installPhase = ''
+        install -d $out/target/debug $out/target/release
+        install -d $out/build/generated/uniffi/kotlin
+
+        cp ./target/${stdenv.hostPlatform.config}/release/libmatrix*  $out/target/release
+      '';
+
+      doCheck = false;
+
+      fixupPhase = ''
+        cd ./${f2.cargoRoot}
+        cargo run --package uniffi-bindgen -- generate --no-format --library --language kotlin \
+        --out-dir $out/build/generated/uniffi/kotlin  ../target/${stdenv.hostPlatform.config}/release/libmatrix_sdk_ffi.so
+
+        cp ../target/debug/uniffi* $out/target/debug
+      '';
+    });
+
+  in
+  {
+    pname = "schildi-revenge";
+    version = "26.11.22";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "SchildiChat";
+      repo = "schildi-revenge";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-DwGGrlviLr5Sw0MY0zW3d0tqHxUZ58Pi529dHwLDGZ0=";
+      fetchSubmodules = true;
+    };
+    inherit env;
+    inherit buildInputs;
+
+    nativeBuildInputs = [
+      jetbrains.jdk-no-jcef
+      gradle_9
+      git
+      pkg-config
+      fakeCargo
     ];
-  };
-})
+
+    gradleBuildTask = "createReleaseDistributable";
+
+    gradleUpdateScript = ''
+      gradle createReleaseDistributable composeApp:kspCommonMainKotlinMetadata --write-verification-metadata sha256
+    '';
+
+    mitmCache = gradle_9.fetchDeps {
+      pkg = finalAttrs.finalPackage;
+      data = ./deps.json;
+    };
+
+    installPhase = ''
+      runHook preInstall
+
+      BUILD_DIR="composeApp/build/compose/binaries/main-release/app/schildichat-revenge"
+
+      mkdir -p $out/share/{applications,icons/scalable}
+      cp -r $BUILD_DIR/bin $out/bin
+      cp -r $BUILD_DIR/lib $out/lib
+
+      cp -r graphics/ic_launcher_foreground.svg $out/share/icons/scalable/ic_launcher.svg
+      cp -r launcher/schildichat-revenge.desktop $out/share/applications
+
+      runHook postInstall
+    '';
+
+    postFixup = ''
+      patchelf $out/lib/app/libskiko-linux-*.so \
+      --add-rpath ${lib.makeLibraryPath [ libGL ]}
+    '';
+
+    meta = {
+      description = "Matrix client for desktop written in Kotlin and using the Matrix Rust SDK";
+      mainProgram = "schildichat-revenge";
+      platforms = lib.platforms.linux;
+      license = lib.licenses.gpl3Only;
+      homepage = "https://schildi.chat/revenge";
+      sourceProvenance = with lib.sourceTypes; [
+        fromSource
+        binaryBytecode # mitm cache
+      ];
+      maintainers = with lib.maintainers; [
+        _71rd
+        xeni
+      ];
+    };
+  }
+)
