From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] keyguard: 3.11.0 -> 3.15.0
Date: Fri, 18 Dec 2026 01:56:23 +0000
Message-ID: <604029.patch.12e16205ceeb@nixpkgs.nixlore.dev>
In-Reply-To: <604029@nixpkgs.nixlore.dev>
References: <604029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604029/commits/12e16205ceeb61e608c826e57c5916040498d0f6
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218015623.jwyMfkcebtSApxcZ-7K-cg3J6g1BulbxwI1WVTH3oew@z>

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20261217
Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/ke/keyguard/deps.json   | 1616 +++++++++++++-------------
 pkgs/by-name/ke/keyguard/package.nix |   10 +-
 2 files changed, 806 insertions(+), 820 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 2e38f70b1e45..d79319adcb99 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -208,41 +208,41 @@
   "androidx/compose#compose-bom/2026.09.00": {
    "pom": "sha256-dHkcMTEwCWWb0L8JAIvVFKFjqgRFLdTLgt8vuXHHV8M="
   },
-  "androidx/compose/animation#animation-android/1.13.0-rc01": {
-   "module": "sha256-YHOeseQ0de6MgyGSvHaHqBgQYk4GpmKbeP95EA1q+sE=",
-   "pom": "sha256-cRajIlzaeRJrmzMSx+vMjbLDxb00andTcVJGGLwZDzM="
+  "androidx/compose/animation#animation-android/1.13.0": {
+   "module": "sha256-NwQ5ILOdyU1DVymyWdQvQF/zvt5dQQxrSriYr8uBhnU=",
+   "pom": "sha256-XkKAYtt1NpSewWfL1t+c3MHc8guTP0TNiuqGfeInbHA="
   },
-  "androidx/compose/animation#animation-core-android/1.13.0-rc01": {
-   "module": "sha256-msFoaVnxpVgOj3kA8Vf7IULDjgrKijt97ojOFFG+vy8=",
-   "pom": "sha256-XZiWNGAJ+atwOcse1SbWkl3UMGRWxWBdbOaTjVmh/j4="
+  "androidx/compose/animation#animation-core-android/1.13.0": {
+   "module": "sha256-94y3ou6kCHsj3vwCb1xr+8JgRv3AOGHhLolhrq1vOZ4=",
+   "pom": "sha256-l27Ystok17VrHr5aJQS8yJwVpozcBGGzt5ENHpEoP1g="
   },
-  "androidx/compose/animation#animation-core/1.13.0-rc01": {
-   "module": "sha256-6EDRoVxMW5N1xOkBoPs5WpJ2ZY0rjKoBg9Qh2mS3vUc=",
-   "pom": "sha256-xOfR8rQl7FaQwPLsOOLRPBmviJ8yEc5oUCCcul+FSOc="
+  "androidx/compose/animation#animation-core/1.13.0": {
+   "module": "sha256-oKSFeJLm4wzUDC49w3eKBrxFtih/cr2OOxbxz1kQ4dk=",
+   "pom": "sha256-aq0kMaOKwn2Ydce1Jl37o65n0c5QVfRJP1BxROtWhMQ="
   },
-  "androidx/compose/animation#animation/1.13.0-rc01": {
-   "module": "sha256-EzlCMVAqmwl8kVxf/WX/DAm9RgI2GdKx2syNUn6vlrg=",
-   "pom": "sha256-yh3ep0AcAFSiGt2YsAhjN0lEzMog92yFWZFaoiN1sNw="
+  "androidx/compose/animation#animation/1.13.0": {
+   "module": "sha256-ZKAQjxXVpiO+bQemZWcWgHoCV4Drko6vI3y0CDVtFio=",
+   "pom": "sha256-ulhka4EimAp99kkNmULLeJ6HE8ZS2gmBeJKrZZTjql4="
   },
-  "androidx/compose/foundation#foundation-android/1.13.0-rc01": {
-   "module": "sha256-LkNWYYsYTDoDEmlqNiXIwAwXzg90THKsPhmncDm6xvI=",
-   "pom": "sha256-FIJAopO/wSzIp3b3Vq9m+CS/v1CeX9ey153TxLykFfw="
+  "androidx/compose/foundation#foundation-android/1.13.0": {
+   "module": "sha256-HV3xklJicv1mn5G8Shv8vn380W3WWSCUK94UC1hyIYA=",
+   "pom": "sha256-YBndcL0zc+6njRdnstMcKm1f3LZCGMnmOejW8lX3ZBI="
   },
-  "androidx/compose/foundation#foundation-layout-android/1.13.0-rc01": {
-   "module": "sha256-qQSZhdXAGyfoh9HbGEGJHnjRFOFiUXKb6AlNJAyESfM=",
-   "pom": "sha256-2uJA2sgQZw6HlvmewfkuUmkn5b1upfk0Gnk6JKdKdjM="
+  "androidx/compose/foundation#foundation-layout-android/1.13.0": {
+   "module": "sha256-k8P7a9x3kksuuO2LzCMiUQzbefR5S3n95srClMe9SO0=",
+   "pom": "sha256-wjMH1zcBQBDh05iU8X2JWGkhZAJLNfGrvYNT3R9uPpE="
   },
-  "androidx/compose/foundation#foundation-layout/1.13.0-rc01": {
-   "module": "sha256-K8IsQirhUPF6Dpq0M/L6nxWkcn1Q56t+bh8BLd1fxM0=",
-   "pom": "sha256-I9DjJiraDY4aXLIaeQPlf6GAdSEuhYiULVh2s9/VBN0="
+  "androidx/compose/foundation#foundation-layout/1.13.0": {
+   "module": "sha256-3x6wz/SQM4CsK3c9znQo5FtVH5PWwcYwF+V6C+/lmaY=",
+   "pom": "sha256-ouv7v6+aldvFy4Lw0RPqYyy7WNBdlr48fA9+qcaZW8E="
   },
-  "androidx/compose/foundation#foundation/1.13.0-rc01": {
-   "module": "sha256-E0OaPzZSbD7FYpqGSdt2Ymb1ZaJG8HNaLQKwkeK94kA=",
-   "pom": "sha256-4e4dzpY27yJ0HGmt/wKMxaJgQ6yNHO/Cu513RcBxFyI="
+  "androidx/compose/foundation#foundation/1.13.0": {
+   "module": "sha256-WsB1WwfjnC36Mw8kAeH1B+FudSPMBUoUIPP28LRYKWU=",
+   "pom": "sha256-ZPEYqWZtcnA5Aae98DGX0s3kn/8fNtK+Z2L+Y2zzCnI="
   },
-  "androidx/compose/material#material-android/1.13.0-rc01": {
-   "module": "sha256-rDN5ZtH25OvfkLZMJkaZT1sAMOc00I8TAd1tsbFDn2c=",
-   "pom": "sha256-E4OgR6U0fSyYWClsO5PI1r7IAjn1Q/vwa4GdCLLZkPc="
+  "androidx/compose/material#material-android/1.13.0": {
+   "module": "sha256-ghcb524yGMtQ81DbrCBQLb8KoG1aU5ggivwsrhx9KOE=",
+   "pom": "sha256-3HLF+Wgy5d+66yl4cXWoJxwcZCG+XZFOZGGIRNhU14c="
   },
   "androidx/compose/material#material-icons-core-android/1.7.6": {
    "module": "sha256-eietGojQmSEqfhomiis0BXeFUrAtAgvl8Gprn2o+yUI=",
@@ -260,54 +260,54 @@
    "module": "sha256-7NczNuE23rRe267g3qEPelSQHh54FcS9FicJeXmJN4M=",
    "pom": "sha256-rFSvA/qAXWNsC/pFi+Fqw1mL+7NtvsGA9loGGFA/o70="
   },
-  "androidx/compose/material#material-ripple-android/1.13.0-rc01": {
-   "module": "sha256-uC6ggR4V2Nkjdg66Bf7pa2SnTSynY8WCnR5pFYr1QPg=",
-   "pom": "sha256-e07vgveBcp9uAVRB6P/Xzg2Bv9NGKiLEBJIy3kTtGlw="
+  "androidx/compose/material#material-ripple-android/1.13.0": {
+   "module": "sha256-aHDE355NQrshVNpIg6duYLim4yGYijPh2K8HDkZ88jc=",
+   "pom": "sha256-abIe8Etf356PTSTgeOkYqxyLuRnKECGyt14KkidArnY="
   },
   "androidx/compose/material#material-ripple/1.12.0": {
    "module": "sha256-3bpe5m7x6ZLqTHyQktBqf+b84qBlAp3c6prwlxjYwAA=",
    "pom": "sha256-nQdYM7Sg29WFARBDf70isu6P2Hgz/FT12cZVhFqYMQs="
   },
-  "androidx/compose/material#material-ripple/1.13.0-rc01": {
-   "module": "sha256-5ypYbyUnlwJzbMxAtX/4S7Op2PqQSSoZ4ULuliX6lZA=",
-   "pom": "sha256-dUVCqr/Pj3+ql8Vce3pm9EN5la7w9qej4WVSWFrMBFs="
+  "androidx/compose/material#material-ripple/1.13.0": {
+   "module": "sha256-634ggHf/WwhJPrcYUTrbS3DBpCADvg0AFQvxDSty4xs=",
+   "pom": "sha256-zdJvfIlZ4JzCVUzzS3N56W2nQaK31N0rZQEi8El9MCY="
   },
-  "androidx/compose/material#material/1.13.0-rc01": {
-   "module": "sha256-Z8j5tAu6hfErplc93dbDcak9ZF4zka+eZ0PXhnxhc0M=",
-   "pom": "sha256-IdBVXaTy1DW5vCsN5yhIKjkAjAq4F/NBdj2pwtib7dk="
+  "androidx/compose/material#material/1.13.0": {
+   "module": "sha256-1k3B8E20GanDoMzzDCTD1On8+W8ktqwplGD8ZRoOECE=",
+   "pom": "sha256-KNoWDo+lf1pPu5sC2cSBeWnsnl58qBP213eMfdov2Bs="
   },
-  "androidx/compose/material3#material3-android/1.5.0-rc01": {
-   "module": "sha256-HMhsViwH7raIWRplqpbO0oZojSEtrSv8Hc/MqKjnrlY=",
-   "pom": "sha256-0I/JP0Ko2RH+GNr7TrRXSd5LBDiKrv0Lk//3qsjRfY8="
+  "androidx/compose/material3#material3-android/1.5.0": {
+   "module": "sha256-9AlEyUsasNiFjkxoXqFihcczzM/6XQNHs2sCF5/YlYg=",
+   "pom": "sha256-dlczakQsSWWjzldcSEVE0qkbM4Cv6iuxIT0SInXvYHA="
   },
-  "androidx/compose/material3#material3/1.5.0-rc01": {
-   "module": "sha256-5jBFcAhFnDnRt/bEDJjCIcvGEmgSOovnFwThjuDb7Ac=",
-   "pom": "sha256-aL9atZPikHckEkNkAV1gF1A5Monx2llKx5dLUTlNw2c="
+  "androidx/compose/material3#material3/1.5.0": {
+   "module": "sha256-ieunbeZNGU6jwDybnWXcg81pzQaT0ABL6raeMMjGTGQ=",
+   "pom": "sha256-gHavFugnH4kwPYTaHd0gfmtC9ZvcJ7jv+NqvbwiDz6E="
   },
-  "androidx/compose/runtime#runtime-android/1.13.0-rc01": {
-   "module": "sha256-vyOfl6K3rc2eDKKVOIcEEwGJ0LqAUtOJr4tWKGbys9U=",
-   "pom": "sha256-wlAONixhEDV/imHONQr5QJF4WzDwFxbyDnJkK/+Gsx0="
+  "androidx/compose/runtime#runtime-android/1.13.0": {
+   "module": "sha256-CVfl36YF0eUeSb7MjRTgbKhhD2b7WdZmhv0FuBwfDrw=",
+   "pom": "sha256-GY9gWzr0HmYsRDCwzOiWBj3Bg/m2zSvpEvMTTzRWkR0="
   },
   "androidx/compose/runtime#runtime-android/1.7.0": {
    "module": "sha256-o0ILrQ7tzorf5j5qJEb3cL7gvI0X7MPhRvNXrjhK5dA=",
    "pom": "sha256-kRYc0CyaY/Img0M9Dys4KBoLMJoLVm8n0Ipdt0An0Wk="
   },
-  "androidx/compose/runtime#runtime-annotation-android/1.13.0-rc01": {
-   "module": "sha256-oPQ5zMrHT88haHWjlicXxgncyvtmc6phfAYScEj2esQ=",
-   "pom": "sha256-RicqK2o2pfVk38+KMJHDBMLAMp/QbqJrXkFyEdnSXpU="
+  "androidx/compose/runtime#runtime-annotation-android/1.13.0": {
+   "module": "sha256-FZWvkL2G1fS94sq1ei+LsAtkfFf8KWfc0EZEg150YMY=",
+   "pom": "sha256-w3ccaryKN5xTbtkxUblu85KIBSkxi6RG4ry2c6PjbzM="
   },
-  "androidx/compose/runtime#runtime-annotation-iosarm64/1.13.0-rc01": {
-   "module": "sha256-tYFGXGp2LLfWmFNiGaEVeXIUvh/ozX+IPPOZMQws/bY=",
-   "pom": "sha256-e5lQ6Zb6v5er5j+W4CXTb9tc0pALM5iEigGFp5/Lr8Q="
+  "androidx/compose/runtime#runtime-annotation-iosarm64/1.13.0": {
+   "module": "sha256-6IXj74CAmgf08ZDNQJ9Sv4SKUalUan/Exv0Y0Pa0SMw=",
+   "pom": "sha256-8CvPWkwgs0WjB+8kkC5o9XrHaaP+6arexzmSb1NidvM="
   },
-  "androidx/compose/runtime#runtime-annotation-iosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-annotation-iosarm64/1.13.0/metadata": {
    "jar": "sha256-Xa2E2ft6XskWm5NPUB6nJM8IT6gG5G21hf4fiAqoKzg="
   },
-  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-3zbVNjETeIyrYhgEKvBOIivSSv2UfAzdisMgjRHDg2Q=",
-   "pom": "sha256-zOBMMVACejBbIFWhiogBhKVKHL6hQsIxIjQcmyX3Toc="
+  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.13.0": {
+   "module": "sha256-hHLn/o6O9AH+Y6FzYz5lECGGCiHVMhrFaIj+DnGO5h8=",
+   "pom": "sha256-MzFB+Ae04WJNMFLSbLBYul9EoljAnDRUXUM7V1SJDfk="
   },
-  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-annotation-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-Xa2E2ft6XskWm5NPUB6nJM8IT6gG5G21hf4fiAqoKzg="
   },
   "androidx/compose/runtime#runtime-annotation-jvm/1.11.2": {
@@ -315,26 +315,26 @@
    "module": "sha256-mAOREpmtfxBJH7AM7QZ3H0dLv7UNLLk0sExeV79pFZA=",
    "pom": "sha256-Wn8tmNFKL4YHDqKdhJDiYpn0jwhQtpG3lU0293kQ5T8="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-annotation-jvm/1.13.0": {
    "jar": "sha256-1a+8UJkZSS3fu33d1ICg+8te0eZBosP7UtF9F4mSG4k=",
-   "module": "sha256-6zEU5jZ+kEbEFwLAyJ3k4P9KBJiC8NguCvvGZM5ZvbA=",
-   "pom": "sha256-p01N8HIJ7HvIFIQCppNelaoIRQ1KdxNBuuSu27kC5lo="
+   "module": "sha256-MgT6FA20tguioHps4QkViinlPJwlghGtJm2zBC7egh0=",
+   "pom": "sha256-aeR+I2l4xp+WtfcbD31WMw8Y5Z8EUrMJJb1RhjdyzkI="
   },
-  "androidx/compose/runtime#runtime-annotation-macosarm64/1.13.0-rc01": {
-   "module": "sha256-/qRlMJJfczCpqtRWNeds+26Dc4eRwEKurfc49OPKiEQ=",
-   "pom": "sha256-HyMAbGQ4Y2e/K7PckGMYTfKk4cawmv2+QVjU2oXvAlw="
+  "androidx/compose/runtime#runtime-annotation-macosarm64/1.13.0": {
+   "module": "sha256-7d4bnno7gVDDIs3NUjHMkrMT0Hf89Zv9EH/3Jm53muM=",
+   "pom": "sha256-vvhkLKPClQeBh4FAHyc1rdefAj5J9zELdIQBikAxSnQ="
   },
-  "androidx/compose/runtime#runtime-annotation-macosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-annotation-macosarm64/1.13.0/metadata": {
    "jar": "sha256-Xa2E2ft6XskWm5NPUB6nJM8IT6gG5G21hf4fiAqoKzg="
   },
   "androidx/compose/runtime#runtime-annotation/1.11.2": {
    "module": "sha256-NhSpP6QePns7dSfjf64wXhswojyyKF+s428wXbuC9Fk=",
    "pom": "sha256-Smd2+thKJeT9sP3AaLiAilcuXMDpvscSsilMHjmsCTY="
   },
-  "androidx/compose/runtime#runtime-annotation/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-annotation/1.13.0": {
    "jar": "sha256-PR3IYU0Jv04IRSckS873oO61VteB05tT6Y+evMg1424=",
-   "module": "sha256-zx9a9L48u8Z1yDn5myqskHIwcKda5jD7BQqvYvhNW2Q=",
-   "pom": "sha256-yEL3lkDQyGcT5weVVDNwqtwFjabCUYaZF0oeYwZa5g0="
+   "module": "sha256-vH4BLi0dId80P1eSzUMwoXL+hJ0JztJvTDNyEu22TB8=",
+   "pom": "sha256-ypoCnoKHytKagbncult5+2mXF9SaxwnkKdTgww10DsU="
   },
   "androidx/compose/runtime#runtime-annotation/1.9.0": {
    "module": "sha256-aI/PepDHx6su4gF+reuc2inzWuF+aq3sct/QdA8C5iQ=",
@@ -345,79 +345,79 @@
    "module": "sha256-b5bQGrIJuGKdS8crPLYqzT/hKshtjg/0349RsopLKkQ=",
    "pom": "sha256-EtXDwmN11h2Sv/Bn09S8gJ5H3KE/I9H2BuVUcBJ80Do="
   },
-  "androidx/compose/runtime#runtime-desktop/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-desktop/1.13.0": {
    "jar": "sha256-tAxuYmaannQIGD1/NIVTHFHoc82M373m35SUCX8nwW0=",
-   "module": "sha256-fRlfcu7XmB1LPmXNpz3FMU0KLO1AYN1KMJxUhWddf8w=",
-   "pom": "sha256-76PU86AMs21WzR6P7NWZ0PdBz/dd9VSi8zuwl35rMpo="
+   "module": "sha256-X0sPxciUdIC2YsXtK+RgW6vulLWV3dr3ddyEDp+3xy4=",
+   "pom": "sha256-rxOtvz+rTW2G8gzlJ6wuBhe1oz8sh3Kx1r2QRuSKiXg="
   },
-  "androidx/compose/runtime#runtime-iosarm64/1.13.0-rc01": {
-   "module": "sha256-SXYgQyuye0tLQSla4WapRmyLQXod8bQNLQMeFyxFUog=",
-   "pom": "sha256-mrx8N5HqvHPZSZYaLZ7r3+yCbi58gufbCvN6GfYK3Ow="
+  "androidx/compose/runtime#runtime-iosarm64/1.13.0": {
+   "module": "sha256-UMqEzIsGb50dyx5P+1klWFQkjjSXrWK/4oY3MQjTif4=",
+   "pom": "sha256-iR/rjN5EnsNYqPG1cT2pl145C9yRPMzOhx6qCcUckZ4="
   },
-  "androidx/compose/runtime#runtime-iosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-iosarm64/1.13.0/metadata": {
    "jar": "sha256-FuIIbJApQEWVyNFnU6BpHb2Au2Jd7oeUjV2GnAsznVY="
   },
-  "androidx/compose/runtime#runtime-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-uXtD4kGhiAgdgiY5CBWAPZuD9jxDUS44pRp+sZkEkic=",
-   "pom": "sha256-VRWRXE2EgJPTU64aU9WNPtzStay5PD3mh+jXK3Awpos="
+  "androidx/compose/runtime#runtime-iossimulatorarm64/1.13.0": {
+   "module": "sha256-yXz7wrEQGRV6v7ftiguYsEXPSl0Pu0ND86zi4rUIqII=",
+   "pom": "sha256-GePcVDb5q0MViO6mlYM9kR/Vw+xiQ6r64OCDsPFqy1o="
   },
-  "androidx/compose/runtime#runtime-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-FuIIbJApQEWVyNFnU6BpHb2Au2Jd7oeUjV2GnAsznVY="
   },
-  "androidx/compose/runtime#runtime-macosarm64/1.13.0-rc01": {
-   "module": "sha256-ifKM4hvkJSYFs//Df8Cl+xxF0DcSIetad3us0g7bv5M=",
-   "pom": "sha256-jlW2I8zVctix5Wn80keEsrlU0ET9BaU2BtFFM7Dwfaw="
+  "androidx/compose/runtime#runtime-macosarm64/1.13.0": {
+   "module": "sha256-88Hf/Yp8ZlDQWAiZivr1Uuww1rEwiKKWr6MlTGNdzOo=",
+   "pom": "sha256-6khIV8djpUu29RafzhZlmC8JnnclBVPEb1qCX1qfOVY="
   },
-  "androidx/compose/runtime#runtime-macosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-macosarm64/1.13.0/metadata": {
    "jar": "sha256-FuIIbJApQEWVyNFnU6BpHb2Au2Jd7oeUjV2GnAsznVY="
   },
-  "androidx/compose/runtime#runtime-retain-android/1.13.0-rc01": {
-   "module": "sha256-Z3cMBhyfxG9hA0ZrwSs6FSimS2ks9xCdoHZk2vmK2Co=",
-   "pom": "sha256-JpgVZ68Z1xbsS7MIZQ/xR0rEjW1WofWrJXNDIN9uE9I="
+  "androidx/compose/runtime#runtime-retain-android/1.13.0": {
+   "module": "sha256-PNnVPxHxE1AcC5F+nXKfYWFr/R2cfS21N4GDWtSEWWU=",
+   "pom": "sha256-9Xj1zJauOAVPBZx21oWqKQum1JZ6+1DfBGEEtxM/pe4="
   },
   "androidx/compose/runtime#runtime-retain-desktop/1.11.2": {
    "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
    "module": "sha256-jnF2lFlOIuU+IBhrzSS9g6J/QcAQP1sr3LPsRXNCQn0=",
    "pom": "sha256-x7EjehNSlhZPkgt+FUwmSyv9rQVSVQBDdhV4cA6jNdA="
   },
-  "androidx/compose/runtime#runtime-retain-desktop/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-retain-desktop/1.13.0": {
    "jar": "sha256-e9yl1Pte64lA7yEF2jOj5QYk5KFGDif3iwTNnZgmHyg=",
-   "module": "sha256-2NYoDrGfSTrZ6bWf7fsaOvNfomb16rTBPY1TMllzlHc=",
-   "pom": "sha256-r55nCFnYmZeP31uA4cqN2E4ffOWxZCjWy5NdyS+cAbU="
+   "module": "sha256-2JwGw1R4ilgrlVkEqc7J6lvaPvJJClUq6Wvy0ZFA64o=",
+   "pom": "sha256-zcsOAoih3pfgkE6JlBuFvizDuggMUI4VWMPJxx198A4="
   },
-  "androidx/compose/runtime#runtime-retain-iosarm64/1.13.0-rc01": {
-   "module": "sha256-g1dMdy+AGOvDh8HbSL0KQBdSu4WAylDHSWKWcysrYG0=",
-   "pom": "sha256-KOK6xmXfhe8OyStdlGMIABOkL0lvFvHsxO34xlfMCtc="
+  "androidx/compose/runtime#runtime-retain-iosarm64/1.13.0": {
+   "module": "sha256-pYj4gNjJzyXqAJ7kxD5rSR4JhAtSGfEVxC7utPxbN+E=",
+   "pom": "sha256-nMNN/qABcLi71D83AS62QkR/UIDd2IyjBtUOrGad/hY="
   },
-  "androidx/compose/runtime#runtime-retain-iosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-retain-iosarm64/1.13.0/metadata": {
    "jar": "sha256-cppGGU+23tpMHUMFgdBACN9V5b4l5xUSlSPLXhnpPNA="
   },
-  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-w1H9cclReTjvGmn+2lo3Sood4fbLmx+0wCJHN1BU9dw=",
-   "pom": "sha256-XSXo4xSZdZ7krDFTAT3IZ4th7opJftLoo2Sv0LPMdOc="
+  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.13.0": {
+   "module": "sha256-Wzhj/48AGMwcMdlzXJkOjmAsUppWovyGgq6RHP3amqE=",
+   "pom": "sha256-9vetEb3VIrkzrTKf4BawmlHeBA+u/70MW6yeeMDHsa8="
   },
-  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-retain-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-cppGGU+23tpMHUMFgdBACN9V5b4l5xUSlSPLXhnpPNA="
   },
-  "androidx/compose/runtime#runtime-retain-macosarm64/1.13.0-rc01": {
-   "module": "sha256-pSqUUF2D/gwXRuli4vajg5czq4MIIxfFi9ybq2Kqft8=",
-   "pom": "sha256-UIuBSFIOIEMC7eAzwxSUzB4inlwPHEfr3oatnI/dXMs="
+  "androidx/compose/runtime#runtime-retain-macosarm64/1.13.0": {
+   "module": "sha256-oLspy4917D072DiFQ5Kkmwygvwn1Smu1vGvVGF05GkQ=",
+   "pom": "sha256-9kOjlXFO3lobpX7k/ERKMHbfWdJadrUgpiZA2SMwVhg="
   },
-  "androidx/compose/runtime#runtime-retain-macosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-retain-macosarm64/1.13.0/metadata": {
    "jar": "sha256-cppGGU+23tpMHUMFgdBACN9V5b4l5xUSlSPLXhnpPNA="
   },
   "androidx/compose/runtime#runtime-retain/1.11.2": {
    "module": "sha256-zetoCiKgEn2QY9hj1syYoi6BIXIeGHCZYdU9EpytGHI=",
    "pom": "sha256-H9Opc9dmUGpvO9tc80BY7xISKV3219XNeSPWtkXPoZw="
   },
-  "androidx/compose/runtime#runtime-retain/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-retain/1.13.0": {
    "jar": "sha256-wKcgkLEPUBCqdAe/gN+ZVss59tId+povfXlVUjc6Gww=",
-   "module": "sha256-svRnZ+s11IGHkylJpUCr6O7/Yeq4fz6p8DNSVEiwjl8=",
-   "pom": "sha256-JHYFV+DTD2NTprJ3gNtCMO8oBIojJmP2i6dkCpqxSkU="
+   "module": "sha256-lU3gj9bLwb0kcJmCxDIAyXolEgNgqylMic4/apGsLmU=",
+   "pom": "sha256-3L4UYiOF9u79Vrq+BCEiUAaNK5jzCJWV8BgikfBR6Ws="
   },
-  "androidx/compose/runtime#runtime-saveable-android/1.13.0-rc01": {
-   "module": "sha256-vK76YR85NAngL1r7CbmIYeh/FbKWzPk1J/tncS415E4=",
-   "pom": "sha256-pQ32ev5ydvU2/EW00j+i/Lj875hUqZnkebNMIRKcJM8="
+  "androidx/compose/runtime#runtime-saveable-android/1.13.0": {
+   "module": "sha256-ECk002dtpkZ/EBAX8zPMqYw5QalEEzgToymtYFYRogo=",
+   "pom": "sha256-W1P9w42glfI2vT/7C/mMgGAhvvC+84F9xIEehU6+5aU="
   },
   "androidx/compose/runtime#runtime-saveable-android/1.7.0": {
    "module": "sha256-FPU88sgBBcde61vxmQRDmtXfpDJ93ZRIKdy3KDraCWA=",
@@ -428,40 +428,40 @@
    "module": "sha256-qRjbULEcx/dEJhf9My0a3Ut72bIqIOpMfYHfAeZNe1g=",
    "pom": "sha256-nUKDfFDNQ3n/5QKT55cT1APh4+73w4HEES6XX24TtDk="
   },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-saveable-desktop/1.13.0": {
    "jar": "sha256-njxbF8mTsQvAgsJ3xQdLYy5XcBy+wuqLiqxqmIlr96o=",
-   "module": "sha256-0ct4Eh7P9rJt29VcN4YY40NpRWAk11gUFtTulBEwxjE=",
-   "pom": "sha256-pql/zrmlBC+Zvn85dmrf7G4NLaY02hML16zpCk+tmCE="
+   "module": "sha256-m2aE4SzAqodBLcRm2bcQmgq9aq/MXxHNSc0A0Wu1t5w=",
+   "pom": "sha256-h1sABk4OYydwkYkmTHKGKMmiEOtq+/b6PDh4pQrTcfE="
   },
-  "androidx/compose/runtime#runtime-saveable-iosarm64/1.13.0-rc01": {
-   "module": "sha256-cptJk2Gwc1wnISZMed4wX7YuUg+Uvd9i7Ibi0g8pM6Y=",
-   "pom": "sha256-Gh3HzyUMZgaOOnQ1ZdaE1Rm6ooQhffbGtdyZJD08e6o="
+  "androidx/compose/runtime#runtime-saveable-iosarm64/1.13.0": {
+   "module": "sha256-WfYdol8IrDPQYaOGD1HZMx3qGoy8hXyQuOGgy3Qzczc=",
+   "pom": "sha256-QJO6cfFkq/9Yo3VQYtZtEJ/lSpYQhP+zRnY1rLEIaRA="
   },
-  "androidx/compose/runtime#runtime-saveable-iosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-saveable-iosarm64/1.13.0/metadata": {
    "jar": "sha256-jTF+RpsinmXZGksBd93lemdMRGiyZB8wuJn//ZRW2i0="
   },
-  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-+A1xTy3638afqXgsat8XPclb2pdP9VvnKyDadrmVQHQ=",
-   "pom": "sha256-XOia4Fq5CIF6BdAdFjNpS8RAw56Ged7yAKd9FJGbJj4="
+  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0": {
+   "module": "sha256-PlLV2CFEiqHnmNBwnyQZ0CRNWrBN2gNsTGGOFze/KwI=",
+   "pom": "sha256-dHPc/Im9MZWNcx5cI/1eYW4uhDR4ZhcO2DecDK0sH1o="
   },
-  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-jTF+RpsinmXZGksBd93lemdMRGiyZB8wuJn//ZRW2i0="
   },
-  "androidx/compose/runtime#runtime-saveable-macosarm64/1.13.0-rc01": {
-   "module": "sha256-ccB0G8kCD2qd/+Xtekot3y9Dl83XFKTkAmgYheoAja8=",
-   "pom": "sha256-22IkfqWx74DSr5FTlH6Pndq2qtkB6JX0ggByq7jQAXY="
+  "androidx/compose/runtime#runtime-saveable-macosarm64/1.13.0": {
+   "module": "sha256-DlQqZ6Swj+Q/w7ovg6t+IbBXy/gf6bKgpm/f5YnL4ts=",
+   "pom": "sha256-rV8w9adgm4TS/GRy2t3OITQ0Hcjg97owVbEtgYAC2o0="
   },
-  "androidx/compose/runtime#runtime-saveable-macosarm64/1.13.0-rc01/metadata": {
+  "androidx/compose/runtime#runtime-saveable-macosarm64/1.13.0/metadata": {
    "jar": "sha256-jTF+RpsinmXZGksBd93lemdMRGiyZB8wuJn//ZRW2i0="
   },
   "androidx/compose/runtime#runtime-saveable/1.11.2": {
    "module": "sha256-L0uS8+cbpnQ5rVI2sge9WWYmzNVb7nDYEfLU1+CApk0=",
    "pom": "sha256-70hZYCbjOYhPNdacUpiMQqyWb0vINRa/X3zyEyh8oic="
   },
-  "androidx/compose/runtime#runtime-saveable/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-saveable/1.13.0": {
    "jar": "sha256-HHfXf/qqBwSsxd1hnfrNiDLv6kNWvk7+TfmJA2uB884=",
-   "module": "sha256-1Vpkv9TrD27+S7O5zjzyLsgRbw70wdjTyH1j88jU9xw=",
-   "pom": "sha256-ywRFYHWwKLaEIdyYnd4+gO79z17B/Mo8glVk8uftCqI="
+   "module": "sha256-uyDbR42fjdpSxSmcnkdXw1+gFiEDitEgeyKEvOycor0=",
+   "pom": "sha256-pnoVBJ2jIR7fccldz5YdIeZKsM/bHQTyyWNTn0MAdEk="
   },
   "androidx/compose/runtime#runtime-saveable/1.7.0": {
    "module": "sha256-V096AtKqST7Zo0pfOFZyJm6XS77qNQMnRU6gCL3S7Zc=",
@@ -475,34 +475,34 @@
    "module": "sha256-aLriuaUArmOAm45H/xSZcnvBSkJASOBVMum55WOqoG0=",
    "pom": "sha256-Zqsry2Myf6uC84jtBvgW/CIyfhdSEaibFIPN5CmLgAo="
   },
-  "androidx/compose/runtime#runtime/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime/1.13.0": {
    "jar": "sha256-BT/eHT9uZFfQ4x+XBDSbgiPC4/rXBtBn1nYKWojUsFE=",
-   "module": "sha256-V/92EPfyj0F3LRlxjmoqpmFWTOpNl95oMJxNLM5lqE8=",
-   "pom": "sha256-7+TxvL3E+O1rRSmW+D5wzs6CM/Db/7qyytGAff6vLFI="
+   "module": "sha256-g9VDMnC+nb0linAty5gtbOyQPBwmEWsT+dgppIAXFFw=",
+   "pom": "sha256-jq1cKUrYm19dBBkKX9KMbedJOjYEPZTC5mv9se+Munw="
   },
   "androidx/compose/runtime#runtime/1.7.0": {
    "module": "sha256-e5NRsP9t+SdtAtQPEnZa5Vv1xt+4/430x338oTj7n8E=",
    "pom": "sha256-eUHY/NaDVXGG0vU8gXPDX3GqrJ1OZI6a6x7cS5L702E="
   },
-  "androidx/compose/runtime/runtime-annotation-macosarm64/1.13.0-rc01/runtime-annotation-macosarm64-1.13.0-rc01": {
-   "klib": "sha256-T4/HoORY3wl9T9Ea/LHtBzU2kxstgelrAmqHH3loX7s="
+  "androidx/compose/runtime/runtime-annotation-macosarm64/1.13.0/runtime-annotation-macosarm64-1.13.0": {
+   "klib": "sha256-U0SP9pOOEaAUjY4Ua/hWT09nuy1Gbt/vJRaMtpTjtdA="
   },
-  "androidx/compose/runtime/runtime-macosarm64/1.13.0-rc01/runtime-macosarm64-1.13.0-rc01": {
-   "klib": "sha256-5YPa06I+Qqbw9aq6QQCHR48FcZbyqg/ax2IcGGM5vfM="
+  "androidx/compose/runtime/runtime-macosarm64/1.13.0/runtime-macosarm64-1.13.0": {
+   "klib": "sha256-/Ze3rlOlVRfoUbe03M1Bc+0Fg4V/ogL+yHa0VrMMhT4="
   },
-  "androidx/compose/runtime/runtime-retain-macosarm64/1.13.0-rc01/runtime-retain-macosarm64-1.13.0-rc01": {
-   "klib": "sha256-lP9zCSSba6Cmn36YgsD55HDQjgtnb4+upo/obAzSxgM="
+  "androidx/compose/runtime/runtime-retain-macosarm64/1.13.0/runtime-retain-macosarm64-1.13.0": {
+   "klib": "sha256-VOsjEybM3y/17GeZXvcnjAGqmXVdD4+r6r4TPE8UOB4="
   },
-  "androidx/compose/runtime/runtime-saveable-macosarm64/1.13.0-rc01/runtime-saveable-macosarm64-1.13.0-rc01": {
-   "klib": "sha256-0eVnam5s4iMhy4R4HokIQ6r00HZFigKmB7idP9p96Ks="
+  "androidx/compose/runtime/runtime-saveable-macosarm64/1.13.0/runtime-saveable-macosarm64-1.13.0": {
+   "klib": "sha256-kdByhUbirDub5N6hNLlMR3okeVcOs2iyUZIpq46HCM8="
   },
-  "androidx/compose/ui#ui-android/1.13.0-rc01": {
-   "module": "sha256-eiiG38JmR8vAaJCrgVYFMoKIA4JQyjxubOVg6W1aoC0=",
-   "pom": "sha256-HzWx6YcShx38rio0Kg/DSaq+ayiwvKrXSwLMljVFLzc="
+  "androidx/compose/ui#ui-android/1.13.0": {
+   "module": "sha256-XSD+hfrQlGG9iW3pARUolMzI4jNgeSWDmQdw54u5USw=",
+   "pom": "sha256-30S1QDFLSyK8nO51cTzk2Gd4+qbkJU0xrL1XKV99Aac="
   },
-  "androidx/compose/ui#ui-geometry-android/1.13.0-rc01": {
-   "module": "sha256-yRJ6mLmEnG6odG2YlYNnHuOx4Qsso/JOIBt7IGCDIN0=",
-   "pom": "sha256-eP12EtiNL/y2a6TC8UpKFIor4k6YzUaD6xS88Sf2yq8="
+  "androidx/compose/ui#ui-geometry-android/1.13.0": {
+   "module": "sha256-FdtP4hFOmIqe5lJC9AZczTzlOED0CELHlIPJhDlbDnc=",
+   "pom": "sha256-+V5HLx/54jCu4+5SfrSM89RF/EIYyd3pRYKDTkA/Mps="
   },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
@@ -512,25 +512,25 @@
    "module": "sha256-7UclSXfvpz1XsVKNHRQs0eZi+0CDIcsYKv+j+CoqtWk=",
    "pom": "sha256-Dp0kmTjol3KymLjxFT97pe1bPDuWJfqvo7JPfL1YNMo="
   },
-  "androidx/compose/ui#ui-geometry/1.13.0-rc01": {
-   "module": "sha256-Ur5fh/Parro3XTzibF6fw9wGVFCT5GAt8cGtbc0rF9M=",
-   "pom": "sha256-rrtQP+L8Io8pVYFsDtT6S1IV5VaAhrEpFozi+QR+hYI="
+  "androidx/compose/ui#ui-geometry/1.13.0": {
+   "module": "sha256-ZtAp3dvaeGIiEZvFPze0rnJ8u0AuElziC45xCqWTV/w=",
+   "pom": "sha256-aBBAwZ1U2/gwJ/746R1PoxXhfwnImNT5rGarcu3YLjI="
   },
-  "androidx/compose/ui#ui-graphics-android/1.13.0-rc01": {
-   "module": "sha256-OLk7nPcygSMRQCiP7JmHB+O88XWbnOpCbrDeZ+kp9kI=",
-   "pom": "sha256-ehEOoaqR2RbCN3VDWEPnDJ4w8MEPfShm9fRpRw9RGwQ="
+  "androidx/compose/ui#ui-graphics-android/1.13.0": {
+   "module": "sha256-qOEsDDntAXQ7+ty7z45Ke7spUhYDFJC6HOetMmjs1wk=",
+   "pom": "sha256-Jk1PVji3cad/oUUXM8TGwzioLTog63QQvt/uYRMmhMI="
   },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
    "pom": "sha256-GONZWSUbahn/IUhSZDDJtpPpDm2Zv6ebCEm9lJ1e5VY="
   },
-  "androidx/compose/ui#ui-graphics/1.13.0-rc01": {
-   "module": "sha256-+oHsEwp/57ig4Pqex/l4jBGOQiPwKA2wBUaJGyiLe+E=",
-   "pom": "sha256-grzKyrPkoz5M+i0JFo2heSKP6WPl82xZkt5wWK9TMjA="
+  "androidx/compose/ui#ui-graphics/1.13.0": {
+   "module": "sha256-LTu0kdN44xe2mSr0jvS3cL1Y7hbnJ9rqhzXclsa105Y=",
+   "pom": "sha256-vAgiy/YUpC+U4ej11NzMQT8sxzt8EwFFrigR1hX9rsY="
   },
-  "androidx/compose/ui#ui-text-android/1.13.0-rc01": {
-   "module": "sha256-SvwK3X4bSVANsY0XHNiVmyyJ08jcR84+tDDLqfFquN8=",
-   "pom": "sha256-7rhEA+hj+MEUar/O/tPZN1XdgVZ+RR+rYgNFKLfq64E="
+  "androidx/compose/ui#ui-text-android/1.13.0": {
+   "module": "sha256-vgmFIzWd24K9VjGfaQMEYFMrSvmMlzS7Ypck4+AVdA8=",
+   "pom": "sha256-cVNJW/9kuLndvswLSQ0PNNLFdHUV/JO1Bb4iJUkosDw="
   },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
@@ -540,37 +540,37 @@
    "module": "sha256-f+gs9fLozqLBz5FLF0oWqMSx/HaBum+AepBTxAsG+8g=",
    "pom": "sha256-A6biNB8j+NUrcGeTmbufs5zFRSnWdmbyVU1227I06pk="
   },
-  "androidx/compose/ui#ui-text/1.13.0-rc01": {
-   "module": "sha256-29Q65448Npexd5cfM1APhZGcaYKDVLdjWuFUr2Iz/qw=",
-   "pom": "sha256-gcrY4locCDXtZPuvDP4jgH+Z7Oa05FI735SYAHVRF58="
+  "androidx/compose/ui#ui-text/1.13.0": {
+   "module": "sha256-jLN1pnU09wIx0BXxBfFHdzkGnxBi5ZtkCCHEsx06XGU=",
+   "pom": "sha256-zeK8VyWY1wlYvYiGoxn9H29DZaDtD7BpzdtPckz2Da4="
   },
-  "androidx/compose/ui#ui-tooling-preview-android/1.13.0-rc01": {
-   "module": "sha256-WAePaXFe8h1tVMc9vJdJjVs5I1h+J6kxnkCp39zcG38=",
-   "pom": "sha256-tCsgN8fqDZK6PGBmFhNjmExb1eepb6kv7YrBoqll4+U="
+  "androidx/compose/ui#ui-tooling-preview-android/1.13.0": {
+   "module": "sha256-8El2XSlRaiS7mfpB1qArp11IHo/hYvkGB1G7jJEQ74Y=",
+   "pom": "sha256-18fvOMk1xiPu6RcwzRxKAmuiStMHauosXliMPpgdKvU="
   },
-  "androidx/compose/ui#ui-tooling-preview/1.13.0-rc01": {
-   "module": "sha256-vFL+NhFjv/oaIoRIEGZsYCAA/AZ9v8IsUdA2ZO84vQY=",
-   "pom": "sha256-bP1sRDewE/kaJF0csuyftKkMe328RBJR7aRd9I6WN9U="
+  "androidx/compose/ui#ui-tooling-preview/1.13.0": {
+   "module": "sha256-Uwf/Hshpt+q5fIXEMARQ+0gSGAc0zZmesJRthIxDe5M=",
+   "pom": "sha256-OT8yxMOStBU6oqJUY/ROxtTfuXE7LHnrVMyO9pzf0wM="
   },
-  "androidx/compose/ui#ui-unit-android/1.13.0-rc01": {
-   "module": "sha256-qtZ0JMZFYz8K5aylKhYvfpyzOukvnVFlW2e+39Oioic=",
-   "pom": "sha256-dJEdM2ao4Kmly+8ed4pCi3i9B1zrO8H+ZY/MBdg8VUo="
+  "androidx/compose/ui#ui-unit-android/1.13.0": {
+   "module": "sha256-VLb1XwiL3+oA/lNUgFjVXnyxtpkaWSjk+D2P3sxTKco=",
+   "pom": "sha256-yhXAJiSIoZL8KlyyhIQnzF77impWXXsCcRC3YU71C3A="
   },
   "androidx/compose/ui#ui-unit/1.0.1": {
    "module": "sha256-PbEuW0fW9tqR7Ub+uQL+URKCyEbk7xr/u5FHefprEII=",
    "pom": "sha256-jrCYEDVgGvGhTFv4p/Ae99S0702VciEhxhF/o9CO7lk="
   },
-  "androidx/compose/ui#ui-unit/1.13.0-rc01": {
-   "module": "sha256-II/j9qY2s6Tws8e7egvuewgadNnae+d1m7mYJm6xdf4=",
-   "pom": "sha256-BhVcFHh+mf+IWsCYMx6ET8nHYyqGlegRj/BAD9Z3mOE="
+  "androidx/compose/ui#ui-unit/1.13.0": {
+   "module": "sha256-9LZYuO7797r3cETXCTPeQHh8wzb9a2etIyXjvw+b/GQ=",
+   "pom": "sha256-HsqWPaDYpZBeDFTwEYnGz+51laPvq6bNcC5a6b3jpK8="
   },
-  "androidx/compose/ui#ui-util-android/1.13.0-rc01": {
-   "module": "sha256-ncbYexdt2rdkBWZxDaakPWGocBd349XcQ830kn/qn2w=",
-   "pom": "sha256-yZ+GlJpO+W2No5xQIfmc+Ba7Hp8LTR0msLPu/KoJanc="
+  "androidx/compose/ui#ui-util-android/1.13.0": {
+   "module": "sha256-U9/Yl3z59q14OU/n6yX3UOE2zMnPpjRb3oSsn3MH5SI=",
+   "pom": "sha256-QliUmi4jQiv7k9l6Syfzn1xhm2HL224FN31JVPVqjaE="
   },
-  "androidx/compose/ui#ui-util/1.13.0-rc01": {
-   "module": "sha256-qw/17x5V+zITsjii17xEuR77TWPNT+58W3R+i6TStxs=",
-   "pom": "sha256-t+7vQhTeGlEtP0GytiEkmLWfi6jno+gV0T9kkOppkcg="
+  "androidx/compose/ui#ui-util/1.13.0": {
+   "module": "sha256-836wLq+o+lLNSKLGR7dssSa+MgBrguWXlSpWuFiGQ60=",
+   "pom": "sha256-iKnhoRBhiKTcYtfZdm+CqJwiEMH4VqqVyOl7F3KsKoY="
   },
   "androidx/compose/ui#ui/1.0.1": {
    "module": "sha256-VwMaasm2DltWeS6/XN5uFoEv9WbtkZDL0YiwC0bBN3k=",
@@ -580,9 +580,9 @@
    "module": "sha256-SGAMDS/56q9teIgSRJb6LdSDChzDKFkQVMr+1famV+M=",
    "pom": "sha256-MZtQd+EWy9V0RiB+Yt6f+G/0sHinPPDPc7UKBRD+3xs="
   },
-  "androidx/compose/ui#ui/1.13.0-rc01": {
-   "module": "sha256-CShUAc/752QoLSAEcBIwHS2DnX6lLYKLx7UVWLhQWKo=",
-   "pom": "sha256-GXCGtdHbKxJdGu4UayuP9sj1EjwlFVeXNLK6aPd+aoE="
+  "androidx/compose/ui#ui/1.13.0": {
+   "module": "sha256-8+jSasJYbXL0SytF75ogqFlI4ToFT7mYtGZXPjTdGlk=",
+   "pom": "sha256-+nmVuvNJxNTQes0TkKcJINSbbGVMj9ke5uOi5VDfAOg="
   },
   "androidx/compose/ui#ui/1.6.0": {
    "module": "sha256-dmfiMC6gswM96M8isjRZ16fIznXI/MZXyTnlFQmVZ3k=",
@@ -634,13 +634,13 @@
   "androidx/customview#customview/1.0.0": {
    "pom": "sha256-zp5HuHGE9b1eE56b7NWyZHbULXjDG/L97cN6y0G5rUk="
   },
-  "androidx/databinding#databinding-common/9.5.1": {
+  "androidx/databinding#databinding-common/9.5.3": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-QL6T2G1dWA+Bes5O9IqhaXIgaUAhP9INvTxIuX7UKvs="
+   "pom": "sha256-HHAIiDss0fzsr33FH/36LBSFRxkRmBKOn31UrCS0tKY="
   },
-  "androidx/databinding#databinding-compiler-common/9.5.1": {
-   "jar": "sha256-2ptaApfX0NOPooIrAdD9In5B6WiDy995zN3U5a9XL8k=",
-   "pom": "sha256-haW7TyLJDc9w6tMlcFkyV87Dfnfa6ncas2qeAKebsIE="
+  "androidx/databinding#databinding-compiler-common/9.5.3": {
+   "jar": "sha256-HfswHM6v6ZykiMkPB3Y+CFXoq0YrSzePeAcggr0IziE=",
+   "pom": "sha256-DcI2UrILKmuykxirmfvTUj1TjAMnk0w4lbV9dWJST2E="
   },
   "androidx/datastore#datastore-android/1.3.0": {
    "module": "sha256-72XNG68+VAK8Mra6CByg/rzupE1AtiosI3bT78sMCpA=",
@@ -1459,16 +1459,16 @@
    "module": "sha256-lFgLZTCcwxkCD8GLtBNrA1rqLgwgpEij3397JYqQ4pY=",
    "pom": "sha256-aFRNTtcGIlLtxcvCVAs+BxoxqwRbrqAXxmhMFQ01c3k="
   },
-  "com/android#signflinger/9.5.1": {
+  "com/android#signflinger/9.5.3": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-2lffPHwoZcjv89C+8THCSAI6aZjT8iP8z7wIJ9x0qO4="
+   "pom": "sha256-HqqzmdIIlp3Rv8IgaRy8jZk+vyA0v00YPh8wG0f4JH0="
   },
-  "com/android#zipflinger/9.5.1": {
+  "com/android#zipflinger/9.5.3": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-CRK5Pa+PbGhJQpcvXf+D2RAXKyRB0PIcvm4BdeBF2ow="
+   "pom": "sha256-MV3+2KYBJGaiPVSPhi9Hta/3oK7U9YdsJG923Kf6Ba0="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.5.1": {
-   "pom": "sha256-ZHrqxcU0f1juLaATou9qI4MB2k9qnUKMGhLT6JVnB2Y="
+  "com/android/application#com.android.application.gradle.plugin/9.5.3": {
+   "pom": "sha256-2cVapv7RF5QZHwMHtTQUImr+0BAiO/bcBoYFDOpvln4="
   },
   "com/android/billingclient#billing-ktx/9.1.0": {
    "pom": "sha256-O+l5gbn3WezR5w6jzpsKsBKSkKI7vIDH+PrxfPfSC8o="
@@ -1476,120 +1476,120 @@
   "com/android/billingclient#billing/9.1.0": {
    "pom": "sha256-mbifUAGj3xlx5cW4w3QvHFGXhIpkyBBbvIG0+mKZpUU="
   },
-  "com/android/databinding#baseLibrary/9.5.1": {
+  "com/android/databinding#baseLibrary/9.5.3": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-F858NVJ0bhzrTTeyd0xxx/sNsYFSTRaWnFicO8Hw8wc="
+   "pom": "sha256-k3Jm7dgZNmgbTPw+tShmLMngk6JztRbMuXoX1lqJ3Bs="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.1": {
-   "pom": "sha256-h7ifxaKqDOFN2ox/FD15etsgZb6XEbcpDyBH06smla4="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.3": {
+   "pom": "sha256-PBhmSch3yYfQCV8VoKyFVcoasoRMtDG43BwGIGw8EZo="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.5.1": {
-   "pom": "sha256-WtOdWym7C8Eu50PdFp8XT1i4KwQv5vkNZPSRH5PULrQ="
+  "com/android/library#com.android.library.gradle.plugin/9.5.3": {
+   "pom": "sha256-mzVA7VuBjHAweXAV/U1EK8n2jgYTI61Qm754pRdL+ls="
   },
-  "com/android/test#com.android.test.gradle.plugin/9.5.1": {
-   "pom": "sha256-uXqOupBPlNFfcNzuEZoQf93hz+SqUxKsEvLLOHKrkn0="
+  "com/android/test#com.android.test.gradle.plugin/9.5.3": {
+   "pom": "sha256-uKkv+6KC2DBs1JTxPaD1q5ElPtn4MqN5MCfqmYKLGrw="
   },
-  "com/android/tools#annotations/32.5.1": {
+  "com/android/tools#annotations/32.5.3": {
    "jar": "sha256-wsivrpCqcs8blONF95P0fkxGM28e1bBQOvxhMmA1Fjo=",
-   "pom": "sha256-muFk6+t0qAl1IHpXinw5ItzTkzwZ7F7v6qY4Vr5zasI="
+   "pom": "sha256-LklM3655AXZ/fy6ecnlpHNeugaP0zRZZxwpGir475sM="
   },
-  "com/android/tools#common/32.5.1": {
-   "jar": "sha256-z5wp6qHDkL4/I1oIlj30edD3ywJ9T+kzR2LBvVTBmhY=",
-   "pom": "sha256-Glo5+rv+I/vkCNenCj0xuMn2Ddv+9IPCJQIIaV9M0qQ="
+  "com/android/tools#common/32.5.3": {
+   "jar": "sha256-WvxhDV+Tn9RyBNqCpFl0w4xscs5pcFnBQY7GUHcjauo=",
+   "pom": "sha256-CKS05dRr8Ctpy2jNeJRle1TSoA42dpAzEylfnk1H71E="
   },
-  "com/android/tools#dvlib/32.5.1": {
+  "com/android/tools#dvlib/32.5.3": {
    "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
-   "pom": "sha256-kQ2DnWpLT4PLr/RB7G/LiFKS4EWD56YSB8/yDUSxS6A="
+   "pom": "sha256-ZEmJkR15CYBmY0e6qqrBJA0F8dTkMUgQHIrooStgQbA="
   },
-  "com/android/tools#repository/32.5.1": {
+  "com/android/tools#repository/32.5.3": {
    "jar": "sha256-+kdvyZRWEHjKB7LSLXIKmOWKa75PsZThABj++fFwUj8=",
-   "pom": "sha256-Pj29Tjnsma/hM0cdl16cZkFSvumbrCK5LbyeMOFaLDQ="
+   "pom": "sha256-Fa28N7RNp5CWpHsxDPhMYLiwsQOzkmSh6p0+4pnUdWE="
   },
-  "com/android/tools#sdk-common/32.5.1": {
+  "com/android/tools#sdk-common/32.5.3": {
    "jar": "sha256-HDGuTa1f0i1sq8k4y9JKSELBM80kUvna+MoySJyQmwk=",
-   "pom": "sha256-WoiScu0/XNpeTaPKWVilVgENmBaytFJCenbu0dQKV1w="
+   "pom": "sha256-vh5Z+m2R1L5xIfjm+HNPNgIHHQiV/eiAewEpflhTUHY="
   },
-  "com/android/tools#sdklib/32.5.1": {
+  "com/android/tools#sdklib/32.5.3": {
    "jar": "sha256-SezFIi7VLjZTGRNYCJMtfyeaIhkEquxcz6dSk3NIctQ=",
-   "pom": "sha256-UfuF5+NPbMi/l6wD/TsUx/6DZUf8GQBqBiVPmxx65iA="
+   "pom": "sha256-kH/xV+2oV9fzYDK6f1zvJISQlcFORnFcLIySQ6L/Yac="
   },
-  "com/android/tools/analytics-library#crash/32.5.1": {
+  "com/android/tools/analytics-library#crash/32.5.3": {
    "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
-   "pom": "sha256-g3RJCKLkQFvnStSDSuVcnAXUvykM0GLB0iNGHug6S9c="
+   "pom": "sha256-38WaLxUluDvKcofjInqDTBMwjoedTze7Z7o4F7AsbBc="
   },
-  "com/android/tools/analytics-library#protos/32.5.1": {
+  "com/android/tools/analytics-library#protos/32.5.3": {
    "jar": "sha256-FPjVgAdFSxk/8YnzrGdDNz44TbOzJlnpMU3WjZLReHY=",
-   "pom": "sha256-2+uEj1ArEwGOQLFOzB3bbmDlDVIs1P88r74lFoecpNQ="
+   "pom": "sha256-xL/vUOMMI4z6kx1bTIxSbD+L+EhPPgNEcze7qKcMlJc="
   },
-  "com/android/tools/analytics-library#shared/32.5.1": {
+  "com/android/tools/analytics-library#shared/32.5.3": {
    "jar": "sha256-JC35EJ3gius2+8d6sm2y7ka5sCKsTvU/GrnLCPf0F44=",
-   "pom": "sha256-UEMDVu0HBICfa8VySqAFRNOZ2wPeKPyzss5dFQf2GZE="
+   "pom": "sha256-3SsjtRFRkWxMVIcBVmdKf0NW6zjFMsLgEGB58ZQoSU0="
   },
-  "com/android/tools/analytics-library#tracker/32.5.1": {
+  "com/android/tools/analytics-library#tracker/32.5.3": {
    "jar": "sha256-lZIMdprRdc0Q9TS3bpWc5kZijd70gJ0VHCD6IL1aauo=",
-   "pom": "sha256-rrZUU7PglYIePv3XEEdwvFI4WGnLT2LinzWSmyzGsWg="
+   "pom": "sha256-nI9cVfzEtPmalkbO1GI5jki4a7NCO0THTS8QVYUcpGw="
   },
-  "com/android/tools/build#aapt2-proto/9.5.1-16666295": {
+  "com/android/tools/build#aapt2-proto/9.5.3-16666295": {
    "jar": "sha256-sYMakQD660aqNTusWxRFGLrqbraRYmWJaeIuYp9fj1Q=",
-   "module": "sha256-WYhcdDGoFUPXwIWGKzoibX3oa0/EMWyCcPYNZBKJBgU=",
-   "pom": "sha256-ayXbj1P3G/5VKuj6fPBfLsI8E2czCAzl02dg8nuxEKc="
+   "module": "sha256-kEqnNKZe+SGPZXevs1XXuujfcLgl1gPBqgZiTXshc7c=",
+   "pom": "sha256-1iz38quYx2tjOcqyzFtVi6ll3HrbnPeeoqFK554/Yrg="
   },
-  "com/android/tools/build#aaptcompiler/9.5.1": {
+  "com/android/tools/build#aaptcompiler/9.5.3": {
    "jar": "sha256-A5lt82CC8Q8cce5X/XU9RZNbyTUuYpUpS0cq3v/rNcg=",
-   "module": "sha256-ONruelafLeq0iPWQ7dfB3Sp6RWjNRkeD0Zem6IrrYL4=",
-   "pom": "sha256-6bH8TkVeLY+A42qiQRCcuEQH9mb+pclV2pZxoK4hxRQ="
+   "module": "sha256-63N+/+YEoO56bJJaOUtVrDZZFZR+GMpgbYVdcs0tzfQ=",
+   "pom": "sha256-Kd6VN1MEO+2192LJ4chayic+M4SGK/XAvR+YuFu38IQ="
   },
-  "com/android/tools/build#apksig/9.5.1": {
+  "com/android/tools/build#apksig/9.5.3": {
    "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
-   "pom": "sha256-IMrCrXWj86IV3nJf3rwMmHAxexHctDCRRCzlyo1/cJY="
+   "pom": "sha256-lEQjajfJGXEdXHuUlh7v2nuOl3HPsqI1QwEUKodQycs="
   },
-  "com/android/tools/build#apkzlib/9.5.1": {
+  "com/android/tools/build#apkzlib/9.5.3": {
    "jar": "sha256-Znounf/1br0ttE2HRZ1mGFhXnp6WY2XH74+GHbPWMbI=",
-   "pom": "sha256-QHdKxruf8yesa4MLwYnfD7xmoJ/ZwJZo66RQEdMXUoI="
+   "pom": "sha256-MMAefQysvBVohCeggZ2wlxoDRRuhfK9GhR/GRxBgLuc="
   },
-  "com/android/tools/build#builder-model/9.5.1": {
-   "jar": "sha256-d/qYSOniVISdd2BVvOLd7vPrl0bvk/Fkn5bLwahMdSg=",
-   "module": "sha256-pReY/4eZyxaq1SbHLny76cBYE7GTCAvdfr7x7V4hnDs=",
-   "pom": "sha256-SsAcjdPXFuvlz+o0YAISVrFNymfy3ZXglSkgrxEFVMA="
+  "com/android/tools/build#builder-model/9.5.3": {
+   "jar": "sha256-rnD/cfP9XwR3mrUW1hB8yNGcHgfJXNQ347yOajrs21w=",
+   "module": "sha256-XqIeDdEXM5Q6wRlwo28WnlLkj+aSIBshRVjHhgh+nnQ=",
+   "pom": "sha256-eETIK7QtCR26KSbKOVK6qTc3nLzdWYzgyTksNmspqqM="
   },
-  "com/android/tools/build#builder-test-api/9.5.1": {
+  "com/android/tools/build#builder-test-api/9.5.3": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-Q3XpQjlaqcK5c97spQlH2rtbuqOfRgFGvlPIru6Xh9g=",
-   "pom": "sha256-vwSj/1Jp52h8qnPoMxbaq5xxUDDMHDo+Ld8JJRB39ic="
+   "module": "sha256-r1PZcY9ri34yXQvCm2yzBwDgIq+2KFlUQXAA3H9KaaI=",
+   "pom": "sha256-GDRiqV66G8sicKIW/92xrwfhsPw0E86TlIOuydayyIo="
   },
-  "com/android/tools/build#builder/9.5.1": {
-   "jar": "sha256-lmMoDcqn9M/Gl7lNbuD/XZ9NELx23wguT3NtpLCQyF0=",
-   "module": "sha256-lWN3j5ramrHrQs4MtIWxDDgAXgePWSBhPOpAP5KfWus=",
-   "pom": "sha256-p9pRphOsOlyZC/q50oYg5MZW5dy/Xy4LpOOIDumeSVI="
+  "com/android/tools/build#builder/9.5.3": {
+   "jar": "sha256-hA/avUk/YkUlOsmqT5Rw3ylZ9dIzVWi1K6QZBMaeJec=",
+   "module": "sha256-1D+oljWIDnaulF4h97fO0mc5YI+hVl0UJCsceafizfc=",
+   "pom": "sha256-a/4EhQTozDe1h8IWLKtihePDDFyCO+BQWvHgCD/ushQ="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.5.1": {
-   "jar": "sha256-4VOSQknSM6VxrGtDLCScVjnR/MucrMWJ9Dz/611OE/g=",
-   "module": "sha256-M+i04AU39x5VroczamjecaPBcW4m8D0Rbl+XpqOQWWs=",
-   "pom": "sha256-UuUagMdZEPocNC9/b7URsX+M/86Wx2aCSFRSBiAw270="
+  "com/android/tools/build#gradle-api/9.5.3": {
+   "jar": "sha256-Hq1rTA0PGJR/BtXwjxrt/aJfjtlohtjWZw8wOTDQP/0=",
+   "module": "sha256-d19YS3ImVxFTfwh0f42vtvZbKRwuy7mYD6+rBZOKL1U=",
+   "pom": "sha256-lPmG9NvSG55Uos8FMVV/0bX5zhh2fn6yEJGh2S1WzBQ="
   },
-  "com/android/tools/build#gradle-common-api/9.5.1": {
+  "com/android/tools/build#gradle-common-api/9.5.3": {
    "jar": "sha256-TQugeyV4dcpjgTFv9GOnb+6q1vs52BC6J9tt/okGZ6M=",
-   "module": "sha256-Kk6r2c6OE2ac29ahMC+hzt8rt2UDqBJhnwssWheWpl0=",
-   "pom": "sha256-GoObddx6a8NUKwPM+K1KyqzxZFl1EEiAssKJwdagIhc="
+   "module": "sha256-Gg5XndZ5GdbhhBySDlNJqBSmj7m1MYJ5q47+hKeorxI=",
+   "pom": "sha256-zva81mYzc40Pv+tXApwYkh0fL527U7IMeMjALYwFg8Y="
   },
-  "com/android/tools/build#gradle-settings-api/9.5.1": {
+  "com/android/tools/build#gradle-settings-api/9.5.3": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-+eVgcMSJd6vtZgIMrl3lR/ZfYByRopeT3+cuudn2qOI=",
-   "pom": "sha256-5Rg7qcQ5/Jch93Ko96UtZYbhSMZmrxJNL73eXb9Fu9Y="
+   "module": "sha256-tuW3Z+elhrQIIw24IUhdlCls3FFuM0FerKh2tXx+Elw=",
+   "pom": "sha256-GawI1BP57sCPB9rA96oJGi6uJxt+CazOYK1AJmIJsv8="
   },
-  "com/android/tools/build#gradle/9.5.1": {
-   "jar": "sha256-n1A7T9tOIjTRg+VsJallma8dnfR/IXGqYcxZVQ3zVP8=",
-   "module": "sha256-NpZhkzy37iz8gM8krOvr0kjuDLKKJwILU1c8weiy8AI=",
-   "pom": "sha256-J/ecVIkNhwiTI5aW9hNqQCYAG1xZvWur8s1ukMD1Ow0="
+  "com/android/tools/build#gradle/9.5.3": {
+   "jar": "sha256-H+NZ+OnNnc2NVMT2VH5DokzzqWgGTjR1WkcsTrQQrc0=",
+   "module": "sha256-2z1bBcZW7EA5bv/hKTKY4rExBOMWxLy2oZ26+tjIbQU=",
+   "pom": "sha256-3uKa3oK+0gPdfxEa32Ec9fR0jfG/fSZzi7TdxqAXdww="
   },
-  "com/android/tools/build#manifest-merger/32.5.1": {
+  "com/android/tools/build#manifest-merger/32.5.3": {
    "jar": "sha256-12qEpW5N0eXSnjhipaYDqNWyng9/CfjiLKXueBHZUV0=",
-   "module": "sha256-l1yXFhuwvPIdOymjf1vpkRP1JLoY5Z8ndMjs68eMwPQ=",
-   "pom": "sha256-3TCq299HEhMtqaoMmYxGQZwh9sM1eGVXr2Neor7hn60="
+   "module": "sha256-rEBizr9oUgJSLHSUQKpd8o3Va1x9w22WIJX5VWJQwWs=",
+   "pom": "sha256-itgUujTPfOQAL5/38o/2ZMo6QfU9bdu2JiKrfQ5EvgA="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -1601,26 +1601,26 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.5.1": {
+  "com/android/tools/ddms#ddmlib/32.5.3": {
    "jar": "sha256-qBbVuxIHf8syDJSc9GlWqD5o++uRVYGGO3fw8lInHWU=",
-   "pom": "sha256-wpBXOIvNe4jwPIcB3JqtzZaMEX81XXpp20/8Yu9Yxyg="
+   "pom": "sha256-J6LBsKdpQZaBpY9JfmqptlfvIOuR1k/96jKYCXE7CCg="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.5.1": {
+  "com/android/tools/layoutlib#layoutlib-api/32.5.3": {
    "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
-   "pom": "sha256-7Zk961UJthcI432sTWdsKVv+D8AG87E35LCxMoamMS4="
+   "pom": "sha256-o48RbLkGNu51ZQL85mV46XOVmzUL6l9V7QnB3h139RY="
   },
-  "com/android/tools/lint#lint-model/32.5.1": {
+  "com/android/tools/lint#lint-model/32.5.3": {
    "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
-   "pom": "sha256-eKHoy8pwxL55uSc+fmhg+y3n9avtM2fOYmUYKQn2tjA="
+   "pom": "sha256-K1IJoeUiZsx3glHBp8eWT2JcinbQ+9rl0NC1MNedkjA="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.5.1": {
+  "com/android/tools/lint#lint-typedef-remover/32.5.3": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-0WVEqnVvHBMU0HXmverGfWNm2LQVghMO4SPzsPzNI7c="
+   "pom": "sha256-Jg1h8VFCA5oTjK5mr8mluu67v23oucikrjK0m7wSO0Y="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.5.1": {
+  "com/android/tools/utp#gradle-work-action-api/32.5.3": {
    "jar": "sha256-9JtoaFMUH1i/NGUdSS78zEq6xd4EmrrB+ZEHuHRyPCA=",
-   "module": "sha256-+s7JadZ+TaIguQu0JNhQ77tRGhh8ryME4XYsaoijCBc=",
-   "pom": "sha256-fOmIXZQEWQdGtLJRJIHcK6x3MxZtyx/A3EdfVPgyBlY="
+   "module": "sha256-C+3ClH2ucuvfjA76U0agPkZ7jhx5xnmOH9y6HH/sqY0=",
+   "pom": "sha256-iYghtaBkaOn4Kgs3liPGc35W/QeraLuNaj7yBLtSF5E="
   },
   "com/google/android/datatransport#transport-api/3.0.0": {
    "pom": "sha256-FTe+vUTaLrfjvnP8QlnhEW8qaKUwX0/iPGzqmm+E95E="
@@ -2298,18 +2298,18 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.13.0-rc01": {
-   "jar": "sha256-X/IO8hXPW5sPzgM3ZRNW6ttS1ADJV6sezx4H0gFs9eg=",
-   "module": "sha256-ols0vcdb88XcHORIqzfjVjPLduA57uVtyXfoNB8w2uU=",
-   "pom": "sha256-qQOxksmylLy4HAYBLt5yWi7muX1hChXaJZZYv6w1LvY="
+  "org/jetbrains/compose#compose-gradle-plugin/1.13.0": {
+   "jar": "sha256-+UmoIiC+XvylxZHh7sUUo5kkbusFJv+RZButlmVz93Y=",
+   "module": "sha256-eWsLFxww4prGrIEbJGCdoBadFps243B59uLNrlTDnvU=",
+   "pom": "sha256-10u1n4KX04tfIfCtdQqGlxCKyIOR92OXpBDO9CfBSmk="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.13.0-rc01": {
-   "pom": "sha256-ChvxdnPzhi+BGTqerUk/V6s1eFBhGc76u+U4FHMxUhk="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.13.0": {
+   "pom": "sha256-TOrP442g8Yxd7nVAK0y6DyrgIbNEn4SLXcsqmtAmwz4="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.3.0-rc01": {
-   "jar": "sha256-mpIaIiyJUgMzg+PzQXFORPCYE38B5PQ9QzcrmnBiFhE=",
-   "module": "sha256-JZ7peoC5AcAnN+RoN+69hoEwaSdeth3vyuk448dRA4E=",
-   "pom": "sha256-fCmem/2ilpvtj8cwliLScTTEC9ZrWmMb4WcTrEnv6RE="
+  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.3.0": {
+   "jar": "sha256-+i7O2TZxM+wf4BwOjB1AGyqssdYGDRIFnSa0A+Q3pyA=",
+   "module": "sha256-iyLfZwQCaxK4Fa5nlCK7VbCKz5XpvUq1fLXNbDZ32+g=",
+   "pom": "sha256-6XRmpEpUa1DbiH1toTnfbtbnNhnAaB5l0FTWj6jLq2g="
   },
   "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21": {
    "module": "sha256-57xh2r1DgfSo9Tx74wv7XMzZca8n1Vt8ObCjeyi+8k0=",
@@ -3920,25 +3920,20 @@
    "module": "sha256-2Iqmh4tzwEDfPCPzyfzrjb7ES/yMJ/qGenZJ+Ls1CMI=",
    "pom": "sha256-o7L3R0qUe4OWLtoV8Joj8AodTgx24f/fO6YcAYJkL74="
   },
-  "dev/nucleusframework#composenativetray-jvm/2.1.7": {
-   "jar": "sha256-UHU62jS/nWaYUzhnQXUERIlLIu8uoKsc0OIrPnJuhv0=",
-   "module": "sha256-o236/CMSyIV7G6G87+xQw9siWdwAKyC054AsKcy4Ih8=",
-   "pom": "sha256-+AOt1NYE3FtuGaRr4mxniqqHIvx8GTZknoNOCT6+YbI="
+  "dev/nucleusframework#nucleus.core-runtime/3.0.4": {
+   "jar": "sha256-fciI8N8UuegKlZdkkvZOqYPA5rnFQOIQouMzWTY95SY=",
+   "module": "sha256-G9wDvKxQyzm0KDjrRYZUyLlgItyq3KdcVoCghAvHres=",
+   "pom": "sha256-ZXxnLBqXfdLijxyNeN9mJW0J91Q2KGKXATY2Uohc84k="
   },
-  "dev/nucleusframework#composenativetray/2.1.7": {
-   "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
-   "module": "sha256-UWwmDQ81rGXS+w2bBdYmILJySYZF2Xok2uqoZr2aXw4=",
-   "pom": "sha256-mNsyEfgIaOY1vFqeVOlAdSJFiOxA+mXtDZTwsQZpT2w="
-  },
-  "dev/nucleusframework#nucleus.core-runtime/2.5.5": {
-   "jar": "sha256-6pWqgnmNkNSJiFJlIPLszObcXRCw1mvEhlYN/igXbIo=",
-   "module": "sha256-/of53YZST/aXzdW/DJ/44wpCGc9llvxa+3mz93pLS/s=",
-   "pom": "sha256-gqYCjDLTpyMMucgbGDBAo1sRd9p5SB/Ci4UtMNIXCd8="
+  "dev/nucleusframework#nucleus.darkmode-detector/3.0.4": {
+   "jar": "sha256-N7IkgRQOLXEat98vHUU8fHP5yZCOvhwQQMxEMDFr8q8=",
+   "module": "sha256-WOkDVEGZV5afKbcBkF0vE0S+Q2sX0zT4Hnuffl12yaM=",
+   "pom": "sha256-HjWoAsulaghapj0/K6TDFmjso23RpXGIfI0mJGoegm0="
   },
-  "dev/nucleusframework#nucleus.darkmode-detector/2.5.5": {
-   "jar": "sha256-Pmnl0Lb+S2d5oaXzLQqSHfbjjLtlaw+mW1gs8zVoDLU=",
-   "module": "sha256-MEvqtmqh3/Il4RNmKEgKqYqVLZaUEQB93LbC16dGHaM=",
-   "pom": "sha256-S7hmAi5lZfKx5LvPIPZx1zTMOQqMOWU6WdYcDgF/nVQ="
+  "dev/nucleusframework#nucleus.tray/3.0.4": {
+   "jar": "sha256-g3Z28epapBm1TRsMhJ0HOpZCG8UdiimcAwlwV+sBIjg=",
+   "module": "sha256-f1NBCSBx/P3K1jwV+FwprGiUwjYI4Vv04S6lVVtJnfQ=",
+   "pom": "sha256-PwJDWtWLTTik3RnyAOWz8ZtjZLhoj+3JmNn4+YPt+I8="
   },
   "dev/snipme#highlights-iosarm64/1.2.0": {
    "module": "sha256-QexcWB45MRJFxLjKG2h26JzkSHC6vtWoHrS3Xl54TeQ=",
@@ -6098,52 +6093,52 @@
   "org/jetbrains/androidx/savedstate/savedstate-compose-macosarm64/1.3.6/savedstate-compose-macosarm64-1.3.6": {
    "klib": "sha256-McTZWBoihdFhzGaHnkirowA1N+YinWehKm80o87UsqY="
   },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.13.0-rc01": {
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.13.0": {
    "jar": "sha256-DPpNXbRz8w+PJRd/owHEaBz4WxS4VwLX7KbNXas06KE=",
-   "module": "sha256-8EKBD+3daaHqX5hB90YhWaFNl4i5eO5wnLtWjruSmbU=",
-   "pom": "sha256-hd17ArmTyt4iRQNkriw/JGx06O5qiHTURoH2EmT9Jh0="
+   "module": "sha256-XrST40uxUQaXfzjOWeoRWVA64kSctXiliy6CIkuxX+Q=",
+   "pom": "sha256-eciZhmRdSfNVsunJ0coJGbLxTn279vBv92/NuQSNDJA="
   },
-  "org/jetbrains/compose/animation#animation-android/1.13.0-rc01": {
-   "module": "sha256-zF7wY1nC/4xHwZyRf/wknn6KL+DkNfeAV7eDmlBPSd0=",
-   "pom": "sha256-qLB50fXBh90jGv0XLV+JstRQx/A0/gwcZsABb/S8Nc8="
+  "org/jetbrains/compose/animation#animation-android/1.13.0": {
+   "module": "sha256-uZXYymj1oZBCpWNg67nzlSNARW+4H1/NE3Z+eOZPvN8=",
+   "pom": "sha256-fVePDY+4F+TESU8Iqt/leiEjVXRTvvLcYQLq/t59scw="
   },
-  "org/jetbrains/compose/animation#animation-core-android/1.13.0-rc01": {
-   "module": "sha256-lOeZ31DmfNSalZBkFcQESdFQIe9+oNtXFVPtUNrwBrI=",
-   "pom": "sha256-KKoXiK7a+f8xXL5n5omIgpPcU7TnNUWWhWdE+ERSbTM="
+  "org/jetbrains/compose/animation#animation-core-android/1.13.0": {
+   "module": "sha256-gjtiX5ZRS+uE88/OMMfK4B5Tlv5E48/B4NGjXapaV7s=",
+   "pom": "sha256-Yt/9iPV+e0trvKS99cEMZIu3QTxfQJ19gTR/x8deOJU="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.11.1": {
    "jar": "sha256-Gzr40gYnsBEB2Cf3LibbrczI0hLA/8DAL/Km/JZ6bKg=",
    "module": "sha256-RcYWgKu7S0Pjeu6AGADn+McNYQVsbhHNOAZhSiMEHmQ=",
    "pom": "sha256-z3Gjr4mGYDoAyTVLm3Ql8zAfGfm4Q2C4xPsQCQ4NXW8="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation-core-desktop/1.13.0": {
    "jar": "sha256-WBNzTVlr/0NM4tQ1Cv7TCHDXCKQj6YceC/Y+SEkeQ0Q=",
-   "module": "sha256-ATSUJIYzc0Dym3foAWyB7UYpidTm9+SsvwygLD9a1NE=",
-   "pom": "sha256-e5J4dOVea2kNawlV84j4dHJA3BiruEHVGPx0xR244VM="
+   "module": "sha256-0eX8JtGT+8LgnKWOfMk8t7tihBZKxVXyh5akHPT3/zc=",
+   "pom": "sha256-x94Zh2QE9NVL7eP0IwFbJo3Gw7nVBrTatFR17vNBd5s="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.9.1": {
    "module": "sha256-hgdAqi8Icj+Iq5y9pDwTI/0Dbvfdw11tURa0ZDnAROc=",
    "pom": "sha256-1VVL+PdDa479M8WdaENtV8T0woD2wK+oqBRDrGtGV78="
   },
-  "org/jetbrains/compose/animation#animation-core-iosarm64/1.13.0-rc01": {
-   "module": "sha256-9ThPnbvfn4LON9PdkX93MS869e8Z4r8A43NHummY6dw=",
-   "pom": "sha256-gx+iNxo1R1YIXJc5vv7SBtkSwKT9w9dvZ1KnW/T/Hvc="
+  "org/jetbrains/compose/animation#animation-core-iosarm64/1.13.0": {
+   "module": "sha256-pn7OoRrdGfu8WL/F+cBx/Bf3/Lu/896eRbKW7oYl55k=",
+   "pom": "sha256-/HPFfWF78ZIuLlhTNVA0bu8WbYFsOgv5+duKuH+YcgA="
   },
-  "org/jetbrains/compose/animation#animation-core-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-core-iosarm64/1.13.0/metadata": {
    "jar": "sha256-aN+Dc4z81YCC+Qi80XIQ2lbyftHQQDimUGo/Th+Chck="
   },
-  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-1+SI86+Iq+Lm6Jj+3/vU4MDc70Biir6+sOLnMVftxHU=",
-   "pom": "sha256-1sneCu/G/YFgZC1aJbA8g21M73+QMqB4t3DWSTx+vlc="
+  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.13.0": {
+   "module": "sha256-ixnsGzpHr3U1OjiX13uKxbdz2bKoFQ3AJklKF0KTwNI=",
+   "pom": "sha256-x7fEHwl6xDX5Z17kfdAPcxY6Qef/S0J+sTLfFQty4xg="
   },
-  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-core-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-aN+Dc4z81YCC+Qi80XIQ2lbyftHQQDimUGo/Th+Chck="
   },
-  "org/jetbrains/compose/animation#animation-core-macosarm64/1.13.0-rc01": {
-   "module": "sha256-07v4TyeZYqiOuDsflRP6eU7dzpS2kaJbmG//O3QVQn0=",
-   "pom": "sha256-hY3kvDPBcbzi4mXZ+Ae7Wwl2JPUONAy1v4Mfg64YW2o="
+  "org/jetbrains/compose/animation#animation-core-macosarm64/1.13.0": {
+   "module": "sha256-kYB0AyFcEqv4cilP5/3uIxyXJB65e8E3P0hXNJt3ZS8=",
+   "pom": "sha256-9a010a6+/2euO8fkP5SDfAhlnTKvvCW18mHLc2Kq85w="
   },
-  "org/jetbrains/compose/animation#animation-core-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-core-macosarm64/1.13.0/metadata": {
    "jar": "sha256-aN+Dc4z81YCC+Qi80XIQ2lbyftHQQDimUGo/Th+Chck="
   },
   "org/jetbrains/compose/animation#animation-core/1.11.1": {
@@ -6154,10 +6149,10 @@
    "module": "sha256-kSYfSyMzvogRqXAZz0Mj9xdVhOOSfoAlusGS+D8pGos=",
    "pom": "sha256-oA0LyjVKxO4eCFgMca5z1IGrjsJa5Xm0Qt4hFNzpyTQ="
   },
-  "org/jetbrains/compose/animation#animation-core/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation-core/1.13.0": {
    "jar": "sha256-8VfDdquxgMbIZLaFf1cA1Dig+ZZTV1tiSqE/beZlJbU=",
-   "module": "sha256-Yll8Ow05qNekIIuHe1SeidHLFReFgyv8FlbbeNy0g2U=",
-   "pom": "sha256-Po6cmnfCIGzddLFeKr/VNOxOim8Z6Ex6JzuWfq+/5DI="
+   "module": "sha256-CxZptXzKwyfSn8/TM0SMnzByP1SfzR0c2DjpPIvNVVI=",
+   "pom": "sha256-HVak8crDhXbienrZ+rWr9A7ow8p0r/LJj028ytIOnKs="
   },
   "org/jetbrains/compose/animation#animation-core/1.9.1": {
    "module": "sha256-sLNcaXIN2EWqMr9DTUyMalYOE4elIAh0jvlGeJSOoyQ=",
@@ -6168,45 +6163,45 @@
    "module": "sha256-Xspxyb3gALsU4gUE5VfMPUzoVZdEpiowMTTdCyImKsU=",
    "pom": "sha256-1cmnfoKnK6vZ+nAcHGdj76d5LFvxdIo2QCT9r8ooOXo="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation-desktop/1.13.0": {
    "jar": "sha256-Uo9iZwrCRM1zZ3vHvEmbGFpsT+ZzWMS0DlzgaZqUwqA=",
-   "module": "sha256-zGtgg+FDK2SOPQugGN/ARraaWzKkPnLEKwGHTI0Sjgw=",
-   "pom": "sha256-qK7oLUwcaAk9CAHsNVPZOpJmtxaoc8/fAaG4aOg+YUA="
+   "module": "sha256-wTk7M21GXDZmiIXtvNyaEXU1UVSw9Vv8TrWEs/2PhFU=",
+   "pom": "sha256-l3HV6OgfCr0ylPjlU44jD8doDsr4mNzY/CaKPf4Ynow="
   },
-  "org/jetbrains/compose/animation#animation-iosarm64/1.13.0-rc01": {
-   "module": "sha256-HV4VMtVznd0x8WR4lYssXRrLQku94YvsBoOfuKMpQyk=",
-   "pom": "sha256-J5Ltf1OU8fJTLkf21WCsTDo4WAOz4cBwUg81ZElhSSA="
+  "org/jetbrains/compose/animation#animation-iosarm64/1.13.0": {
+   "module": "sha256-BP3wsnaktas/CX5q5jimxkEf5RH9BXGhL4ETLYmviuw=",
+   "pom": "sha256-comiVmy3tTgj60DekVH385f+6tH/XA3jWW9K0epkaSM="
   },
-  "org/jetbrains/compose/animation#animation-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-iosarm64/1.13.0/metadata": {
    "jar": "sha256-GTHFdZLgybJz3iLWu/LtLk+X73rUCSVjn+MyVerP4v0="
   },
-  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-OSfmlS3PTZsITNKxEnRcoWbCxVINncB1xkGPXCgwGBU=",
-   "pom": "sha256-7ubGzH/K2qorbTWR5Q3DM6PZhqvuOdJJid3yovCwVgY="
+  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.13.0": {
+   "module": "sha256-CmghRUAvp3J7RaR9uIZewBUtYShVcnFQtQsl8UOa7ms=",
+   "pom": "sha256-bOzFZUSwTe5rPdP7NLwkCgGAOGfiyYCcAN57AOSQZE4="
   },
-  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-GTHFdZLgybJz3iLWu/LtLk+X73rUCSVjn+MyVerP4v0="
   },
-  "org/jetbrains/compose/animation#animation-macosarm64/1.13.0-rc01": {
-   "module": "sha256-3qcMdB+TeeaCU4BveY8/SaTn5QlQHqeVudhrL6YzdAg=",
-   "pom": "sha256-IO60NbLrQF9YTWf5BQjcvkSgCREgBWOugDIQiny1kf8="
+  "org/jetbrains/compose/animation#animation-macosarm64/1.13.0": {
+   "module": "sha256-Lk5zkkBvnAEKEHjwpCup9XnzRGZGGdWnlBfDytmh+nE=",
+   "pom": "sha256-dTWiG6atq03QuJWiur2PRfx9qQjAakYoaEQpB6dyHR8="
   },
-  "org/jetbrains/compose/animation#animation-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/animation#animation-macosarm64/1.13.0/metadata": {
    "jar": "sha256-GTHFdZLgybJz3iLWu/LtLk+X73rUCSVjn+MyVerP4v0="
   },
   "org/jetbrains/compose/animation#animation/1.11.1": {
    "module": "sha256-hddIC1HSPOPPHTVqZMIzXWdXZxVOXvlsfzLq+o8OsIs=",
    "pom": "sha256-d50b/Qi0HKFp+g7M4fRQthYgM7eAZ0vlgRfhgBxRqz0="
   },
-  "org/jetbrains/compose/animation#animation/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation/1.13.0": {
    "jar": "sha256-+mYKVtUE6MmapREj7rzJsajSMKNv+6jEn0YwKGMKf7M=",
-   "module": "sha256-0oR8PHOtPT7tAw0cSfTdtVcntGKEl/CaAAhsCM2pU9A=",
-   "pom": "sha256-sFo+Ch6xnM7Z8Q6hIvJ+Kfk2P/YoJF7bni7L5pWUUrY="
+   "module": "sha256-lH6tE6AQl1uI7nFeuQbBXc2R7Yyj7Lszg8coFc47Lf4=",
+   "pom": "sha256-EweLcE1qnLU/uIt9W91Um4Qy9QqOMuIhIVc6ZjVlGtg="
   },
-  "org/jetbrains/compose/animation/animation-core-macosarm64/1.13.0-rc01/animation-core-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/animation/animation-core-macosarm64/1.13.0/animation-core-macosarm64-1.13.0": {
    "klib": "sha256-VV4C5LYMT0rHOPD8LrKSKH3rK14gqHgWbnNtPIOuWW4="
   },
-  "org/jetbrains/compose/animation/animation-macosarm64/1.13.0-rc01/animation-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/animation/animation-macosarm64/1.13.0/animation-macosarm64-1.13.0": {
    "klib": "sha256-Y3zlBt2W+n8/e2D+I+RXtqzRqUzr5IU/3c3v+FEVkoA="
   },
   "org/jetbrains/compose/annotation-internal#annotation/1.10.0": {
@@ -6227,58 +6222,58 @@
    "module": "sha256-Zr648cP02SBn/9YViufb8WeZlOB1RM6NNMSpD3fZsfA=",
    "pom": "sha256-Pt165cmCi3TPEev8QyhpdWSiDIcELs9u+/SbSJfaVMc="
   },
-  "org/jetbrains/compose/components#components-resources-android/1.13.0-rc01": {
-   "module": "sha256-Z39sPd+FwvPFC7d/YLlX9l+a+o2rcnmO3PBin2Xj1u0=",
-   "pom": "sha256-qdH/l5ccV8tUm/sOsvO15jTVwqKkEJWJdb5Gui+xiPM="
+  "org/jetbrains/compose/components#components-resources-android/1.13.0": {
+   "module": "sha256-1QBOMTvNIT32+VWFxuoqvy4vMVp7JyPqiIgCJmlcT20=",
+   "pom": "sha256-EzAJhMS/OqUScgsjcokutnEXWVv9lf1H9ZyO/dkaSg4="
   },
   "org/jetbrains/compose/components#components-resources-desktop/1.11.1": {
    "jar": "sha256-BeHK13yO3nkwrSEiO4GZMrcNetlp6/75fd8nL8GnvDk=",
    "module": "sha256-wg/4XvLT1WWTJUY5RD+AXD3gGygz4nsWcZ35SwQzUXU=",
    "pom": "sha256-B2F/aMr/i7Q5yzuD48EjjBSquPUmHsTDv7bPCE4Khzg="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/components#components-resources-desktop/1.13.0": {
    "jar": "sha256-UCUEE7kd0Tk9lWLkV4xmwIv3gC1Uu4Fb3FvwJ0qbY54=",
-   "module": "sha256-oJrN9iDPVtdmCyZQE7E4iAM/1cVn7L9bJ8u6/CBhjDM=",
-   "pom": "sha256-oBTQUGA6uxg/C4u+zIyxLheIL83NM48mjxBziJghbl8="
+   "module": "sha256-OWhv4GqoIuYfypk/knrmIIJ0t79a+xTWk9jsHMnOnLM=",
+   "pom": "sha256-+1BS8LGgfn61/0Kbz0Bf+4anNE8OwKNQqegf0uvn7Yw="
   },
-  "org/jetbrains/compose/components#components-resources-iosArm64/1.13.0-rc01": {
-   "module": "sha256-8/+ZogD40b1FYhGy7vSwonKCGTH5czQ8Q7EzkjR22Ms=",
-   "pom": "sha256-Fyh1gU3rY1tYGIDyOLYBRy4seuInOmafrj3RDyQ6Gmo="
+  "org/jetbrains/compose/components#components-resources-iosArm64/1.13.0": {
+   "module": "sha256-wLcizXjk22LviXslx4qt4H/27/C1vSp4T1BZfjCF/pI=",
+   "pom": "sha256-RQPIp9iC+OecewEh3p7OeyvRibG6r1FJD3DOwQS2S+w="
   },
-  "org/jetbrains/compose/components#components-resources-iosArm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/components#components-resources-iosArm64/1.13.0/metadata": {
    "jar": "sha256-FaqY8x4aXHhdeWt1N0L5yKuJkzHk1+Xb5NXpK5z0buo="
   },
-  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.13.0-rc01": {
-   "module": "sha256-vvWP8esRsonEVEVIw5DBl4WQfoNwHR3gNs+Shrhfu1M=",
-   "pom": "sha256-nmpDhi8ljgUrm8z1Ia24FGS8dIXsa/pwF2RLC3E2Pfc="
+  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.13.0": {
+   "module": "sha256-/jdZhChGwF+sesxh8IjgLfuojhmMAZhAZIKkL6ceR4A=",
+   "pom": "sha256-gA9laQapImzGBNzSM7Leh2zgh3rFFHpI33zPLkqBDb8="
   },
-  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/components#components-resources-iosSimulatorArm64/1.13.0/metadata": {
    "jar": "sha256-FaqY8x4aXHhdeWt1N0L5yKuJkzHk1+Xb5NXpK5z0buo="
   },
-  "org/jetbrains/compose/components#components-resources-macosArm64/1.13.0-rc01": {
-   "module": "sha256-z9tjRLMlAhtboUOianedkRe6uaKflL0XQvchlTBWdkc=",
-   "pom": "sha256-eq6//jvB/RRAmDyQo7yf0T08I+BhZgQkwkUYXmsLyP8="
+  "org/jetbrains/compose/components#components-resources-macosArm64/1.13.0": {
+   "module": "sha256-8t9X78txmKpw30fqPdx5CoHcHIt2uUiU4PE715F69P8=",
+   "pom": "sha256-fdZl6Tn6P/o5wLBHrKwWI+CQXo+zIvex+dq8osXgChU="
   },
-  "org/jetbrains/compose/components#components-resources-macosArm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/components#components-resources-macosArm64/1.13.0/metadata": {
    "jar": "sha256-FaqY8x4aXHhdeWt1N0L5yKuJkzHk1+Xb5NXpK5z0buo="
   },
   "org/jetbrains/compose/components#components-resources/1.11.1": {
    "module": "sha256-FY0UPT9BXVsn8nHRP4waqwbfl3ZeCTfyMO8H3Z1L8zo=",
    "pom": "sha256-cSuuPBIodvYHy1kelwhZtLfoCscNiahBgimEPY7fv/c="
   },
-  "org/jetbrains/compose/components#components-resources/1.13.0-rc01": {
+  "org/jetbrains/compose/components#components-resources/1.13.0": {
    "jar": "sha256-Y8d3aZ3ChlYlgCSuPSbgLfWr2R+MATyMZldke5EZRSU=",
-   "module": "sha256-0CclJqDT+NjkTZjOX3C/LOynA1/iyQvQB/3Kgfjjh+s=",
-   "pom": "sha256-WJTlfpAC8LRU3tWCUXnFOhsZ0WGdu8ps6iHliv2KqAc="
+   "module": "sha256-k7a8kgGKebvnFD4vRM0ANcrKfAvZk+eSVm0tTeEvwuM=",
+   "pom": "sha256-Y9NULFi5SkUpUXFMO3NHoDI3FkS3mMBkS0mUm3w9kmA="
   },
-  "org/jetbrains/compose/components/components-resources-macosArm64/1.13.0-rc01/components-resources-macosArm64-1.13.0-rc01": {
+  "org/jetbrains/compose/components/components-resources-macosArm64/1.13.0/components-resources-macosArm64-1.13.0": {
    "klib": "sha256-0jI2LE7RlvF9ZMc7tm/s48E0zZfoP6UH0TmnHQwkTNc="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.11.1": {
    "pom": "sha256-Ebr/6jiz4GofHTdpvVdWsno3pyASJE23finfNOpEyw8="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.13.0-rc01": {
-   "pom": "sha256-+fQtCUZzPqzFDKtCsBMlPBcDohBZdtXRhhkT4eiRwpA="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.13.0": {
+   "pom": "sha256-bPpHC6PLJEoxAfswY3/PyHvAJQdWRsJssbO7lFJicXQ="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.0-beta01": {
    "pom": "sha256-LRmCVC5HHE1YtJs12mO8ho0KgDVHfCPTXq6F8wWfisA="
@@ -6286,8 +6281,8 @@
   "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.1": {
    "pom": "sha256-H9Q2XorYZZKgFLJ/TF0JdLiY5dVwjf2tFwon3D74u2A="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.13.0-rc01": {
-   "pom": "sha256-KWfsi2+Y+66dUBiXPlS8QDeE6EmWwcJA2pYn3zgAtcc="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.13.0": {
+   "pom": "sha256-QJl5CKWjl3RMgnLb8b4VPIWO5cQqrzGiXk1m+W0mVhw="
   },
   "org/jetbrains/compose/desktop#desktop-jvm/1.11.0-beta01": {
    "module": "sha256-c5eItKwn86jZrU2LsY8YGj6cmbzcawDMCxn3e/mh58s=",
@@ -6298,15 +6293,10 @@
    "module": "sha256-L1zMciy73iVgOeMSEsAm9zGL5IU9/MnF3U4fwtxgOMU=",
    "pom": "sha256-lfOCogMYZh6K4DpAdHjqUKaRYI0nQtOnEPxqeR7O1yk="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.12.0": {
-   "jar": "sha256-ra6m7GMEIHEtz9UqNWtGrvYDEpyn92y6IEVpES+oDhw=",
-   "module": "sha256-WVpd1lji/3TyPmf0HzlW2XVi3zYe+IcTMB55jA4gSr8=",
-   "pom": "sha256-f1q0Cb/t7XoaZfAUsE4xBO8HfG/5fJa0xqaKr30v31g="
-  },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.13.0-rc01": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.13.0": {
    "jar": "sha256-zPdNYNbUirfYnsoozyh67MQF6dU2vsh3x25BY3maT1A=",
-   "module": "sha256-7liKB+NTwj99auM44NEt25ZftXftIQmOinCFqTHm0lM=",
-   "pom": "sha256-r22yv1Op/ODFhD4RBKBHQnZ46Uo6lsSTq5AERhyzfnM="
+   "module": "sha256-1O8K7CRcYzxKJ26EF58wDdrgVeIwO6zE/mh6wHemmAg=",
+   "pom": "sha256-OwRMBCH5QJZNc8wLgh8aly/Kw4CgNm9GncWN5L8s+/0="
   },
   "org/jetbrains/compose/desktop#desktop/1.11.0-beta01": {
    "module": "sha256-vgb7R5NR7+zKeAMNxeagEI2sSn6f37zMhuOEmpBZHkY=",
@@ -6316,190 +6306,186 @@
    "module": "sha256-91Hc17faBt+lcbSQJQ5+johwxpmegVieo4OjjrWb300=",
    "pom": "sha256-DTBaW5mD5ygF1YrGVHuDn4SkwIbC5cN2JvBQgz0rwD8="
   },
-  "org/jetbrains/compose/desktop#desktop/1.12.0": {
-   "module": "sha256-ujXZ/qXXhCWjKSvNKOvPwRgtdPoIxzt/vXYbM6P/0DU=",
-   "pom": "sha256-Isupzi3TKsvY1GhBumW7ZJieeP7VbOLCEdm3+yWMwbQ="
-  },
-  "org/jetbrains/compose/desktop#desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/desktop#desktop/1.13.0": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-ssdteb9YQCsmrCjyKkcqoXXJhHJSs1dK4zter1RIHDU=",
-   "pom": "sha256-w676z9NStgH9nbopvBPHU01CjS0DEQMQoFr0AhTHOHw="
+   "module": "sha256-H5N/6QwR+AIdKiEfYEIyvNRsK8ohEJBd1Kp5nWQX3HU=",
+   "pom": "sha256-3PrVQdPAq+5vz+/kMZ6Rr56Ex5sSGkXMH8hSt46LwlE="
   },
-  "org/jetbrains/compose/foundation#foundation-android/1.13.0-rc01": {
-   "module": "sha256-90ds3w9kV9BGFWWd0e+mGFjqNX0fu0CCQF3KfjTNi9g=",
-   "pom": "sha256-u5WgKz6kiX1ARGFnRtfj9k1pFkxZ2kt6OfN6XoX3WgI="
+  "org/jetbrains/compose/foundation#foundation-android/1.13.0": {
+   "module": "sha256-rVlHmAQJk4YWbI2akfTGTqXy5bSSHEIJt2CcH92HUXk=",
+   "pom": "sha256-MZkGfg3CMo1Cfc1QN2HC/2MmVtzIC4+rMKBUah3IGJA="
   },
   "org/jetbrains/compose/foundation#foundation-desktop/1.11.1": {
    "jar": "sha256-MmAWU2N+R8xEL6d8nl3ZWlV6BTOlMEulIAzHLFZfB0o=",
    "module": "sha256-MYn6H3Eb30h5ewnt7DbxxEYDG21s/HiULXJY3wFH7bI=",
    "pom": "sha256-OkA9BQm/hR0p7LqSdJW1wmn+sQCYXBcfdjWF7uIAtWk="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation-desktop/1.13.0": {
    "jar": "sha256-eULRLnFd36xgHfLplK3e+ViRVmXNL+s2zMAHQpfgHDg=",
-   "module": "sha256-Uf6MQrr2v7nQgb0+Ta7M/YGTiji9NyjBn/6avV61yUo=",
-   "pom": "sha256-IBJKsn9sOikV9Jc9fqWS3zPwDSgtw3WqEc6nmZtUlTY="
+   "module": "sha256-vgO82eEG/OTCiZ+263MorgvY+b6VB+gYrXwji9KV9Xc=",
+   "pom": "sha256-Ty1jK6D6FK6U3IjPREvS0wcLkrPwzhDlPcJRq2flodY="
   },
-  "org/jetbrains/compose/foundation#foundation-iosarm64/1.13.0-rc01": {
-   "module": "sha256-UhOHmoE7WItZtHaxqLhttZynPf8TKLUFGSxdID8QPhY=",
-   "pom": "sha256-SmpkBBJtCmOUtl34JpyOOW2pUoHZLXK2Zxf5cQVsakQ="
+  "org/jetbrains/compose/foundation#foundation-iosarm64/1.13.0": {
+   "module": "sha256-mh7sXEp0Nll1biMVVdul7U7x44ZQLisXQgwJ0i/Pge0=",
+   "pom": "sha256-FgfqTxNItkc2GETrunKoFP/wqLk3Ip85zRYEcdaspDI="
   },
-  "org/jetbrains/compose/foundation#foundation-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-iosarm64/1.13.0/metadata": {
    "jar": "sha256-rnUsQ12UGghKkxx8I6aT/t+b7gkeN5B9rWltcTH9SK0="
   },
-  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-ItnAYvszH3I7DF1ygPelpZCZ9hmjOtdbAxafd2irVr4=",
-   "pom": "sha256-OXzkoX0lFzeUawkjfb4RkPly9Tu4pMY6Vz51iIusUvo="
+  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.13.0": {
+   "module": "sha256-w0Xy0IJqf97j3ybWUK7+6Lm3ruPzBRFEaAyUAI3Yttw=",
+   "pom": "sha256-rbke2bcpKPhvgb4iV7c/UYLqpW74SrSTowue7CZPHOg="
   },
-  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-rnUsQ12UGghKkxx8I6aT/t+b7gkeN5B9rWltcTH9SK0="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-android/1.13.0-rc01": {
-   "module": "sha256-9aZsHrwb3gD+fhIkqhSYgSRnSktSJr3ckzrSTgt9vCs=",
-   "pom": "sha256-gCIwhtCLKQ3685Obxvdxxpw5dItkWWVuZhQSe3tHxPI="
+  "org/jetbrains/compose/foundation#foundation-layout-android/1.13.0": {
+   "module": "sha256-t3VvMFCPPVJcRFFoBbxt6HrwV2tXI89sU03JcnkRugo=",
+   "pom": "sha256-VyYR1U4kDMdwma71awylHyq0l51CJ4r2qQaon+cNVog="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.11.1": {
    "jar": "sha256-15kptFUh3/DHfTGEQSAHs7lpV1XIsZM9X/nk8ek/oTE=",
    "module": "sha256-0o6VTq2HvE4cIg0Tm8FJVUHBjdEWbK9U7cj+Au/OeVk=",
    "pom": "sha256-eQO2y+HHwzMm1B+6pWm5G60IKPCTeQNArkzQERkqhe0="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.13.0": {
    "jar": "sha256-Q9pJuVILG6S29LYI4v9o4t3f7uhyH6HEly9EihKo/Es=",
-   "module": "sha256-0AVCYIlnGx/HXZ3k/oesi7Vz0li3YoxYgJ7aMXDtNx8=",
-   "pom": "sha256-qpm5ZQxUKHxeU/5NyC8WMkHxbTIz35fug/2lNYhgWVQ="
+   "module": "sha256-aI89lscWCRTWnHvj3jsdKrARnRO/xRwDECBztgKky4w=",
+   "pom": "sha256-U7ws90tjRSwh1FW9X+Jy7pwNLGdeDwfujgGfqPJ74LI="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.9.1": {
    "module": "sha256-FU1HM5lj37fwIQFaFKC/ko49n4QLNINuByTwtWgUmGE=",
    "pom": "sha256-Af5xkvnXuA6PGpuHC8aLWXFLMGqwvuenFjyzdJ5zc1I="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.13.0-rc01": {
-   "module": "sha256-zfxYQ5QxgSCkI1KiJItRMlord7FYOJKXQl0Blx7PBqw=",
-   "pom": "sha256-5Gv+3XiH7RRt6OBYBmG/+H1wmuq7jYTaW/MIJZ7tjic="
+  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.13.0": {
+   "module": "sha256-1cAh73WSwH21xjiZaXHTt9XrpqgmWgynHFuasODji7A=",
+   "pom": "sha256-YKDsR5LYvq9emhxLKEFqYNwBZIeGQ5T0FYZvtWODneo="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-layout-iosarm64/1.13.0/metadata": {
    "jar": "sha256-VNDK0uBpHdGYy9AcpSc1NGWDSAw3saYH9Plj3yXIFew="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-iqACSeoSvn4e+1UmcWLxchKy9jE7be7cWAu+Z/JqjDA=",
-   "pom": "sha256-rfbbJi+X3a34/noNsECRaDjartgp0EKW93rR+TI57yM="
+  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.13.0": {
+   "module": "sha256-zaoL4RnxwC9AJTVjKy1VXnMDPB21m8qHJd3MInQPK98=",
+   "pom": "sha256-wv54pJXcfQQ/QphGOtGKX2FL4Rks7WI4BGDCqMWLB4M="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-layout-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-VNDK0uBpHdGYy9AcpSc1NGWDSAw3saYH9Plj3yXIFew="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-macosarm64/1.13.0-rc01": {
-   "module": "sha256-tk+oCWJgePKDKJlsw+c+2qb4xaq5RlGzQd1hZy8iRic=",
-   "pom": "sha256-Jqtrd4UU/sKB+uKH1BhgJUQWpo//+5KDNk6OPX3nd1M="
+  "org/jetbrains/compose/foundation#foundation-layout-macosarm64/1.13.0": {
+   "module": "sha256-ml6d6mLfI0m06If+rW+g9yAer6gQq/o1erKxHDVsjgw=",
+   "pom": "sha256-Y6pgzDyCUDVJXVP8g9r8R+W2WnnvUleYfPM8TnShPnQ="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-layout-macosarm64/1.13.0/metadata": {
    "jar": "sha256-VNDK0uBpHdGYy9AcpSc1NGWDSAw3saYH9Plj3yXIFew="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.11.1": {
    "module": "sha256-QuPM5CdYs9tRHynzfhhoD0wsPKbY/Zr/Pbar2Z7BJQk=",
    "pom": "sha256-1EJsKsBwAIzN/MPV/NGtBbC9xMu9+ysFRVWDnQHV9Kc="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation-layout/1.13.0": {
    "jar": "sha256-nQwcDtSqpIo/H53B0UzJ2QaAYGrXyEMLtQ0IJZTV7fY=",
-   "module": "sha256-0OHr9bpoRVdeIwJ3PzLz0NAfCWW+TPEpiVwk6Bk/Zuc=",
-   "pom": "sha256-qlloT46pnvC3LlgYjYqT+qUNS+zjSnPmVwe7vWkP5XU="
+   "module": "sha256-eaD7PAg1Rqy6g2fzv7gVuKDseHsDm6sEjqcnoYHXhgs=",
+   "pom": "sha256-l6f1eQRNQP3meKA10WDsPIC8GFOW5+bcoN+MqgyOxp0="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.9.1": {
    "module": "sha256-5I4B2ii6BVQk8sorcbbU5Ez9k8Dx70iTqlvZH6A1lHE=",
    "pom": "sha256-vN0xuwnu/6wZOkaTYYLs1Yeaqje4UMEactSPRY4SHZY="
   },
-  "org/jetbrains/compose/foundation#foundation-macosarm64/1.13.0-rc01": {
-   "module": "sha256-UfSUP21s/clUS3wbZ7TRsz7jc6wlZ9ofnl96JKXELdE=",
-   "pom": "sha256-Sp7DLtSdbW4CHqg688iDr7tfor9GDsU+r6ko7fqc2to="
+  "org/jetbrains/compose/foundation#foundation-macosarm64/1.13.0": {
+   "module": "sha256-0pWzHmEDrnA2tUW7/0L0FedubfPazVJrxau8ZjgLRS4=",
+   "pom": "sha256-CIcKBExdWDPHuUjznyD/1k3hW+yNxl8KJXbud0w9wu8="
   },
-  "org/jetbrains/compose/foundation#foundation-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/foundation#foundation-macosarm64/1.13.0/metadata": {
    "jar": "sha256-rnUsQ12UGghKkxx8I6aT/t+b7gkeN5B9rWltcTH9SK0="
   },
   "org/jetbrains/compose/foundation#foundation/1.11.1": {
    "module": "sha256-6/fS6fGq7hC1sUyJpTPIB/Di9YJl5mZlD3cq4eEM7JM=",
    "pom": "sha256-M7AOmYx1WEw3v5OSfg45iXySV2LBNVoDl3T6+4Ly7dA="
   },
-  "org/jetbrains/compose/foundation#foundation/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation/1.13.0": {
    "jar": "sha256-qPutbNMvngwyrE++Yv/mRT8KbokbobUeDlzjKdmb3SA=",
-   "module": "sha256-gv4Hx+dQKsKOLYKAwDEwtUtR+7Ff0qNcYHd40glnKSw=",
-   "pom": "sha256-xNgM8B108V92DYVEadtjn0yp6QNEPak5haPP3E4pDIg="
+   "module": "sha256-K1AQ+dFMvsdGmhKWCBqIoYPLDwoQeqoUQxiG4zqmTJc=",
+   "pom": "sha256-q+9atWiab+uU0xIowpJdUrXPMpVRgdW7zQ81Gb00NpI="
   },
-  "org/jetbrains/compose/foundation/foundation-layout-macosarm64/1.13.0-rc01/foundation-layout-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/foundation/foundation-layout-macosarm64/1.13.0/foundation-layout-macosarm64-1.13.0": {
    "klib": "sha256-WUplkklD2kktg8USiHZZHeSo0GpUAXWN5OkNroUM5zM="
   },
-  "org/jetbrains/compose/foundation/foundation-macosarm64/1.13.0-rc01/foundation-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/foundation/foundation-macosarm64/1.13.0/foundation-macosarm64-1.13.0": {
    "klib": "sha256-56IW49EgkavPM5cKlxVpzXdCDULVPniuk/LCRxkKdr4="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-agent/1.3.0-rc01": {
-   "jar": "sha256-4cqAMppdGzrloWYqoRsx6UrjSIjxLQu92e6gZU7U+Y0=",
-   "module": "sha256-Lll/DXhI9gShTFRKK2iIZ9UNweHfHUbbm72bO5ZSALY=",
-   "pom": "sha256-DP2qAMMlVS3y/Ox0vOb16p82t3YFLuMY4CXGpM5aEDc="
+  "org/jetbrains/compose/hot-reload#hot-reload-agent/1.3.0": {
+   "jar": "sha256-0qtw5To9l50nuWFfdS4CRgzScTURbsXhmcz5EkllDao=",
+   "module": "sha256-lJt+0RaIy46MdpwNVJ0tp7aYvv7UrSHZ8n9nYB8DTEs=",
+   "pom": "sha256-BDZewU40Jz6rxNLvL55GdJPN08AzEJT5qe7eA890k3o="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-analysis/1.3.0-rc01": {
-   "jar": "sha256-3MRbWAF4FXvMgi5YsiSps40q0+GqgoBw1AQfjNPM49Q=",
-   "module": "sha256-OVOhIQMl+xyV9kbNxDb9hDJbOh2wRri/wg/Eg5j8DKI=",
-   "pom": "sha256-Pl3fC93tLjuQES/RL1gi9N+IRK9z+YyB79hoI0wDSNs="
+  "org/jetbrains/compose/hot-reload#hot-reload-analysis/1.3.0": {
+   "jar": "sha256-dRR7df+eNZhyR1LZaUIKQZ5oAVCTaiDbcFucdt8AY8c=",
+   "module": "sha256-Ln9EOs1csAKyqVL8jv95C3ZqraVSei+HoEAOEphvLgU=",
+   "pom": "sha256-DjCiWeCRQSFq2CCP7jZ7+de/PVIHM7LdDJ21Tvy9ofg="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.3.0-rc01": {
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.3.0": {
    "jar": "sha256-9QbjmAxn+HbJUUvgIJW8rTvv969P3tu/WXlD2G3wcPM=",
-   "module": "sha256-DSSfIIsAINYcQyMYd3yegsaXlvLUvWAh6WiS9RaDsjY=",
-   "pom": "sha256-6ARSAu/Q/8EQreb5pgs+jpmS4dqRK/IVacL5auFU3AQ="
+   "module": "sha256-YZlDIiB89xOxXSlNDae6wDKS1BRpArjp0Y4DqN4FLDA=",
+   "pom": "sha256-WnKHWgJYzOhYlGXO1JP4cwxxZ3Py9eJYyJ+xV148Iv4="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.3.0-rc01": {
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.3.0": {
    "jar": "sha256-pegeEYe6ut0xH5a8FJtMNqK013MTrA5+kTybmRR3wOk=",
-   "module": "sha256-micsUCwzQBePN7MuhUXNisu5ExvUACr/4Qs5yQKPwZc=",
-   "pom": "sha256-GT4dfaN2xPp7BvffnmEuy64G74UCcoOw8NT8ppAIKc4="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-core/1.3.0-rc01": {
-   "jar": "sha256-UnVbTawuRXEjdvsqEFqPuehAmolauxGygLdQBKtWGcU=",
-   "module": "sha256-F9xhgoVxXMg4azHdenMDh+dvfh+U1LS/DaYa6ohAHCU=",
-   "pom": "sha256-X1NCwZ0jToLsRqnBQnzolq2kQ3ZSUofgGAiQC+PgQ24="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.3.0-rc01": {
-   "jar": "sha256-mxV2mDfuH5hSjWwqCbrdHZNtawBef7tkTH5gk9JgAgg=",
-   "module": "sha256-wvoemPDFneBBxPviDU6MYDc4VdItCalPNLbHFYajPvk=",
-   "pom": "sha256-vcGQUzFLzVa0aElXBUG0IylIhmuQsjen5DsqXLElMKQ="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-devtools/1.3.0-rc01": {
-   "jar": "sha256-uOuITUZl6SPep5PRVfLBtd9KHMl6ia+puKlWwXO66N0=",
-   "module": "sha256-5I4QzJNRTMDDNbxvylViIulSKJo6uQhQgqCDaVHhSmE=",
-   "pom": "sha256-epEVXTEn0hDQeI9ZjIp4JVIsSCr//m1FTaBELynwvbA="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.3.0-rc01": {
-   "jar": "sha256-zfL2GKsg0tN1uA8aetOy20dg+wljLJooVxlp/TGpn9U=",
-   "module": "sha256-UHCFTGdITwoXZxFTHJrBFM16LRMFegbb30QFGFUNuk4=",
-   "pom": "sha256-IGVHfoRlBBjAll+bzLGUxqoIjN61fR2a6oQdlQFZTIc="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.3.0-rc01": {
-   "jar": "sha256-BUPOEoQvo6Hy0RdsSnAkaXNxIxBxFz7yDSOS9pvTR3o=",
-   "module": "sha256-UJplJ3lG+Ew2/6Z6GTyTo9QC+LFZ0ub/OBSZE0KMC5k=",
-   "pom": "sha256-UIlAjp8364Ji3LqH73RpiaRTwwI0woJ2DjZQyfBQcPM="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.3.0-rc01": {
+   "module": "sha256-x5zIPDdBGCAGeoWxKql/iBFliyQfDrfGBJ3cRTjwUDw=",
+   "pom": "sha256-US42hEp2KwVwUOMDfDlQabHgSX3xs16Mx8Qx42N2reo="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-core/1.3.0": {
+   "jar": "sha256-ba9c1cMwhGyh/jslxSEjdPvCdnnKduSoaKk31nYH6+A=",
+   "module": "sha256-Z4Tk6xGzNP61hXJRddbDCNSXcr8V2JxcH7LF/Gji4Xk=",
+   "pom": "sha256-cAVg8n31xm9DCKaT2SW+9kie2hVuE9fA5J+0qc5GFmc="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.3.0": {
+   "jar": "sha256-Fl3DzmrTb1CFWcoAOGk0cBmYK8PQkC8RuYL1GQAoBjY=",
+   "module": "sha256-0NXaGM8ewMvGIpkpdcALvhKZJAJpK14g6B442+5Z9Zk=",
+   "pom": "sha256-gQz3ah04uaQKNrXJXnnH6s2P6qHiPXDTgT8IRbiGaxU="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools/1.3.0": {
+   "jar": "sha256-ELc3jHM+uQb5UDQAKxxJJ+tshGkuV0c6IgQ0V0lMVEM=",
+   "module": "sha256-1gm5hGE3JnpOK44PTd/oY4ync33HuqAUxWMoaiSQT6E=",
+   "pom": "sha256-xWgWJFoz+aXT9ChKPVZJTaFezk/skhPyfOqvXEeTrgE="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.3.0": {
+   "jar": "sha256-sTPEDnZ4kw13B8NMjgbgcZIMDvd0+cCMUiCGXEK05xs=",
+   "module": "sha256-mMWempthFU8rMp1xD0xUnnWRMn5e4bZEj9aqoVg1ZZs=",
+   "pom": "sha256-QJ/XCFaDMTOJvvQN4iio8RKh+023acAF0d9eOMwGVJo="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.3.0": {
+   "jar": "sha256-tq5kiRk6NBtnLRVuU+pqm5xDs/QXZMwiTpkqXf7SH2k=",
+   "module": "sha256-KwtmWCY85/0LdIX3uEsZ+AHUg6yFMt5B4tqSZGSBsWs=",
+   "pom": "sha256-jVyBA8vxi1A1x0Os+JaMvcKEyLEdcPT2cBS7X1ebG4k="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.3.0": {
    "jar": "sha256-VZULFPN7q8+qofWwGuOnuSICaK5Qdz3C6yYGp5NFx8g=",
-   "module": "sha256-iIQhdZwQvib+lRZUUoFvu8hSvLKTNVZuG99bE3lTSq0=",
-   "pom": "sha256-Wx7sal/WbY7L73P4JYxRB33G5BbDt02G6EV0DqYL+k0="
+   "module": "sha256-HX9JYKWpmMi5D0NUp5wwvSvD6izGV6nR2P1dzQWtX18=",
+   "pom": "sha256-4SBuM3Tg/X9qKOuswfRfhdOJucM92jPbPu5wYd2Tbls="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.3.0-rc01": {
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.3.0": {
    "jar": "sha256-EbyT08rBkVwpgax6pBAFkrW9DqAD26CxRHh7ykirStY=",
-   "module": "sha256-n+96I4eOLatO13lIrDUBYNfPtrRiLO1I282Jrmi3BII=",
-   "pom": "sha256-0vz3WIxRWN0ftpNLt1KclNSlepUYhFfEwBh4EKYy3HU="
+   "module": "sha256-KX4Ip5i4Cd5omLxodJLVTiIDVkix8p/hfpPDqyPAi7I=",
+   "pom": "sha256-s6wefFp/yH497QwP3IAwqZ6HIkdZPt57sdPEHXV/xeQ="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.3.0-rc01": {
-   "jar": "sha256-8QvJYnpZLFAXSUvEY7D1S8X39FFkgX5MtYY69G9xp7w=",
-   "module": "sha256-zo+c9S96lVierG1wHGCVL8+89ZFrzrRMyVV/RFVJ5Vc=",
-   "pom": "sha256-80z1SFKXS2RuIPCIagACJcFkW1Q43EdL20Yf5jz1b1w="
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.3.0": {
+   "jar": "sha256-qV9ES1jYNeSaviBqJfMp91Lrs8pW0EEfbROEpDh7Hxg=",
+   "module": "sha256-lL5K59fk9nNdHOA0dSt/u4LCWWyG8lA82F0sDJ5yVU8=",
+   "pom": "sha256-kC8JmBIhX4yCHstsMPHHEDVYR6HPbSxl12Noq2VT/9A="
   },
-  "org/jetbrains/compose/material#material-android/1.13.0-rc01": {
-   "module": "sha256-MhL2kKinUnU1Datl6kGBjdfpyFJUwcV5aeXuYwQ+Br4=",
-   "pom": "sha256-serTqhEMHuv4A1EHkMT7jqojnKI94onDQMScFSmL6HY="
+  "org/jetbrains/compose/material#material-android/1.13.0": {
+   "module": "sha256-vWqJ8Bn97+LqjFr9q7OnPCtS39cMWOeX8ZOFCjhEIdk=",
+   "pom": "sha256-vwg/zuLPHxkVSZr5xbtJnU4Y4ciA7ceyVDjhqLdjkAo="
   },
   "org/jetbrains/compose/material#material-desktop/1.11.1": {
    "jar": "sha256-/NiBITYov1Cx4niSXbiS9VLCO9Y7x+25m5aHkMngl/g=",
    "module": "sha256-eP9qdfrxc7Vef3T7jy78/lUf/yqcARZd4d7jXtkuPNw=",
    "pom": "sha256-FHmRJK0j4aKzEb8bcDUhns561uU2w89JMnwMmc11fYk="
   },
-  "org/jetbrains/compose/material#material-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material-desktop/1.13.0": {
    "jar": "sha256-K3oRhdxDwJwlQ4xjYgGr/Ug93Urhz/bsgcUcFI9R98A=",
-   "module": "sha256-lUPinTeepv7/AgguAbckB6fWQa9DrqRXmf6n6BCFsKs=",
-   "pom": "sha256-q/0rcju4Lz0vc9iNUyXE0BMiH5L+vDhthSo367dj234="
+   "module": "sha256-hGgPH3XQi2++99UfTHH4I6fW1/xR1d4v3gM1YhipCzo=",
+   "pom": "sha256-nslCgTwfmaFpHmbmh+VrcitBFbezU5iPyD4fyGK21H4="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
@@ -6563,74 +6549,74 @@
    "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
    "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
   },
-  "org/jetbrains/compose/material#material-iosarm64/1.13.0-rc01": {
-   "module": "sha256-iT0Il4/gy6XfPHR/EPacnQq7/rxGUlxzPqMjuGAtydw=",
-   "pom": "sha256-J6QhEhvn12fGCTnirLVLeBEaZqYymhNVa3scZg9jFog="
+  "org/jetbrains/compose/material#material-iosarm64/1.13.0": {
+   "module": "sha256-Y3SLyMHL47SNafDMHgHLW1XhVXs9w1EBWGrjY+H/iio=",
+   "pom": "sha256-2oi/dAI0X18z4MTFXfFKNCp7jW8ptWysgNjK/1qBwDU="
   },
-  "org/jetbrains/compose/material#material-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material#material-iosarm64/1.13.0/metadata": {
    "jar": "sha256-EexoGwg9LqgOCxS0bcZj55Bzbs/TPWGZd+uBhxvsY7Q="
   },
-  "org/jetbrains/compose/material#material-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-QkrJvb2/72Y9W3U1gAWRegLr5RdpLwKf8+LZYyMhJ+A=",
-   "pom": "sha256-6dRzNKwq65YIjxtZ8dZekB7qKVg+sD0OtU9H5ZhmARA="
+  "org/jetbrains/compose/material#material-iossimulatorarm64/1.13.0": {
+   "module": "sha256-bxfiCpNEH98AA0Nz8SVE4YQiYRdj6orG/AgyxBlBX98=",
+   "pom": "sha256-MDIh/AJEjjIzdtCN6SGY2YTtiVyOO3kXzUXLB71Kj0I="
   },
-  "org/jetbrains/compose/material#material-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material#material-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-EexoGwg9LqgOCxS0bcZj55Bzbs/TPWGZd+uBhxvsY7Q="
   },
-  "org/jetbrains/compose/material#material-macosarm64/1.13.0-rc01": {
-   "module": "sha256-oDrLn0vwVKKI2zFzIWazTTA8FXiO5M7/H0z+hmxtnbs=",
-   "pom": "sha256-NKsBPTzkn+eFB4JN1PHub4UTvhPZEBddZK1TTJLXbRE="
+  "org/jetbrains/compose/material#material-macosarm64/1.13.0": {
+   "module": "sha256-xXIP/yr2v/+6kagIBEmpAMNZyaedL7+s2Pex0z8850U=",
+   "pom": "sha256-YlowRql9xkGBkUmgmZ0bAMWBUqD1nGAe33NLIBLrpDs="
   },
-  "org/jetbrains/compose/material#material-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material#material-macosarm64/1.13.0/metadata": {
    "jar": "sha256-EexoGwg9LqgOCxS0bcZj55Bzbs/TPWGZd+uBhxvsY7Q="
   },
-  "org/jetbrains/compose/material#material-ripple-android/1.13.0-rc01": {
-   "module": "sha256-F3Owr0VjOtRDf0otmSf+mvEahzTE0kCFlajp80Ulg0s=",
-   "pom": "sha256-TcqFDJbTPpo6AQ3NrWr3DaQyGVuUAVwIwyEUoFhLPBM="
+  "org/jetbrains/compose/material#material-ripple-android/1.13.0": {
+   "module": "sha256-FVxPtsB+EqgsCEalBk2yJVK0MzwzGiraRSArp1AFbsw=",
+   "pom": "sha256-BCKXmykPIhANSwDz6sf1A0CNd0VIB0rG/rIKyuDtKZo="
   },
   "org/jetbrains/compose/material#material-ripple-desktop/1.11.1": {
    "jar": "sha256-4k7Qp0BDhQjMg+s8sH3FXYOwouJfIz9I/8KgeCpy4Ac=",
    "module": "sha256-VIlnE1bPlsJY+xLEmuYL33TtHYW3CxLpv+1ASkVLKhA=",
    "pom": "sha256-9B1CZZeqEaa2HiYVkhzylupzSobj1mQnKTuAGzWMOZs="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material-ripple-desktop/1.13.0": {
    "jar": "sha256-OR3c0OjEkcvtprzgBCOpZYOBjN498PmIQFwDfFW4SnQ=",
-   "module": "sha256-dzcbbpTIQC3lzZMkdTiWi63/bqTYZ9wq1ZkablUWW9Y=",
-   "pom": "sha256-KjWKIWusZtUN9y/SJX1xhPfzgAdinCirv0fxh9ow0aQ="
+   "module": "sha256-f8aTxDcQaRoI6ZiOfV+H+Kv4e6O9r9iXCKAL8LJQmBM=",
+   "pom": "sha256-cheLHbhaV4x9Wv6lUF1b9vzUlcO6ycNVSaV6nR9r5Fs="
   },
   "org/jetbrains/compose/material#material-ripple-desktop/1.9.1": {
    "module": "sha256-BlaiK1iKg5uADqwoWqPrTQNd89VSIccGxdNfpil+bYk=",
    "pom": "sha256-T5wpVlxWK/sQxbeoEGzHkuJZp2z3iJnemi71R4cADBM="
   },
-  "org/jetbrains/compose/material#material-ripple-iosarm64/1.13.0-rc01": {
-   "module": "sha256-sUkWI7vxtb994XdGke7g+0n1gvYtldGVpifEfa/y0D0=",
-   "pom": "sha256-dZp5xgOsb6OpjIORG93/NeOLf2aY9/fWQ6RIbDlIiqI="
+  "org/jetbrains/compose/material#material-ripple-iosarm64/1.13.0": {
+   "module": "sha256-pGRgXGoYD4cg+GcqegowlWZuPV1KsxzGuVAqTmqGzHg=",
+   "pom": "sha256-fz29rdBusdwtMgUADIg78lO7b1GAcOlB/PdtriqJrN8="
   },
-  "org/jetbrains/compose/material#material-ripple-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material#material-ripple-iosarm64/1.13.0/metadata": {
    "jar": "sha256-Eyx239ZN4WS38hFlBFSlpJacgtF4TnZ4fuM5XA+0lyc="
   },
-  "org/jetbrains/compose/material#material-ripple-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-jJtgAB7NIO+vlMRjXVOuM9XhYX37I60xjbjZpApZw/8=",
-   "pom": "sha256-SRBXVa/PZaQ40S+sqoVVNTvgIehC5EOxrUqR8yArdyI="
+  "org/jetbrains/compose/material#material-ripple-iossimulatorarm64/1.13.0": {
+   "module": "sha256-xZX71vwXIdj82w/nMOLtfc/Jal+C0TNpyx4f52HqmRo=",
+   "pom": "sha256-ehfbVM5R7c8lAPaBYNgDlCR8+VQzuzqwN+MEwj46txk="
   },
-  "org/jetbrains/compose/material#material-ripple-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material#material-ripple-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-Eyx239ZN4WS38hFlBFSlpJacgtF4TnZ4fuM5XA+0lyc="
   },
-  "org/jetbrains/compose/material#material-ripple-macosarm64/1.13.0-rc01": {
-   "module": "sha256-C/M6myltGNCXGw9HonSYXHyrFlT0W7jDq7efVnC/Yes=",
-   "pom": "sha256-CfQoJfPPmF0G+wQpRzfGOhLIC7NeErw1EFtFVYts5WQ="
+  "org/jetbrains/compose/material#material-ripple-macosarm64/1.13.0": {
+   "module": "sha256-0hsDsDI2h5+YQb2Y3lpZGtebTCJS3N74YPem3ZjcZfc=",
+   "pom": "sha256-VcStJrdZ0wY3rsWDsQcOkV9Oib/TSFz89mhxaMwSlt0="
   },
-  "org/jetbrains/compose/material#material-ripple-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material#material-ripple-macosarm64/1.13.0/metadata": {
    "jar": "sha256-Eyx239ZN4WS38hFlBFSlpJacgtF4TnZ4fuM5XA+0lyc="
   },
   "org/jetbrains/compose/material#material-ripple/1.11.1": {
    "module": "sha256-4cXp8ji+k3PPrs17nYPvvpU/zFzheZYrr6PyIAWJIlg=",
    "pom": "sha256-8S2WkwTwAJJVQoC6ah+0rpuZ9LAa5FjpI12aIEXXrJc="
   },
-  "org/jetbrains/compose/material#material-ripple/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material-ripple/1.13.0": {
    "jar": "sha256-biWeD1DgiJpYnxIHrl/a8cY2x5Faj5dMRIOQLLz/mPU=",
-   "module": "sha256-YQkBr4H9x7GiKpEQNTQfASWGWO121Eiu+xPSrzaqxq8=",
-   "pom": "sha256-sNmTDy/yU3W//I3+rJ4FHhKJJrN3e5B+bdQUGSfzIvA="
+   "module": "sha256-ol9cxqN9MLGttZCnouopuUgM+qpuVUe2Z2lha4BuH8Y=",
+   "pom": "sha256-70sjp0dZBK+c8fxk2hWaYXFCk27jzfVvTU+TuZSO3dQ="
   },
   "org/jetbrains/compose/material#material-ripple/1.9.1": {
    "module": "sha256-iY2+mg5iyco5GzdewaJ7SZZXQ7dKBq2F9ucQoLu0o9o=",
@@ -6640,10 +6626,10 @@
    "module": "sha256-zRVOaYXpFUjuCLjIQBdJk3lFDotRHstXL1n4rMJASeQ=",
    "pom": "sha256-L9p0J+ElR+kEUII0E6WGjo3SMSvmROY6pjPtojWn8WI="
   },
-  "org/jetbrains/compose/material#material/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material/1.13.0": {
    "jar": "sha256-y7nqDmry/e5bomNRVyz1DsZSfm+ceP1JOgq2s2R1Zmw=",
-   "module": "sha256-UufLNoPWSMXtXInkjG0KizLucoQ9dVaeVugnb0EDX8M=",
-   "pom": "sha256-kcv0Q8RAkkk846K2APcZp3F9CVtdHWTu1rp0Ea2ZcbQ="
+   "module": "sha256-pbbqH61zJt3nmDJTWKbAgEpJYQIW1EGFW/9644Ob5Tg=",
+   "pom": "sha256-p/9tgofvh2eAjY1Dd3UPhn5GV90HiKt3AmzENHdWcbo="
   },
   "org/jetbrains/compose/material/material-icons-core-macosarm64/1.7.3/material-icons-core-macosarm64-1.7.3": {
    "klib": "sha256-nIigTcdZCSZQe7Rxst7nhEadpFF0nhgn43obrHM+8Jg="
@@ -6651,234 +6637,234 @@
   "org/jetbrains/compose/material/material-icons-extended-macosarm64/1.7.3/material-icons-extended-macosarm64-1.7.3": {
    "klib": "sha256-RGdam7+/lyFurk8hmqS0IGp10zob+uddlFHpCighdE0="
   },
-  "org/jetbrains/compose/material/material-macosarm64/1.13.0-rc01/material-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/material/material-macosarm64/1.13.0/material-macosarm64-1.13.0": {
    "klib": "sha256-78T38Yv0wd90O0j1aIfty+rYz7t1FOcv4MAqJguUJ4k="
   },
-  "org/jetbrains/compose/material/material-ripple-macosarm64/1.13.0-rc01/material-ripple-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/material/material-ripple-macosarm64/1.13.0/material-ripple-macosarm64-1.13.0": {
    "klib": "sha256-W8xHep8lxVW3NF7h6XVITPRB41pLd4JZ21gskULJFzA="
   },
-  "org/jetbrains/compose/material3#material3-android/1.13.0-rc01": {
-   "module": "sha256-oRrHzG0kjVzusojfqrScOr05p1KHQN8G7VOWqFniv5A=",
-   "pom": "sha256-+2sj8ZC2PDpKaIAMM1O9MYeemMSR6Yw0eLQdEa/FX7k="
+  "org/jetbrains/compose/material3#material3-android/1.13.0": {
+   "module": "sha256-igzsmEMcfcSyjF2wGOvrAby/CtZaoML/J/g7r/1jZbI=",
+   "pom": "sha256-Dkzcrbqgid153JCyIDqu4Q4ODwGSeCDxQunYYCYXVdo="
   },
-  "org/jetbrains/compose/material3#material3-desktop/1.13.0-rc01": {
-   "jar": "sha256-otrRULyjWrJts2UK+yVyiK8zt0ElnJ3VHqyjZHAAQYQ=",
-   "module": "sha256-rPAdPTGIY7BeFbcLXKkWpZGI0uIrGplkb5Zn1Gu8yBw=",
-   "pom": "sha256-iHyqB13jJi+trWl7YPFpdX+X8fFPa1BtaBbfEjhCwO4="
+  "org/jetbrains/compose/material3#material3-desktop/1.13.0": {
+   "jar": "sha256-mgx3VsXdnoPyBiKH8l+gRZ0VEYgz0huMugqGjzl+P8A=",
+   "module": "sha256-VNpKpNqRSn+XfhU6lcGJXWuJKGSxTweZ1LOd8i490BI=",
+   "pom": "sha256-0I4XMrx63gQFpnqaZCPSa693rCoVDeaeE2g9hj6C2hg="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.9.0": {
    "jar": "sha256-ePB4ehxtIPmyRgo4f1Hs9VTiEdPIdLItZlMKVAOQuBE=",
    "module": "sha256-8k6gvUIXSQX9Mq+I84qKTRXYBlQ8qxiyT/5mnxjnWY0=",
    "pom": "sha256-2uS4gKerRfs4sPOijcOSbbWiOdGxfn6i5xY3+WMLtUw="
   },
-  "org/jetbrains/compose/material3#material3-iosarm64/1.13.0-rc01": {
-   "module": "sha256-uyT03nzfZt2lWaZLveExDNuPo9HTUv63Mp1oQF7bKeY=",
-   "pom": "sha256-trgRVlG54sx+LOL3EzTNMfVgpAecs/QNl3rHVGjdJec="
+  "org/jetbrains/compose/material3#material3-iosarm64/1.13.0": {
+   "module": "sha256-qTOZDSHOtIOtUoQXQNFKF90J6A/8M8oQN8JLbh6b4nI=",
+   "pom": "sha256-k72wUP7eYOZK699COYVt87l5KqPXA6C3GZYOvDlcqZE="
   },
-  "org/jetbrains/compose/material3#material3-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material3#material3-iosarm64/1.13.0/metadata": {
    "jar": "sha256-OQ6Sf47TOxuaB5iItsNSgYvRCicumBFH3tnusFCnajg="
   },
-  "org/jetbrains/compose/material3#material3-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-bIEhUg1RKF2QGUf4RipRP6VDiPf4tvgWL+G8r4zsPf4=",
-   "pom": "sha256-8hE8mTmi/3Vc4UdnPOujCC/wd0F2u3RJZkNMUTgR1RU="
+  "org/jetbrains/compose/material3#material3-iossimulatorarm64/1.13.0": {
+   "module": "sha256-4eG4Z36hgNTcmCiX80WAWm9DPhcmqMXNEyxmcY2217I=",
+   "pom": "sha256-RAJHk5Mndc41PaQfMrz9QlfYuNQfKSdVLXd2UPb9+OM="
   },
-  "org/jetbrains/compose/material3#material3-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material3#material3-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-OQ6Sf47TOxuaB5iItsNSgYvRCicumBFH3tnusFCnajg="
   },
-  "org/jetbrains/compose/material3#material3-macosarm64/1.13.0-rc01": {
-   "module": "sha256-Jxag18dIcTOyXpXwHKQBfBoNV7latAyvSzrr3ZYK95I=",
-   "pom": "sha256-fSNWIXz8SErRECEOnYwRAFbnLo0rpxuJ2e+LIX4xOns="
+  "org/jetbrains/compose/material3#material3-macosarm64/1.13.0": {
+   "module": "sha256-x1/AyDmi8+ckJDte9kUEppSBCgnLf5RLrbNLS83MSPs=",
+   "pom": "sha256-hwfh6oS404Z59Sw7iWdXL5hQbcZHJ6rwgMZBL4aR5+M="
   },
-  "org/jetbrains/compose/material3#material3-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material3#material3-macosarm64/1.13.0/metadata": {
    "jar": "sha256-OQ6Sf47TOxuaB5iItsNSgYvRCicumBFH3tnusFCnajg="
   },
-  "org/jetbrains/compose/material3#material3-ripple-desktop/1.13.0-rc01": {
-   "jar": "sha256-zge+QZs/662RtInR2pKYIfCX/0jn6E1sn2kjYBRuPb0=",
-   "module": "sha256-JOQFZUaPcKuoIhVblxWwa2RCKgz9oM7Qy7hiat73ddM=",
-   "pom": "sha256-aQR+tQPQlN8ojHCFrMUta7T9G+IBAeeR423k5e3p2PY="
+  "org/jetbrains/compose/material3#material3-ripple-desktop/1.13.0": {
+   "jar": "sha256-39GvnFqKDJTUd1VLOqkcjHbg5mghbWrGSq9HCdTqkrA=",
+   "module": "sha256-MIbqjo7KGwuO1orhq+JYhKhiDVeF7xEAkHkdvqleu34=",
+   "pom": "sha256-7wtic0eIOUcs8HdT31vXaVvTKECN74iMHvBC9KIFF7Q="
   },
-  "org/jetbrains/compose/material3#material3-ripple-iosarm64/1.13.0-rc01": {
-   "module": "sha256-NmMk0KqYKt3p23U4DELC6AefmRN4khh+OA6Zxm5n4DA=",
-   "pom": "sha256-gF8HXCi2pYFLo4axmjyrglPdzEVkNxTyj1irTUaLJ0o="
+  "org/jetbrains/compose/material3#material3-ripple-iosarm64/1.13.0": {
+   "module": "sha256-WIM7pe/2YnvtQgH1GVcvpjMxOF/brrFekzA5qHdsg1E=",
+   "pom": "sha256-GO6iAvuoZXM712Xm4eVA/g2NT9TDQ9tgkiDeP6nEwYI="
   },
-  "org/jetbrains/compose/material3#material3-ripple-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material3#material3-ripple-iosarm64/1.13.0/metadata": {
    "jar": "sha256-O4/nKvJICAvglWh3+f/16NA9L8bZSEyDWaUYfy3JWSU="
   },
-  "org/jetbrains/compose/material3#material3-ripple-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-5IvilJU+8g2jMAx36XOWw2nFmvnvzf/KE7D+kXpFyxw=",
-   "pom": "sha256-1l9bTQzLw/XhXtsPLTYluPcsQUJyR+MvOWg06PHv39s="
+  "org/jetbrains/compose/material3#material3-ripple-iossimulatorarm64/1.13.0": {
+   "module": "sha256-o/pcb8thLQuThsH6h6EGCPb/oj/0f5RIOrvJi0JvdUw=",
+   "pom": "sha256-ZUxdkzlq3VOyNhr2kjkUJXCW7NH/gXgWAP9lDmsL4kk="
   },
-  "org/jetbrains/compose/material3#material3-ripple-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material3#material3-ripple-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-O4/nKvJICAvglWh3+f/16NA9L8bZSEyDWaUYfy3JWSU="
   },
-  "org/jetbrains/compose/material3#material3-ripple-macosarm64/1.13.0-rc01": {
-   "module": "sha256-0M/2sCJLwhsWdIQy8clEzgBUzmfFNUg1ZgSlYKyn53k=",
-   "pom": "sha256-Mw/z8gONPe2cy1DQNh5V6LVybsazCcaWjKmcZ3zQ2eE="
+  "org/jetbrains/compose/material3#material3-ripple-macosarm64/1.13.0": {
+   "module": "sha256-cgr0opPP7f0wYjEm8LXoVDAhL5ki0e5zT/U+4i3afEE=",
+   "pom": "sha256-qCAq/PrRnKXL6Bixt2tTAVr68nh6XA9YbrWrF5F/BV0="
   },
-  "org/jetbrains/compose/material3#material3-ripple-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/material3#material3-ripple-macosarm64/1.13.0/metadata": {
    "jar": "sha256-O4/nKvJICAvglWh3+f/16NA9L8bZSEyDWaUYfy3JWSU="
   },
-  "org/jetbrains/compose/material3#material3-ripple/1.13.0-rc01": {
-   "jar": "sha256-nVh+ht/5uis+1IFqvS/gmTFYvLnqQ/8M72YGv4Fe5ys=",
-   "module": "sha256-O4myJpilsa9j+cIDmqTn7gO2j1bgD82q4DBrFg0R+Bc=",
-   "pom": "sha256-D4ZvgU8CNv2KEwuxw0VrAFCzHrUGQlOdh9LyVDv/AC0="
+  "org/jetbrains/compose/material3#material3-ripple/1.13.0": {
+   "jar": "sha256-8xHzd01Cko9Ar8Ql0YZMa8MlqBcbIPrYwIwsurYkHPA=",
+   "module": "sha256-HOJ9Z2sB7Hu0FR9217L2ZcEvEcGXidzC9AcpTph4YsY=",
+   "pom": "sha256-7bfDIDyDpwRubDEyDzzAcUSEjVeFVqLNvGe6XSo864o="
   },
-  "org/jetbrains/compose/material3#material3/1.13.0-rc01": {
-   "jar": "sha256-5M34J6nnHw7eSs2O6WEZnBj4rcHog4S9LoaNyDE8PUc=",
-   "module": "sha256-oE7KSIvjOqUMfe/q+PIYj5L/aC50JYnIFZ8LEh3n7us=",
-   "pom": "sha256-vz9qvIxL8K/7CzkI8yDSNnkjm00vr61JU71cEfnkXcY="
+  "org/jetbrains/compose/material3#material3/1.13.0": {
+   "jar": "sha256-48XVSTaJYu3WiWtukbIOwzjVhi96Bj6t0t3J4ngy6dY=",
+   "module": "sha256-AhvImDpuBkLsJSJDhnUbeNzcwQ2JbRjJFKtqTE8dGQ0=",
+   "pom": "sha256-kzNwOPc5n4WTuXb+C2Hhy1RuKgzIq3EMZNS16t8/L8g="
   },
   "org/jetbrains/compose/material3#material3/1.9.0": {
    "module": "sha256-+np0XfkXBZHZjzdzMDvPU4KTE6z7Q8csGqT4+5m6RaQ=",
    "pom": "sha256-lyjwhwOCTgT6yPhOZuHn8obuQwiQ8yf/ix51Qx3fGto="
   },
-  "org/jetbrains/compose/material3/material3-macosarm64/1.13.0-rc01/material3-macosarm64-1.13.0-rc01": {
-   "klib": "sha256-gGi7YWN4uWz56MvVhEyu9IGG8R9xFy5SXEDKEwY7uXk="
+  "org/jetbrains/compose/material3/material3-macosarm64/1.13.0/material3-macosarm64-1.13.0": {
+   "klib": "sha256-/rDFDG4pnGnhNnhf0WmtNPrXspJeFaau4XqJHCFvBxw="
   },
-  "org/jetbrains/compose/material3/material3-ripple-macosarm64/1.13.0-rc01/material3-ripple-macosarm64-1.13.0-rc01": {
-   "klib": "sha256-hkfkLJcCdzndVouCRE/UejWTOFdfoSqrJRSTlKtgcCo="
+  "org/jetbrains/compose/material3/material3-ripple-macosarm64/1.13.0/material3-ripple-macosarm64-1.13.0": {
+   "klib": "sha256-xkZVDqJFp0g2MHpE90izPlU2Dn7HN1HPxPij9TMUpAw="
   },
-  "org/jetbrains/compose/runtime#runtime-android/1.13.0-rc01": {
-   "module": "sha256-t/1ohI/SGvOZyj3RX6ma8SD0mxFLm8tVBKNwaktpHXo=",
-   "pom": "sha256-O/8XH3rV1j5dm165DbZIf8IpDBGKiamUZHrR4xq3auc="
+  "org/jetbrains/compose/runtime#runtime-android/1.13.0": {
+   "module": "sha256-TfhXRM5T1n0b8gquG5w6bevqOvdQz0dexCbp/MKS04U=",
+   "pom": "sha256-XvS/zlR42hoRY3GjyRWG+PXdlVmPdZXuoIVPiM7w79Y="
   },
   "org/jetbrains/compose/runtime#runtime-desktop/1.11.1": {
    "jar": "sha256-vOssUG5CCZNL4BrA9FMysMEreIbuANw5DHu9+/WPQhc=",
    "module": "sha256-IqGKlVggz4zIxmQPUf2+feRncV6suiXMU4aIPZQrzWo=",
    "pom": "sha256-+B5PSD8GxVjXclg/KNig9bPrpZZw7phPluQOEf7lmOk="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-desktop/1.13.0": {
    "jar": "sha256-s05AUOPmC7EoUdcuyn6MNvFVes0YPedoHLrddPKJwfU=",
-   "module": "sha256-JODgbJRKkC9qdOUsZKlLKD9idNqo9G+3OSdacn8TnpY=",
-   "pom": "sha256-44jhVOdjfV0olTzVRgLPnNxKkxPZmfJ0Ndr+bgjil2A="
+   "module": "sha256-UHU7CVeQDfbz2glll5OYfveJLPrQQCTdgj+u/cHS36I=",
+   "pom": "sha256-e+mKsF0i/M4vXg9h7zBxHZAlBCO2QH760dP1n2+GwHM="
   },
-  "org/jetbrains/compose/runtime#runtime-iosarm64/1.13.0-rc01": {
-   "module": "sha256-tTM2prBq+czL7xbENVvawtHSm+XFdcI18s9cr2aUg3o=",
-   "pom": "sha256-B4R/shJRZ0Wdl+ZOQSvXMngxJP4n0dpNtzE2wHqtH7w="
+  "org/jetbrains/compose/runtime#runtime-iosarm64/1.13.0": {
+   "module": "sha256-QfIDZluWDZaZlSeBKg42IipwpDzq92F+MeiZKPtQH78=",
+   "pom": "sha256-qVA7utlUSQGBvlu/KVcEaBWpNTU4d5I9Vie1Dp7CxrI="
   },
-  "org/jetbrains/compose/runtime#runtime-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-iosarm64/1.13.0/metadata": {
    "jar": "sha256-sQKT/tQYRAuhK0kuDkLKqhCWWBM0tLUG2uMZ+XErqG4="
   },
-  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-7timOqJ5GCkmJsixO4rD1pizbnbDK9YshBX1DaNE954=",
-   "pom": "sha256-gCmGApWpR2pLuF9+QlvOgBZlJvqxraVNC697Iqhcg4I="
+  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.13.0": {
+   "module": "sha256-UJ3cEeTxI8eRCR8zGRuvySz3M1tUQsoentFHLkUF4bM=",
+   "pom": "sha256-oTovigOjKDLjE6Utw/us4Iw0bGeEEXvlWXAJ2/4NFqc="
   },
-  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-sQKT/tQYRAuhK0kuDkLKqhCWWBM0tLUG2uMZ+XErqG4="
   },
-  "org/jetbrains/compose/runtime#runtime-macosarm64/1.13.0-rc01": {
-   "module": "sha256-hyoirGh57BL9ES4UZWfM17qs5XTstZH56Q5NlWJEdnk=",
-   "pom": "sha256-IYEYexG12mfjRanbIUlik5q+0tHkvesV3Ec8IqDK3NE="
+  "org/jetbrains/compose/runtime#runtime-macosarm64/1.13.0": {
+   "module": "sha256-7RrgLhlZDTe5hMsnr4edydSZMwbi7g0WMwLtpIfRriA=",
+   "pom": "sha256-gLSd6eraEJJhswA7XQfoGCo+OvfVq19NyP1O0bptjkU="
   },
-  "org/jetbrains/compose/runtime#runtime-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-macosarm64/1.13.0/metadata": {
    "jar": "sha256-sQKT/tQYRAuhK0kuDkLKqhCWWBM0tLUG2uMZ+XErqG4="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-android/1.13.0-rc01": {
-   "module": "sha256-ORQnEvUJTnOGIX9IAiWkVgmM3AYihQn0K08aKagnz/4=",
-   "pom": "sha256-KnoZ6usPJBdoQOP8FyLoq4D1ag0eS+PIrwaosgsvG2o="
+  "org/jetbrains/compose/runtime#runtime-saveable-android/1.13.0": {
+   "module": "sha256-yiQcPcniAHhNrjZM3fhXOKtJOhLvMSAcsQTFnR/Vwh4=",
+   "pom": "sha256-GACSEMvh0rGQp4NfA9onHrzpBwP4rUQ+AB3mZx7OT8s="
   },
   "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.11.1": {
    "jar": "sha256-dpbBXdI94BQNgVDxEV9Z0qIRMx47qiQ/QYR0R36Ylxw=",
    "module": "sha256-nT3r1HAKUl7E4JspOOwX/mkw+AccE0/FTVqmiOkHB5Q=",
    "pom": "sha256-90MTqloWvsPZAbjYKYHNKgci/dwqxqji5Psne/hTTOI="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.13.0": {
    "jar": "sha256-VYMNpnuyHKZ2ad63XaM3tetZcZj3/EwwldqgvOP6bDo=",
-   "module": "sha256-XRQk22Asw0/fu2OXPuWW1vHYTEcYCUhhYZdqXFLGQ9k=",
-   "pom": "sha256-Ain6ZJOyULWz309OuHDNA6wWVXMcsl323luStEpsJNA="
+   "module": "sha256-1msny/dxg2J6hgOFZ9Hw4NeuRJQlkUb59DVrDEF88C8=",
+   "pom": "sha256-l6QEy6d3w5OkfWNdfX3S9y6DOljfCu3oGoFWlUmH2cU="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.13.0-rc01": {
-   "module": "sha256-k+5JzopJ23apTgKlxIyHhKhsDAE2SgUqdNkJa/cxL78=",
-   "pom": "sha256-nw9EdV5emY+8oeAWu35FagDf18LyoWQ4XvXYWTzd9Zk="
+  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.13.0": {
+   "module": "sha256-NWUSrDWhDSLDIOVZyvj94VT6TUfhYpcC/KfmLO/0GKo=",
+   "pom": "sha256-RFyMxxzC1A7eBPl/xAXKUj0GUch9cvqQ8gWx+ZZixOo="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-saveable-iosarm64/1.13.0/metadata": {
    "jar": "sha256-GxtOEc7ORj17jjxMrr6Tk4pDcrZEK+YzZa5LwXuEwRk="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-vn+/8nf+uJdPU1QSis1EMaP6wcuszDjxH1dw3gJQ/Lo=",
-   "pom": "sha256-92eG1GIyFVNkXWxOYBFZhUJRggNxzj0krgoJnjRQBvY="
+  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0": {
+   "module": "sha256-IY/SeTvFneXuD/tPJBKss0ljDwnnH/WNc2PlnXQ1WU8=",
+   "pom": "sha256-vEL6j27C6soubhHXKsjDxNyh4lPAd9QoVjxAZf7CiUA="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-saveable-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-GxtOEc7ORj17jjxMrr6Tk4pDcrZEK+YzZa5LwXuEwRk="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-macosarm64/1.13.0-rc01": {
-   "module": "sha256-5KBLlYGyt4dIkJ3e3beHU8rWnd/l+YvFIZEwZl54JZA=",
-   "pom": "sha256-DY7Jp67hJOD0bI8GBgxPevWG8NMNWn3pWRt3F8WQbmo="
+  "org/jetbrains/compose/runtime#runtime-saveable-macosarm64/1.13.0": {
+   "module": "sha256-qzzFJzMbmoT+8hGg2fvPeY4cYeX5INOs30cz6IesK6A=",
+   "pom": "sha256-ZmkhzfzRSCMxp3ibStx1UrDESVhsigyHr75oH5aslsg="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/runtime#runtime-saveable-macosarm64/1.13.0/metadata": {
    "jar": "sha256-GxtOEc7ORj17jjxMrr6Tk4pDcrZEK+YzZa5LwXuEwRk="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.11.1": {
    "module": "sha256-cG31drzu1+6WQLpyHHWZwitc5Il23mW+vYXFaSfGtaU=",
    "pom": "sha256-oE+rRUIsu/z5rnu8/DT4dIpbIev067rua1NAOQE5TnY="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-saveable/1.13.0": {
    "jar": "sha256-AQHAWhGbOixJ2e9M4NDcMJBpPtE2DSK7gluKY7lDhgc=",
-   "module": "sha256-/CDilmMjFhSLrnSjNi1M+mN4rDvpjVklRsNea1qLXUk=",
-   "pom": "sha256-UR22JNg7kw96tOsOrkWBSiSS8Cx0gIdYwq/zv/jFoz0="
+   "module": "sha256-ZRopQPG0M6dTv/aYvjOgDKuTCo/Jzm8i3P6JNxsYVqM=",
+   "pom": "sha256-8DFb5iiefgNI3YtZ00EXCiU6O84xolq0W0xPd6Jh40g="
   },
   "org/jetbrains/compose/runtime#runtime/1.11.1": {
    "module": "sha256-K16b4y2ouXH+yhrdU/OfXGb/rKuBCzFfXmJzPe2wEF4=",
    "pom": "sha256-ZiHJEdYlb9Em5YpDnSjnIWnD+XYJ2CGOeUbirgCf+Us="
   },
-  "org/jetbrains/compose/runtime#runtime/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime/1.13.0": {
    "jar": "sha256-3oSmrBw/JYMX8nMNmlZ98BpGlqavyBCZzgUfBZpaars=",
-   "module": "sha256-zhVQ8k6bkhbBqSEvrU8sV5JdxJZZHHJRTB1J3IR/ZAY=",
-   "pom": "sha256-JqEctjPyet3TA6n4v9MPbFA3CIk5PlgKfl3XrQApSQk="
+   "module": "sha256-KGQ4EjdAzVXh2a4YlYsOXtNq/haOaMcwe0r6EZNVaUk=",
+   "pom": "sha256-bIvgl8Kp76lmWR9DgwbIuPvNttepBVZJKLD1GusUdT8="
   },
-  "org/jetbrains/compose/runtime/runtime-macosarm64/1.13.0-rc01/runtime-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/runtime/runtime-macosarm64/1.13.0/runtime-macosarm64-1.13.0": {
    "klib": "sha256-JF1r9/8f9RJOQ709cTzLn7SE4LTW227l0v1hmGI/kDg="
   },
-  "org/jetbrains/compose/runtime/runtime-saveable-macosarm64/1.13.0-rc01/runtime-saveable-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/runtime/runtime-saveable-macosarm64/1.13.0/runtime-saveable-macosarm64-1.13.0": {
    "klib": "sha256-/nSLYwfpiRIi3iUJGnJYdBmNLyWeKlqeEJe2i5TWl40="
   },
-  "org/jetbrains/compose/ui#ui-android/1.13.0-rc01": {
-   "module": "sha256-18TKWmOCwR1uBY8B7/Huw0/JHZsVEvm2cqKhGs9lav8=",
-   "pom": "sha256-o1OzjU13lSlPEFUPYn78NhNXEQi2AwOmH4+pj3jrE1M="
+  "org/jetbrains/compose/ui#ui-android/1.13.0": {
+   "module": "sha256-+bBd/pAlQExsUHzmsn7Yy/x3pzeN/nvOoeyJUya1lLA=",
+   "pom": "sha256-9cUD10koMGx1wUtQqtaEo5HFI3CKxXLsU+MJi7MXu74="
   },
   "org/jetbrains/compose/ui#ui-backhandler-desktop/1.11.1": {
    "jar": "sha256-AH+5qD+kBbi/4d2+/vPdkp3qK+QpU+ZRDORvhf9jXjA=",
    "module": "sha256-0QGxD3yuXegOFJdTyNg7lRaSLm79BCJaM5wJvdrEVGk=",
    "pom": "sha256-KopUqbkj11gjfd/ZXm57NxJ2gIYDJOWN0gjlqGGH+5Q="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.13.0": {
    "jar": "sha256-oZ9aSV9j27lQYhOxfYKf9mjqJuFmh7nZnRsNanc1G1U=",
-   "module": "sha256-NlUp/GLfyGw52EulmqG8afwKfxNtBZkeVEavA3+iRxw=",
-   "pom": "sha256-ui9pdZ9/QOAtq5ci9xfUYUUxIyqruQsUzybUDj8WhrE="
+   "module": "sha256-t4QDtUjM6tlPBeWeZTnPgp0jWSMlU9ifJnVbaAEKAkw=",
+   "pom": "sha256-wsOSq5bZMYrEBr4QOAfdlq8bgi2pMGkyIBUsN8QEl64="
   },
   "org/jetbrains/compose/ui#ui-backhandler-desktop/1.9.1": {
    "module": "sha256-B/5T7nWjaQIwmn4TUcls5lDMyFJ0D28QMgevNPR9QV8=",
    "pom": "sha256-dtph5+enc3L6viH+i6yj5QrxHNzOsoLPjKXSkHQ0m7c="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.13.0-rc01": {
-   "module": "sha256-wkD1wsaGNpVGSPmsolNs+k4/RzA7qkVDk6tXvGRe8Fo=",
-   "pom": "sha256-5BIIKk0eTUnkXR4ZH4YZr2h7CU9YbQCr5FubcuIupps="
+  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.13.0": {
+   "module": "sha256-xcd/eevFbihWBn+yTvPAq4PCt2rxtD8qCc3TCghJ2/U=",
+   "pom": "sha256-7HDXysGK7OPBcdoB7gP5kDTn+phmtooEuMgPKzA44T0="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-backhandler-iosarm64/1.13.0/metadata": {
    "jar": "sha256-vUrFahmAkXvbjaDppN+snz738j56w0ibEPNT8bhTs0k="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-+PwkvtMF8bkphZ/YVoIaefjsm0ReX5yzgC8Tny7TpE8=",
-   "pom": "sha256-PulXRhVbQVFwFu+HqS8UYpCoIo94cw70rS+RKJRY9jQ="
+  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.13.0": {
+   "module": "sha256-adpF7d0lkzWmcS4XsGANPgJ4vqoTgmDvr4QqfUHXS34=",
+   "pom": "sha256-ICm63aW+tzxyRugKg0m2CP90hCJLRalSR06WqqCL6KE="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-backhandler-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-vUrFahmAkXvbjaDppN+snz738j56w0ibEPNT8bhTs0k="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-macosarm64/1.13.0-rc01": {
-   "module": "sha256-oi0taRcgUe/mj4gOM4RayWqcRfB2odV3odsRqd+M1mY=",
-   "pom": "sha256-7c6+siza9WQdOcQvloOv4RVwx7334CvOzYF7jzn40eg="
+  "org/jetbrains/compose/ui#ui-backhandler-macosarm64/1.13.0": {
+   "module": "sha256-U89LkNnpykyjuVWharLqyamSUsFcj1ujSkNkBwz4x30=",
+   "pom": "sha256-w9I48YSmPWzoZzD4AdU5KX8C4aTC/4vWS1EHzVs70Ek="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-backhandler-macosarm64/1.13.0/metadata": {
    "jar": "sha256-vUrFahmAkXvbjaDppN+snz738j56w0ibEPNT8bhTs0k="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.11.1": {
    "module": "sha256-TDymAUhUKkHYT5IkioExCUqgXOad7SLB4KkL5kIbGt4=",
    "pom": "sha256-ro3VqyhA7HVN3PsFy4H4erLHf/NkFkA+7MWWr1PwDXQ="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-backhandler/1.13.0": {
    "jar": "sha256-zZlrzbjBfIAV6y0GHHQhYAsq+4VDVfL6Rg5QoKhA0OA=",
-   "module": "sha256-thi8cABO3uG+UMyZVioGmBWkrhZvsvP2ZwkYsAFetw4=",
-   "pom": "sha256-SkJwopYq8cGaKtM3Vw4C7bunK/ZhWYMzOKc3+DuPbck="
+   "module": "sha256-98YZV2RUz1RxRSCeBlEpluOy/5MDDJD2IE7PPDfULDE=",
+   "pom": "sha256-ZaL0KKaYPCx1jedDTHlYNVbXNHX/Oi+OoN2TllYsI+s="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.9.1": {
    "module": "sha256-Md+hhs1xs1XLG+eGB//VJW3Mg8/xFaJg6k1pdJIJJYI=",
@@ -6889,68 +6875,68 @@
    "module": "sha256-J26MT45zVFyDgdA1SQcvu7hsO5j0fzqS5N3mO3hwGt4=",
    "pom": "sha256-OBBx4nN56euSbGNATHbtIm+4+CEQ+PJkMANFYkzQwtQ="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-desktop/1.13.0": {
    "jar": "sha256-2Tl2ffiHUCdJjsgJ/IMss3NcjXQcUHS1DE5yXUXqhgU=",
-   "module": "sha256-62adqx8D+UV9fa4nHLzd1UDGrqoVdHmfYglEFVOgBvM=",
-   "pom": "sha256-IAQhk2fFSV8JL73TnPLB+Td4Fo8X9+7eg5dpRZnWXZ0="
+   "module": "sha256-euBtF7CwgtTbFMm4htZYdbc9P7qc1+5Fyv7m8ADJDSE=",
+   "pom": "sha256-5N9hthJBIBaHJeg/od8cVHIZkzujzJdqcN9FILi6aps="
   },
-  "org/jetbrains/compose/ui#ui-geometry-android/1.13.0-rc01": {
-   "module": "sha256-GCGX0bmNecyOHbEneZ2PDDIoGN7bHnMBgFbrc7VogaQ=",
-   "pom": "sha256-20bngtm0GN//iS8Wsj0jU7RLiBkVt43fxdRH4WBVJ9g="
+  "org/jetbrains/compose/ui#ui-geometry-android/1.13.0": {
+   "module": "sha256-dcRcpbBBnOn0EpEsJrgpqrFn0tmv8ulYVmZkAW2KAAQ=",
+   "pom": "sha256-K3p/gxZdvS5uAHPzvHag/7zDbZVF0JF1w9j7L+G3KsA="
   },
   "org/jetbrains/compose/ui#ui-geometry-desktop/1.11.1": {
    "jar": "sha256-rW1VV1cnCKzuvxqmJsWQDo/OYfBAptXZcbGtylhpq4w=",
    "module": "sha256-nkZ3Rd+KER895SD6pftnlFFEdTCrmbak58QnyEww0ig=",
    "pom": "sha256-4TnWipls4mpydKoJrfPl9yGtjse0gnVzz7N6Bn8rMAs="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.13.0": {
    "jar": "sha256-Lo+r1JZgynKDVnm2InzDJXyyzLTTphHhdJzgDto5krs=",
-   "module": "sha256-gztm+SqR+Vj+ph0w1uDhJ1hmP8yUOyVI7gPbiP1SD3I=",
-   "pom": "sha256-catn0d1xTrAdEmoG2lgj/JZknOpQU3m3gDcTqfgqV/8="
+   "module": "sha256-QpxfAZBgik2ZOD9KCC1cGW4mpnvnhbKgYFXIBYRsLjE=",
+   "pom": "sha256-zIZbvahNF+9BWzZT8eyRdsgpebWDno8bOsMDsmkfTR0="
   },
-  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.13.0-rc01": {
-   "module": "sha256-PPzRHPJ9nqWxL00H++pxIJTTI5VkSV+vd2XR/6UEIwQ=",
-   "pom": "sha256-7j+xkvmtAcB8lOaRibPNXhXC/S+GzZEoqBSTYhGiMQ0="
+  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.13.0": {
+   "module": "sha256-GkW6pbtCbOvPj5jtgJ9XuoHwSCdrKd0z/xwij68IjG8=",
+   "pom": "sha256-xGFUmyn34XTZz2Td5C1I6jy0zm7q7mSRzGG2QmZtgLU="
   },
-  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-geometry-iosarm64/1.13.0/metadata": {
    "jar": "sha256-4d7AEOW69O1VRmheXefxFPVpYXSeWcexpwKztH0jFmo="
   },
-  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-vahlyCpmxwrOe4ZZY6ThZRrF1CnMmhil7bpHo4xVW0I=",
-   "pom": "sha256-wf8YI3td0sYkKybMqi1h417kN4eCrpg0IBbDf8rlzGQ="
+  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.13.0": {
+   "module": "sha256-ld1RGrUfgJ1Bz4RgjicXB4aPSN5amC3oO7VZQik3ssU=",
+   "pom": "sha256-GnCQYHQ0n3GN/GpL6Bt8jKYvr0SMMPociGbMxUxd5+g="
   },
-  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-geometry-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-4d7AEOW69O1VRmheXefxFPVpYXSeWcexpwKztH0jFmo="
   },
-  "org/jetbrains/compose/ui#ui-geometry-macosarm64/1.13.0-rc01": {
-   "module": "sha256-uJPtDJF4ichS2Sz/gtvd//BbC76EpDLE5fW2JU+gydo=",
-   "pom": "sha256-kA+VNklp2Ga4+6zugK5U9r97rdY38jAD8So+RPS+ZUo="
+  "org/jetbrains/compose/ui#ui-geometry-macosarm64/1.13.0": {
+   "module": "sha256-1zSAQUNKoe76L0YbII/XylXKvUK4rpYkBSnsyhMtJhI=",
+   "pom": "sha256-9PDFQ9OSqV2BtljYkRCIWg82vq4vtCHc3EFkrBGKjoY="
   },
-  "org/jetbrains/compose/ui#ui-geometry-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-geometry-macosarm64/1.13.0/metadata": {
    "jar": "sha256-4d7AEOW69O1VRmheXefxFPVpYXSeWcexpwKztH0jFmo="
   },
   "org/jetbrains/compose/ui#ui-geometry/1.11.1": {
    "module": "sha256-8frXRcmYYY5Tgm+iSVfYjhwKFueCs/ctNxYAA78MerQ=",
    "pom": "sha256-uhc2rmi4+mQZMdUpkwXoPRCpzn0cZOWIbUyfou+AJEU="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-geometry/1.13.0": {
    "jar": "sha256-4F9wjhpYkCgWE7StP0ZmLbxstOdzm0evi8IfXqK/3sA=",
-   "module": "sha256-lgY5RYrHHYAmeBycgQlZvy934QBfJrQtaBgXh3Wuef8=",
-   "pom": "sha256-GIu2/Oyofnc5t+FNmodYO6JUZCl1hmr/RmQMSSNmWt8="
+   "module": "sha256-wFxujTTPs+lo59oY6qh9elNEsp8tE9q9bj0CGBfpTZs=",
+   "pom": "sha256-lAwHsmQ9XrUU4WfXyEFFTPcHVYuHBHM3tm4KsWXNyfM="
   },
-  "org/jetbrains/compose/ui#ui-graphics-android/1.13.0-rc01": {
-   "module": "sha256-TQhSuIuOtmWAWLz2C5kscQVOnoduOUdZsnAAaqnQUtk=",
-   "pom": "sha256-GIzE0Atl6ecLfDEWgINvRd9SR2c2IZrU2JU0XYYoYWQ="
+  "org/jetbrains/compose/ui#ui-graphics-android/1.13.0": {
+   "module": "sha256-8wZ4Qsq9hFGWtc158diAsgCDD3Rl7GZFCouG05Agpd0=",
+   "pom": "sha256-vp0yuUq6S8OuSDfHIDH4NmdLakHSwBQpflYahPR6zB8="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.11.1": {
    "jar": "sha256-x9diDHjw5kBS8fKN9UqWmzbPSRjnlltWaHWFVWk0blk=",
    "module": "sha256-eMKnTI0R9NfIxAE9ksmqkhML4wYloE7VvyK7UkziRcM=",
    "pom": "sha256-sbg9CWCygnJssIXQPwsmx2CvmcQ1mgeuiIqmAOwZ+8U="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.13.0": {
    "jar": "sha256-8Hc18EB/8cMgsMRwuGpk9zZ7Ptw8G2nk7aXlMTQQK9M=",
-   "module": "sha256-v+6pBl/AFGkVmzPHb9ua2BnP+SsdSyyl1VgYWb7AjJk=",
-   "pom": "sha256-3i8do1fFIbzb2g/DyVHXEa2QwzwDcvncjl7jACZ+zpc="
+   "module": "sha256-FtGq8YBh1ai+dZan5dQUF+uyeRVGqnENSSSrrOPbzSs=",
+   "pom": "sha256-qYzRXmmFJ4OdmUhOpy/1J/sUyX0qDNE2OznTWJe+WvQ="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.7.3": {
    "module": "sha256-mkUUyustRiJHaaj8jZ0CgvAV8qz/Z8OzkJ857e3FvE4=",
@@ -6960,35 +6946,35 @@
    "module": "sha256-tpQ8gMILb9kA87BdGA9sM57hr/lwzCwkBynffqLVrcM=",
    "pom": "sha256-viVG3yJSbHlBYGA8xjebffDlMd4Hf4UQNB4AT90WkS8="
   },
-  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.13.0-rc01": {
-   "module": "sha256-KS5lY3RtI9SMZJxNJRvxmroDz59XCjbfjhu6vVXfPQE=",
-   "pom": "sha256-rUyEaP9kCxCqYb5pfo5FU5xw/r4XcuebvFDvnBnHL0I="
+  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.13.0": {
+   "module": "sha256-twvR2f3LE22hx15pMqVo/BFru4ZJU9MTF1nLXPHfttY=",
+   "pom": "sha256-uK4vuqqR1yW67YDs5gdDkRm3Lb60FA1Bw6aVuQgSFFE="
   },
-  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-graphics-iosarm64/1.13.0/metadata": {
    "jar": "sha256-HAX315VMiad5fdaqwouQK9QVl+lexMx/vr+WzhDgJ/4="
   },
-  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-RKfUyXBKKcwZoFgYNxVjvCD2SDFl46uPtUy94Dp38vM=",
-   "pom": "sha256-iU5V6ZQsghsfinLIcF2tA8ZD77UJdaIU3i/v+/x0e+o="
+  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.13.0": {
+   "module": "sha256-2qLpWkZ6Irn0aakGk+BrdeFMTpcyEtXyZ7pYSpiXmqU=",
+   "pom": "sha256-DulVhitFTE+WDOYZb1vF8nihn0jh76ec4QCnNXfG4c4="
   },
-  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-graphics-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-HAX315VMiad5fdaqwouQK9QVl+lexMx/vr+WzhDgJ/4="
   },
-  "org/jetbrains/compose/ui#ui-graphics-macosarm64/1.13.0-rc01": {
-   "module": "sha256-BElvsUZE1NFSiDUEVzv+Me6NsAQLZIL9Ci7SXTLiZQ0=",
-   "pom": "sha256-mT3g0J8AJU1pm98R93lL6rYZwoWUDfvZLiInQSLsn18="
+  "org/jetbrains/compose/ui#ui-graphics-macosarm64/1.13.0": {
+   "module": "sha256-RbRMBbAP2XMALAX/1CH1/IGTkr9HnEL0EAkVK2bPeUA=",
+   "pom": "sha256-YWWw9NQYyoeCz8VSsq5WJVTzVa7aZMX0NxfuRyXeTGw="
   },
-  "org/jetbrains/compose/ui#ui-graphics-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-graphics-macosarm64/1.13.0/metadata": {
    "jar": "sha256-HAX315VMiad5fdaqwouQK9QVl+lexMx/vr+WzhDgJ/4="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.11.1": {
    "module": "sha256-26V/jt8uDPbelpKYFQXGi+Tnj+7yhS7c2s/JFfs68Sc=",
    "pom": "sha256-d6XkNSQTllS293GgVBAofQEc7sjnq3roZCcE/Up5L2o="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-graphics/1.13.0": {
    "jar": "sha256-5toGO+SQenMW1QDxDHX6Krzurr9C9dFU6W+SyHxJGew=",
-   "module": "sha256-VrLbrgwjEIHqded7zMYH3nkIVgTiLrSxL2QTGD0pksc=",
-   "pom": "sha256-NmCGxSEm0mIpeBwjFqiuUmid6d2RB1p//iYvm177YR8="
+   "module": "sha256-V4+EwBwEKReP7+mBhhYMIThROnj6sOmX0TnnbKkiEjg=",
+   "pom": "sha256-9z+2vzMyAU2MRjN3n75u9M1sR/WcOJ7QSZI3EBQ7M+0="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.7.3": {
    "module": "sha256-dMm43c/QPjFGCJ5dreV3iQiby4hIzYuWp7MBOjNFt48=",
@@ -6998,268 +6984,268 @@
    "module": "sha256-ttJkrI5cSN1PbxPZ/YGQeA8aOG5KEL2Qw7sFVlLUdAE=",
    "pom": "sha256-Fg1bjrRrnNaYMU32OM+sNDC5aC3fm1RAG3kWxjd7z6c="
   },
-  "org/jetbrains/compose/ui#ui-iosarm64/1.13.0-rc01": {
-   "module": "sha256-HUOhF5Z5zeHpOekJic4KFGIiBnq3HKAZ1GrGdKHKGYg=",
-   "pom": "sha256-cuBbBkxJG8SkyKWaKCNT+aqmOHsTRa9c6bDsbFJudTE="
+  "org/jetbrains/compose/ui#ui-iosarm64/1.13.0": {
+   "module": "sha256-HMChkCIthUHT+Kd4LMXQL1isr0slRUdZB1dCRMY1CX0=",
+   "pom": "sha256-xXN6KFXt4zhsE/gr2pYM53HrROCE1T3C3dsl/A06rZ8="
   },
-  "org/jetbrains/compose/ui#ui-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-iosarm64/1.13.0/metadata": {
    "jar": "sha256-59W+9lLSvyK49ey3qQFmlfKnAQ4/BCflIxlV2HtXp7c="
   },
-  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-TTt/U8a7q5pCWlif/DVyGEx2ziKDYuslrS7oR7xY+bE=",
-   "pom": "sha256-6o/SLUgbSEW2DIUuo1XVwZHV/w9lMUfpCgUOBh8CwcE="
+  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.13.0": {
+   "module": "sha256-lraq7t+5iTyYqPjPQ511iaAVXXMKA8tdxLnzF19L584=",
+   "pom": "sha256-35rYhd7Q5zhyQxM7VQhjra+KxfSA7Ot0dS868QmU9oI="
   },
-  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-59W+9lLSvyK49ey3qQFmlfKnAQ4/BCflIxlV2HtXp7c="
   },
-  "org/jetbrains/compose/ui#ui-macosarm64/1.13.0-rc01": {
-   "module": "sha256-bptBgXgKMwxQ88V2dMkqdaTTYm+GCdRn9paPCKacyyQ=",
-   "pom": "sha256-rN2/XrS4liIGkXnRFgY/zj+zwA0RzLhvsX2AscSS1e0="
+  "org/jetbrains/compose/ui#ui-macosarm64/1.13.0": {
+   "module": "sha256-zOhICL7En+H9jj0uGPf+aEnhT0GO9ucB1zKMqW7XXUY=",
+   "pom": "sha256-CN71UHw1TvtSUU53MemK9/C9zbbXUNh3+PUtyAXAh3c="
   },
-  "org/jetbrains/compose/ui#ui-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-macosarm64/1.13.0/metadata": {
    "jar": "sha256-59W+9lLSvyK49ey3qQFmlfKnAQ4/BCflIxlV2HtXp7c="
   },
-  "org/jetbrains/compose/ui#ui-skiko-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-skiko-desktop/1.13.0": {
    "jar": "sha256-rUorDox0y2JQPQFFPFvT0F/Cn4A+vH4kxyNdes8ktvI=",
-   "module": "sha256-q+045S6OdkW6xi3Dcz1K6nXtdnSvGEOEoOVI371jGVU=",
-   "pom": "sha256-gbAaBoBcqzQogTOdG14LiqQ0lBoH938z7oEK2QP9u4Y="
+   "module": "sha256-BXD2dSp6lkc8Db6g3bGBl+UpbptbSX+q2wduQJG6/Ro=",
+   "pom": "sha256-ROyKd68IQvZA6xY9ZSgtO/1JkE0aItQ/npxy/J4iKDg="
   },
-  "org/jetbrains/compose/ui#ui-skiko-iosarm64/1.13.0-rc01": {
-   "module": "sha256-xIK2u7GxBf0Y3YiXLvoq0YGdCYM8qeIJV7EFjb/47cw=",
-   "pom": "sha256-4JJMRJiRp6r+cIUjERHLkoy1C7CQNmhCmit0GiqBCtY="
+  "org/jetbrains/compose/ui#ui-skiko-iosarm64/1.13.0": {
+   "module": "sha256-LmL0D3ZkSFOh20iDq4VDJYaHdgRYh93xW4YPg1fQVA0=",
+   "pom": "sha256-srkvV3MbFg6BilJ45ArMwq9MFd1k4ecz1mIOjoVq25k="
   },
-  "org/jetbrains/compose/ui#ui-skiko-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-skiko-iosarm64/1.13.0/metadata": {
    "jar": "sha256-gySXxiqsxrfS6B+i28Rjgj9Ee/osmYH5l6G+y80C1eI="
   },
-  "org/jetbrains/compose/ui#ui-skiko-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-bkDNe58RUrVHFTDjyiSQDpSwz4ZeW1PLs0/VOcLpI3g=",
-   "pom": "sha256-nhXXu/XNSBuum33QSyOrsVihi0wPOpp9kkaAYyhY+jc="
+  "org/jetbrains/compose/ui#ui-skiko-iossimulatorarm64/1.13.0": {
+   "module": "sha256-+0Yv4VFPmBtmPt0EjxEaG8Y2SREeqhPy7bE7zqD/PW4=",
+   "pom": "sha256-qe7Y1PTGNS6XOHR/8ceDVKy2ByPY4VHpjbQGOf+WwW0="
   },
-  "org/jetbrains/compose/ui#ui-skiko-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-skiko-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-gySXxiqsxrfS6B+i28Rjgj9Ee/osmYH5l6G+y80C1eI="
   },
-  "org/jetbrains/compose/ui#ui-skiko-macosarm64/1.13.0-rc01": {
-   "module": "sha256-OBYcMi9wtKtIyig048/XOituDvk4ZBodfq7vqRNvj5Q=",
-   "pom": "sha256-lsHPtgwb5RTYxLVhIBywfpRXaptQaqN/13Pq9/FSeyQ="
+  "org/jetbrains/compose/ui#ui-skiko-macosarm64/1.13.0": {
+   "module": "sha256-lUYCdtNSQVEVFQt+k2HhTeCbwBCS4ytgZsQyXLFUYHI=",
+   "pom": "sha256-9CXHB8asWl0mOAxwSN8fCr5KiddHVzBgY5vXXKHC0D0="
   },
-  "org/jetbrains/compose/ui#ui-skiko-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-skiko-macosarm64/1.13.0/metadata": {
    "jar": "sha256-gySXxiqsxrfS6B+i28Rjgj9Ee/osmYH5l6G+y80C1eI="
   },
-  "org/jetbrains/compose/ui#ui-skiko/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-skiko/1.13.0": {
    "jar": "sha256-sStWnphr3+l1gMO1Z+HdgzNZxU7HokfnynKwF5XRrHU=",
-   "module": "sha256-M1+ZU2PiFKE8CX9LsK1GRUUIC+z4dt0t7X5+KPNNw3U=",
-   "pom": "sha256-i6GvjQq+CQIxqRdwNQrqIyv8akJ1QH48UAc8sv/jsso="
+   "module": "sha256-+pS1bZ+5DkU+EuIL7qELXgYaOr0nzh/YB+MW07QUviM=",
+   "pom": "sha256-UjaThzQ+QD6V4gZHFULjdpDgV2VEW8Rq4CNMIZWlOig="
   },
-  "org/jetbrains/compose/ui#ui-text-android/1.13.0-rc01": {
-   "module": "sha256-IEr1b0tMidC/+YpzVj4Ai4FRKai2vqyTSsFnpiXqbok=",
-   "pom": "sha256-ktIohcFO2nNPywHqKfGGwCv9TUDCsFIBQTl0QVSoO8o="
+  "org/jetbrains/compose/ui#ui-text-android/1.13.0": {
+   "module": "sha256-FHXMM66qe15rQleeqppu/zebptWG58o9g5bb72wgHvs=",
+   "pom": "sha256-VJWI20ycC0sjcDWj4Q+w0fo/hU9oR7l36mnyQ43vbRk="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.11.1": {
    "jar": "sha256-wajOseh1xvG7LmfsqHePwEAn3WGPMaafiGNoy9017uw=",
    "module": "sha256-9scak1ko0uAWzsZveE52qtzUKhnXaKyBrXpFUXSgt1I=",
    "pom": "sha256-hcEWmHvTA0hEYx1kLTP9goNcuZqc7J2bZ94s4wNDQNE="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.13.0-rc01": {
-   "jar": "sha256-Y/qNv/tjX6QyNqBuFjV/aY3sToviumCj4xbc5rSoLb8=",
-   "module": "sha256-tql888TlUSF5bFOGPMUvULeT6kAm4bmOCQ+r/5AluL8=",
-   "pom": "sha256-ob4nufEIWmlvASyvMlDhBv6nlRRapbISQqoLj/g++5s="
+  "org/jetbrains/compose/ui#ui-text-desktop/1.13.0": {
+   "jar": "sha256-855I7AyJa1Ahh774xwfvbIki9jxG0tRwRflPhXVmkxU=",
+   "module": "sha256-BBwegh6Rg4LDkfiSu4FtOXyw8do7GEfN1CguZENprrE=",
+   "pom": "sha256-2QoDLc+55rI5raKj+LHfBJ55cvEB7EfC+2ir86rfmPI="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.9.1": {
    "module": "sha256-g3cBvn0yU8FDn4EYNZMj5dH1oR/2oaIXoERAfl7arxM=",
    "pom": "sha256-9nwTgtZYwqjMJ3HfGLWRZr5YUZXF2maEnRMMP/rEL1E="
   },
-  "org/jetbrains/compose/ui#ui-text-iosarm64/1.13.0-rc01": {
-   "module": "sha256-6bQJ+AYGEnNSMedjshcpwqG667I2NjVP+z1Dg0ve3jI=",
-   "pom": "sha256-/5iJ0mrDsJ4ddNKH3yIZnJklIlgNTataUXHEkdqnhlE="
+  "org/jetbrains/compose/ui#ui-text-iosarm64/1.13.0": {
+   "module": "sha256-6r7gvWENm+WWeAhJKZLsp9PrIVRrEDnzCSpvH9tUgBI=",
+   "pom": "sha256-JUgX5YGIb3KGRKdnjRNa+Ouw9SlrRLTvpenRCQGgPUA="
   },
-  "org/jetbrains/compose/ui#ui-text-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-text-iosarm64/1.13.0/metadata": {
    "jar": "sha256-Yr53NTKzNhgTJyKjJfhsFDUc3KV7xhqwqfF6/JY41Oo="
   },
-  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-PHXpM1ZrEH+U4oB6rN3HsAdfLCEXbScYwZxf3mDMbF0=",
-   "pom": "sha256-pAaRuJO2XonkuHq1wdXq2l2xuHbBiOJAR/eD2sVZMIY="
+  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.13.0": {
+   "module": "sha256-HWskPNVGtSq+2pLEOHA5mvtbiLmt5dLkuPSlO9x/aEM=",
+   "pom": "sha256-LXqTGzoqXRyPKhar5tZGCyw4W0EdWti37KQHUVZUEvM="
   },
-  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-text-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-Yr53NTKzNhgTJyKjJfhsFDUc3KV7xhqwqfF6/JY41Oo="
   },
-  "org/jetbrains/compose/ui#ui-text-macosarm64/1.13.0-rc01": {
-   "module": "sha256-a8PoZlD4KbGg6C5xiRA5VnrAjrRP+z3hFDErHcZksZ0=",
-   "pom": "sha256-4K91vzUz5sRlGYshj2JvOMr7EimRwM7K3P4cerk18CI="
+  "org/jetbrains/compose/ui#ui-text-macosarm64/1.13.0": {
+   "module": "sha256-PaeWqgISYeGKKFI0iEjySFQneyDIvkL46RVEzFoB9rs=",
+   "pom": "sha256-lo3J/fY04NsxLvAKxgvfVvMh4yQtcHJYMYnHKZsXrK4="
   },
-  "org/jetbrains/compose/ui#ui-text-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-text-macosarm64/1.13.0/metadata": {
    "jar": "sha256-Yr53NTKzNhgTJyKjJfhsFDUc3KV7xhqwqfF6/JY41Oo="
   },
   "org/jetbrains/compose/ui#ui-text/1.11.1": {
    "module": "sha256-YymeOu/iaYtpeI/e/NDyz6C41ybk/Uxw0119qvexek0=",
    "pom": "sha256-LoyJ7XELS9uTjWgqHFaY+ubFVMleMoRCAchw1mAEpNQ="
   },
-  "org/jetbrains/compose/ui#ui-text/1.13.0-rc01": {
-   "jar": "sha256-S8HpUbuRKu92cSWCFk3g9qM/yML8z3yzL/SCSplNeZI=",
-   "module": "sha256-Z0UqK0rumGNcSndR6E7Lh8fYgHhR6EEpOjRxyem58NA=",
-   "pom": "sha256-EGNNu7w8+hqvjpSm5S12gnxC9WHjO7bmpilUNepi18s="
+  "org/jetbrains/compose/ui#ui-text/1.13.0": {
+   "jar": "sha256-lchmo/UgcPcBwOFUmqaeWdkF4XvLAO0D6XRgLoIVFZY=",
+   "module": "sha256-CSngygwdRT/7n6UECP+DdoFzgW8MXOadOhD8yFVcfZQ=",
+   "pom": "sha256-hgS4NRpiG25aLPVUDFCltUsS2HCdYQNMDzt1VOqTgtI="
   },
   "org/jetbrains/compose/ui#ui-text/1.9.1": {
    "module": "sha256-lEvw4Xg0uVarRga3jgXG90MxqSVAcnYJ0Qq1cjd6F9k=",
    "pom": "sha256-jEFrj59tZfdBvaLWzwySOJjfJyA99Q2alHSiLNDhQig="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-android/1.13.0-rc01": {
-   "module": "sha256-boWCRs5uG5q+WciOj7tvGc9Rci2eNB8J774lypE7qgk=",
-   "pom": "sha256-DKYRLQQ2GHjkVJXopVWOAYxdOgD3BtqF3MX6lXtatsU="
+  "org/jetbrains/compose/ui#ui-tooling-preview-android/1.13.0": {
+   "module": "sha256-4IFruNDhrM81h8Dge+4IKPMq4TlAOX8lqupNv1KydJw=",
+   "pom": "sha256-wmoOsqqssoyMWwGSN+qaW1KrfZFb21yL0SpOwPSWZvo="
   },
   "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.11.1": {
    "jar": "sha256-YNOpE+VQpAdiSNYhBc0Ki1xsgHzwnF3nLLr0KI3FKpA=",
    "module": "sha256-EtH9xNyF1SIYoD3GzD4QHchll8+PW9APQvBYmUqHVXE=",
    "pom": "sha256-tTgw2EyCDGaI3pFSDEL2l3dQ00gqJKLfOQWS86F3/9A="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.13.0": {
    "jar": "sha256-jwGsS+MBqY21xKI5mAHNoPcZyjRNtvM8ZZK+ogGSxU0=",
-   "module": "sha256-xtVzDPVJJINWOgZh22STwcHhR6xlh23SAfDumtTZUrw=",
-   "pom": "sha256-8AyDKFtTaqHa9fA4qcJXwk1cIwsHbsK/N3l2HEh2uIk="
+   "module": "sha256-ASVeLtB5Dn08oXI5nfQZ5Ker2INKxFFOEKz5k4ui534=",
+   "pom": "sha256-rghPWOxNTYHKmWl8XyedoU8V/cLwOMusGWoN3Gi3X2I="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-iosarm64/1.13.0-rc01": {
-   "module": "sha256-TbV6WpeMav/4auG89xvfdKw1iVqThzx1jlX/Lbtw/Ww=",
-   "pom": "sha256-c+QnHs/iwFgKI4/1GACPb8mDzVGoK4Q/kwZwdX8p0MA="
+  "org/jetbrains/compose/ui#ui-tooling-preview-iosarm64/1.13.0": {
+   "module": "sha256-g4xNLYIWgWuSEtr5kMx1wV7PnhdY+8kiCJtu/5bXwA8=",
+   "pom": "sha256-x5mjGac20GCJ4/ZxqDrH8JSiPNkAVtH2+GthfQdoxHI="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-iosarm64/1.13.0/metadata": {
    "jar": "sha256-9QMIIVRlISaMWIRPGV+t+Yer7mVsAxXIcHYHmIhWQKc="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-Qf9vZ4PVcMOhsYHbrUr7Y06Cyec2lyttjdemS+xN6MU=",
-   "pom": "sha256-Vr5pZEftkcaG9BbJziJIkXRHoe0OfQdi5lEsPYlAx+8="
+  "org/jetbrains/compose/ui#ui-tooling-preview-iossimulatorarm64/1.13.0": {
+   "module": "sha256-UTHI0MaZX/7qhpB+N/QzoK61xV7ONoIIaLLLWYBIlr0=",
+   "pom": "sha256-NUHLfNXESBle3Y2ks5LT79I6GvBd00knXagapWqMgh4="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-9QMIIVRlISaMWIRPGV+t+Yer7mVsAxXIcHYHmIhWQKc="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-macosarm64/1.13.0-rc01": {
-   "module": "sha256-dZptmVQFrSwfmCQxZ8nDdKYHnlyviE9IGulxxvLUpjE=",
-   "pom": "sha256-V5EyvJtWPkfKjAb6Onth4hgdlik3ClzJbRRaozAuL+8="
+  "org/jetbrains/compose/ui#ui-tooling-preview-macosarm64/1.13.0": {
+   "module": "sha256-gmVFJm3p1E9l8+e9do4b5kDsdqh5uu9zEom00fecJzI=",
+   "pom": "sha256-rOdECDW6Yca6h1f2ocn0dQiKBgCB3MPk/MD9bSx2Z4k="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-macosarm64/1.13.0/metadata": {
    "jar": "sha256-9QMIIVRlISaMWIRPGV+t+Yer7mVsAxXIcHYHmIhWQKc="
   },
   "org/jetbrains/compose/ui#ui-tooling-preview/1.11.1": {
    "module": "sha256-eI6dM0RECTpSX6AYmyTJak3yVxX5NhV11yxzuVAyttI=",
    "pom": "sha256-n+vWaCE0Zl/E6ucbMa3AtpZcHO6nOaBH1PoovUdi06o="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.13.0": {
    "jar": "sha256-WGn9hORaM0l4ttHVk4wZJnLPEEI8xSwdRPQG8MrPGmw=",
-   "module": "sha256-1+82pCevo6i08+BUIW76bvskICznkJan85Nli/5da80=",
-   "pom": "sha256-dCdTM0kl99Lmk6qCX+wtQCPNV/U2g+iSdHWD9s4OBlk="
+   "module": "sha256-GfHq1A6BZ6/OHtKj3VLdcqE6062m1Nk7T0JsAv6D8rg=",
+   "pom": "sha256-1Lb4BRErH+e+TpLeKxV2M4EF5rleJcHfJ+RuWfewq9k="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.13.0-rc01": {
-   "module": "sha256-law6MfnFIKv6joQIt+JYOeepGkFFnGaqj2I3xG/EAJc=",
-   "pom": "sha256-kj2fmFFGL3bJS8IvQrAsYB29BrYTyzfgFY7KU8IKmfU="
+  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.13.0": {
+   "module": "sha256-+uvRGTnRSrPpHLajKP6kdzmq3YJLc5qD+Ewtc08rOVs=",
+   "pom": "sha256-nzmD99g+r/GeBnfldilfYZyJk5B0KsKLI2hUVMr26J0="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-uikit-iosarm64/1.13.0/metadata": {
    "jar": "sha256-6IvjVsZGnd3fYLfWpIbmy6o6j01DRdp/3pt52ajtO2A="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-b1gwgC30iHzdTCRlWxYufkG/1fzRJtqyzYcbLubc1Mk=",
-   "pom": "sha256-Gvvdt6Nere80I0b4i+D6JZHgXH3BoWYKnpAuTFAlWfE="
+  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.13.0": {
+   "module": "sha256-RLLr23Rdb6iaNqvGme8MgO+eds2now7wAv7ko92BzwI=",
+   "pom": "sha256-fBKyLvLd6cwraUBj4hNOsLV0nv+x2sLJmdvUtwFyj7E="
   },
-  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-uikit-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-6IvjVsZGnd3fYLfWpIbmy6o6j01DRdp/3pt52ajtO2A="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-uikit/1.13.0": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-Kkjgerme73pHISlKeaDCbfZfIav6QjbfJyMO8vVgR48=",
-   "pom": "sha256-x9htR3rKEylaWDpxE/uvCfuJg8HqI0ceXwsxN8OVfMc="
+   "module": "sha256-qKjs3NVSrxekf/SDxd53+G+ur5AFSAZvogSBy9491wo=",
+   "pom": "sha256-KdswFuKmCTX9wbcuNyA/CrpBqstPy4Mjg28ZuCru/zI="
   },
-  "org/jetbrains/compose/ui#ui-unit-android/1.13.0-rc01": {
-   "module": "sha256-OGawGfkO2RO9PTqGQIbjXys0wLcVVHGOLON734jnM7M=",
-   "pom": "sha256-E+YyJnelDTsLdb/F7BIkr6/sAfiZKVtPe7tfrIEU3Yc="
+  "org/jetbrains/compose/ui#ui-unit-android/1.13.0": {
+   "module": "sha256-1Pk/i9f4pBA9hZkblmbIJp/ps6HsMAFpDxVpcYsJxIQ=",
+   "pom": "sha256-Gzvpy8RCgTaqcce8+oQtWHnczlaV8E5Gb9dO7vXKJIU="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.11.1": {
    "jar": "sha256-nJGGiwvZZ9ZPcm7cMZyJXjWYcaRO9+ddxp/wytRqwNo=",
    "module": "sha256-mmIUrNREcxfb9da5Xj7DopDK15Gca8W7p/n2ETT/LzY=",
    "pom": "sha256-QWbnNxm2rjaMRwE8mTjZ032FOOmST2YhsxRj92gg83s="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.13.0": {
    "jar": "sha256-GK7QBlvJ42EAzZinE6yVR5lOM0+34AFvRmMdhUvT0BU=",
-   "module": "sha256-BMlOo2oCGL3ySAb/jla/4VLFbMRaA50Xm1jDpwtqEhA=",
-   "pom": "sha256-tC3RL63vltVQbtPfO3ohhI4gDuW5oAXLeIy1bybmgjU="
+   "module": "sha256-zE5+ScaD4aA74ItiiVA+Z6/DKLsbIQ7ixwu/FyohYGg=",
+   "pom": "sha256-LtnEMPBjW9IuueKWZCXji/ogLBSDWEEr1MuGa8GPGfg="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.7.3": {
    "module": "sha256-Tscp7nc71qd6x6bKCayPqPUFejgJjclUnYSm44ml7pw=",
    "pom": "sha256-n/eV5ZtaFbFZMYar9pUyNlEbMkb6s9lAhURyUxTDcKs="
   },
-  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.13.0-rc01": {
-   "module": "sha256-bqBGOpMVldRNZNswRzUAYbsqGJqQhYRC+DO57yUfgqo=",
-   "pom": "sha256-kvyB3dtfAE+YCaeMPWzFYutlOq6gRA1gS/AWOBOHHBU="
+  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.13.0": {
+   "module": "sha256-ylD8/ooAfUUFGmRUG5Cn9m5seiUKd0cLWauq5bX5yT4=",
+   "pom": "sha256-Qx6zmSSjvMHyc6bQInwPbObt4NU1bSjSNqtCq5rJNB4="
   },
-  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-unit-iosarm64/1.13.0/metadata": {
    "jar": "sha256-a+TgIOEse0OQkcJ6wyeuPOBgIgE1zO0Q1G0CKFUbf8w="
   },
-  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-0GeZoLrFfF45+LRE1wx1AC6xqaX0zb55N3IB3Jynns4=",
-   "pom": "sha256-+CpIz0U6hz9/kwYVQ80S4nNbagnqvoKe/hwLRlYkmb0="
+  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.13.0": {
+   "module": "sha256-Q7FOew/FGqzuoqCESQi28WiyPIUfKkOYD4SSnVHIh9A=",
+   "pom": "sha256-p2XjCW16+kvBt/FppJxgsFUBYSbzsYnbdfPOLiedJ2Q="
   },
-  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-unit-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-a+TgIOEse0OQkcJ6wyeuPOBgIgE1zO0Q1G0CKFUbf8w="
   },
-  "org/jetbrains/compose/ui#ui-unit-macosarm64/1.13.0-rc01": {
-   "module": "sha256-eenzHVuTrA/5Uzys+N7an5LhlmzH+8sSSKSE5TbGmiM=",
-   "pom": "sha256-KE5UAeZvq7zr7k0wI+aWwrVepQl1o9mMN5WnhhTkMP0="
+  "org/jetbrains/compose/ui#ui-unit-macosarm64/1.13.0": {
+   "module": "sha256-PRAAHPwzr3mpfIP2VCX6MOJRpWv1KvyCZRLFXHFMUj4=",
+   "pom": "sha256-rEySkuoQ7KUqtUxNFHUu7Nb1OCo5IG+RCn2VxPG/YR4="
   },
-  "org/jetbrains/compose/ui#ui-unit-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-unit-macosarm64/1.13.0/metadata": {
    "jar": "sha256-a+TgIOEse0OQkcJ6wyeuPOBgIgE1zO0Q1G0CKFUbf8w="
   },
   "org/jetbrains/compose/ui#ui-unit/1.11.1": {
    "module": "sha256-zR8anUPkHHrlt9gVAEbd4BPjxlayx62fol4c3gI2gLg=",
    "pom": "sha256-4CbxFkMTGn+jwtZzTgP4JX4+NS6eHxJpxDUh80EwiWs="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-unit/1.13.0": {
    "jar": "sha256-6iKhmCvwtzSD662xL4dgAj+Ts5tf0goiwYMvU9Ej4s8=",
-   "module": "sha256-5IwIh/C1Bp0yXd7Q5nDifo9L1NBEneVrF3UW0JjcBbA=",
-   "pom": "sha256-6T7RILDoQZvP/AN1fJVMnAS4s/EX3Fmum8GlG/bTkWo="
+   "module": "sha256-sOyNqbm9sy3fWDAy9LC91+vIyecFG56r/lJkvIwk1qs=",
+   "pom": "sha256-nCbrzaHk3z/KgARWSqegGxUJgXn9MZuU4zIgFxqQmKI="
   },
   "org/jetbrains/compose/ui#ui-unit/1.7.3": {
    "module": "sha256-12BSTnbgmCj0oa3tvG89ZGZ+g4GP9A2G8MXOANlIrWg=",
    "pom": "sha256-DA7+AYbpUYP+JYBBmDJNLy8xdwSEV0qQlrmLrAzZ/9E="
   },
-  "org/jetbrains/compose/ui#ui-util-android/1.13.0-rc01": {
-   "module": "sha256-nUSPa/tQp71HAPyu0Pw5YWDDOOWUhm96atpeDFQoIbQ=",
-   "pom": "sha256-K2wNuh5d5kNkLT+NLLrwOUe+OimL+PM2hAr1Cw7HYmg="
+  "org/jetbrains/compose/ui#ui-util-android/1.13.0": {
+   "module": "sha256-rzRDIMZJjjT9MLZMegovpqZ72LSze7Mk3fhEvE5xDV4=",
+   "pom": "sha256-wUz1EPUvzqEuMO5u1OUshE1ekPQG1AUTacden5u8p24="
   },
   "org/jetbrains/compose/ui#ui-util-desktop/1.11.1": {
    "jar": "sha256-c9BJMKkfuaIETywZjsbj8dphaWzLWaKI0f8KFbqwju0=",
    "module": "sha256-Y/eRvdSFrp2hu+mhKs192NlJRUi3rSxih7OCfgh99yM=",
    "pom": "sha256-x1kLUwQm1IyRQ+KYivDfHuWzWuIPm5kjrILdiJw4L8w="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-util-desktop/1.13.0": {
    "jar": "sha256-JINTJJkugOOV1EhEqzwEyrSMqKb+wTLz3hgJbZTbbow=",
-   "module": "sha256-eBilDGMgfvvix3wRE7NxxtjL7VMD3TGaLrtledNltqg=",
-   "pom": "sha256-EQYO/KrwaWZX28WQXXcva7OnHzfohEH+UAfWfrOegiE="
+   "module": "sha256-baIIjiJwsHORUSkYV2D7qmzfPjMo/3gksiPMk5polak=",
+   "pom": "sha256-7tcUi86celMeIorYWgV+XzBPxCX7VG4HE/wuv/PwyFU="
   },
-  "org/jetbrains/compose/ui#ui-util-iosarm64/1.13.0-rc01": {
-   "module": "sha256-icGzpzL7buFhJ9KBM243FGVTxrA1FS0UZz5ZpySHWk4=",
-   "pom": "sha256-UbVmtUjGdQoHNIJCX29hy/wcyauZ8IOiegzmkTql394="
+  "org/jetbrains/compose/ui#ui-util-iosarm64/1.13.0": {
+   "module": "sha256-5vYsuYiQieSSKvcC3t0N0CPVJMCabQvFCWXvwADcbTw=",
+   "pom": "sha256-xd597hF8cX3pF3/4H+fNmJyfIutR9BCSR+r3oVZYJKc="
   },
-  "org/jetbrains/compose/ui#ui-util-iosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-util-iosarm64/1.13.0/metadata": {
    "jar": "sha256-SbMQ3tod3MIhVxsSfSXac5PDPJZPWa7/NURCu9ScBmQ="
   },
-  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.13.0-rc01": {
-   "module": "sha256-rzE74oV6UzFKLXyabnpQ0ypq+pyD7bpX5MBQ9WCxhWo=",
-   "pom": "sha256-Z70IPHsB04Vn5JMqD4WdFp6qF0+UYQq4CZTQx9xCBIQ="
+  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.13.0": {
+   "module": "sha256-9YBcDv19ZM8zP9Oz0I7rOiOFiTWLHwev7x26bO9w+DY=",
+   "pom": "sha256-Vh19kZRtu+AGrwWjKHgAoUKaSsC1wg/r+i8RYLj7iNE="
   },
-  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-util-iossimulatorarm64/1.13.0/metadata": {
    "jar": "sha256-SbMQ3tod3MIhVxsSfSXac5PDPJZPWa7/NURCu9ScBmQ="
   },
-  "org/jetbrains/compose/ui#ui-util-macosarm64/1.13.0-rc01": {
-   "module": "sha256-UteXRiMcVZBu9y14xvJWHgPYVtfg5xxugODBn6YcAHc=",
-   "pom": "sha256-CetkpN5O3F7AKYyBySxNmpIyP781kM+bgjC9cyjndSU="
+  "org/jetbrains/compose/ui#ui-util-macosarm64/1.13.0": {
+   "module": "sha256-3FPjZy6oQC7RsC/RTT4N+SSBSgir4ICebeBbFgAyMIM=",
+   "pom": "sha256-9bj6AoqaibJ65bZte1fA/eyAMUw5Vr4ZdMulsLWW5uk="
   },
-  "org/jetbrains/compose/ui#ui-util-macosarm64/1.13.0-rc01/metadata": {
+  "org/jetbrains/compose/ui#ui-util-macosarm64/1.13.0/metadata": {
    "jar": "sha256-SbMQ3tod3MIhVxsSfSXac5PDPJZPWa7/NURCu9ScBmQ="
   },
   "org/jetbrains/compose/ui#ui-util/1.11.1": {
    "module": "sha256-j488kSfdGBmN9aMoBH7vbum/UU9aMNo9MD8D52ryrQg=",
    "pom": "sha256-adivGuv/w0tIRdaGyLuam1IJwDhhDFDDeBO6Az5dJhg="
   },
-  "org/jetbrains/compose/ui#ui-util/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-util/1.13.0": {
    "jar": "sha256-wohdCaf7ROFYCFsf3hVwKzGC/ux32V57oG+N88MnLLo=",
-   "module": "sha256-rYn6B7kf1/laqqeCDjaEigV0N/WTWbjfj5jUHGhNErg=",
-   "pom": "sha256-cu66rk/Fo+X4yNRGt51p3keYEctAQ9RDxHUj1gc6CaQ="
+   "module": "sha256-Ui/QghrLASsu4n/howzWOZ6seyVur1GzV12yTOxOR6Y=",
+   "pom": "sha256-bUserWOTCfRXHTpicYu9uXk769ClomX2FvSmhaeL1GQ="
   },
   "org/jetbrains/compose/ui#ui/1.11.1": {
    "module": "sha256-jOjNcE6cjIFg87/k3Ks2hqSNJUzQTMoyBHDn6HKifdI=",
@@ -7269,40 +7255,40 @@
    "module": "sha256-eWTWladEhGpnseYRLFAglh/kkBBSvL+iU6VdQv+mQF0=",
    "pom": "sha256-cdwDDaJff6W56oG/8Sp/jZ9eNgpo9ABUuCi8NsXoWe4="
   },
-  "org/jetbrains/compose/ui#ui/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui/1.13.0": {
    "jar": "sha256-YZmb9hQEEBuBzdWq1uLoR9I0TSF3GvkBE9pzC2Nsvt8=",
-   "module": "sha256-5n33aovNid4gidKhg7wz0mxN/ET2d2PBt/MmL4DKhnQ=",
-   "pom": "sha256-Am13xbJiH3wqCeu7i5UtCMa+3MJZSbLk5j0rk3eKv1Q="
+   "module": "sha256-IzIjMxDjFAi9+pMYtEN3AjXquRFDNjpl9QY/W/fdA1c=",
+   "pom": "sha256-LZAAYHtn+jX3nY83RUvT71h01LUUEIcWn9BWkXd+2Ug="
   },
   "org/jetbrains/compose/ui#ui/1.7.3": {
    "module": "sha256-J8FPurfduHkXlIICLhDqISQke00Ld75EiX1iR+2ISLs=",
    "pom": "sha256-GU5fG2j9V814sN/SkSawoXEy/jGvL06EnvVQnSjzie0="
   },
-  "org/jetbrains/compose/ui/ui-backhandler-macosarm64/1.13.0-rc01/ui-backhandler-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-backhandler-macosarm64/1.13.0/ui-backhandler-macosarm64-1.13.0": {
    "klib": "sha256-wnb92BgidR/GyvY7besU2mZxcoMQh7UW405lqTXi1Uk="
   },
-  "org/jetbrains/compose/ui/ui-geometry-macosarm64/1.13.0-rc01/ui-geometry-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-geometry-macosarm64/1.13.0/ui-geometry-macosarm64-1.13.0": {
    "klib": "sha256-cbYb+1ZlpYLvMA33zAUYBe4Bku7GJlvWhgsrgAoQvB4="
   },
-  "org/jetbrains/compose/ui/ui-graphics-macosarm64/1.13.0-rc01/ui-graphics-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-graphics-macosarm64/1.13.0/ui-graphics-macosarm64-1.13.0": {
    "klib": "sha256-IMrmtEFYneMWeqLpV+Ny8T7zhLPywEP6F/trRY0jQCQ="
   },
-  "org/jetbrains/compose/ui/ui-macosarm64/1.13.0-rc01/ui-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-macosarm64/1.13.0/ui-macosarm64-1.13.0": {
    "klib": "sha256-/EW0MrTfoC5nOxqOeYycqBYI/VtEbvz/Ag+d5RWmAkE="
   },
-  "org/jetbrains/compose/ui/ui-skiko-macosarm64/1.13.0-rc01/ui-skiko-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-skiko-macosarm64/1.13.0/ui-skiko-macosarm64-1.13.0": {
    "klib": "sha256-8GBo/A1sCn5peo/y4kSXzUTK3v5o46o4wK88kmu+HdM="
   },
-  "org/jetbrains/compose/ui/ui-text-macosarm64/1.13.0-rc01/ui-text-macosarm64-1.13.0-rc01": {
-   "klib": "sha256-wuu/NbdGdDyx2IqGAqIbLuE7yI7ItyIwMNaJ8zoqMtQ="
+  "org/jetbrains/compose/ui/ui-text-macosarm64/1.13.0/ui-text-macosarm64-1.13.0": {
+   "klib": "sha256-ufNYSpNA9ivZgqiAlrDr9c/t3fkarP9YmvbKQ6Jo1AI="
   },
-  "org/jetbrains/compose/ui/ui-tooling-preview-macosarm64/1.13.0-rc01/ui-tooling-preview-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-tooling-preview-macosarm64/1.13.0/ui-tooling-preview-macosarm64-1.13.0": {
    "klib": "sha256-yrTNU4Xbsqlxt4lkmp/Wa3/0w3GsAcBFUPsAP01EVo0="
   },
-  "org/jetbrains/compose/ui/ui-unit-macosarm64/1.13.0-rc01/ui-unit-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-unit-macosarm64/1.13.0/ui-unit-macosarm64-1.13.0": {
    "klib": "sha256-eE3Fnl6JkPpGmNJcF+Osk68fuLCQLQ1aZkT1Y+wM4qc="
   },
-  "org/jetbrains/compose/ui/ui-util-macosarm64/1.13.0-rc01/ui-util-macosarm64-1.13.0-rc01": {
+  "org/jetbrains/compose/ui/ui-util-macosarm64/1.13.0/ui-util-macosarm64-1.13.0": {
    "klib": "sha256-0fkx7CJfvNcHe1KCZqRsWDkS9+v19YFl59UpLnsGVcY="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 55f424673234..02c2461b7d61 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -29,19 +29,19 @@
 let
   gradle = gradle_9;
 
-  version = "3.11.0";
+  version = "3.15.0";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20261130";
-    hash = "sha256-i9BQmUv68e0GOqdoVkDuIUOGNBuwQRhc5U5+B1TfN5g=";
+    tag = "r20261217";
+    hash = "sha256-inpIHyhajo7C/DepHKtgc9GF02Y07U7upzPplyQF8Vg=";
   };
 
   # the helpers are built by gradle, so their crates are vendored
   # (util/crypto has its own lockfile). update.sh refreshes these hashes.
-  rootCargoHash = "sha256-GOSA7ejJtKBCRHsNPBrOkNrk9yeYB5doL/32YpQqJ0o=";
-  cryptoCargoHash = "sha256-Xq8sPC9WL5RfLCTnvfdbr5JmqmBEB0tnal+Mfcpu7VA=";
+  rootCargoHash = "sha256-8l0Bzv5ynuRx1B7Y7DOd5wHBj5pcP1MnwHvbOKZR1Os=";
+  cryptoCargoHash = "sha256-sYdjUx0bwUvyzO5wajKx8LgaxlwoJVauXh1XMP8kiNU=";
 
   rootCargoVendor = rustPlatform.fetchCargoVendor {
     pname = "keyguard-cargo-deps";
