From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maple-font: 7.9 -> 8.1
Date: Fri, 01 Jan 2027 16:05:11 +0000
Message-ID: <610205.patch.40c7dae5b0dd@nixpkgs.nixlore.dev>
In-Reply-To: <610205@nixpkgs.nixlore.dev>
References: <610205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610205/commits/40c7dae5b0dd0e7ca0c26a1496fdb90a8d03cbaa
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/maple-font/default.nix | 128 ++++++++++++--
 pkgs/data/fonts/maple-font/hashes.json | 220 ++++++++++++++++++++-----
 pkgs/data/fonts/maple-font/update.py   |  29 ++--
 3 files changed, 305 insertions(+), 72 deletions(-)

diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
index 9c63ca5dc915..3f46d57c031e 100644
--- a/pkgs/data/fonts/maple-font/default.nix
+++ b/pkgs/data/fonts/maple-font/default.nix
@@ -19,7 +19,7 @@ let
     }:
     stdenv.mkDerivation rec {
       inherit pname;
-      version = "7.9";
+      version = "8.1";
       src = fetchurl {
         url = "https://github.com/subframe7536/Maple-font/releases/download/v${version}/${pname}.zip";
         inherit hash;
@@ -49,7 +49,7 @@ let
       };
     };
 
-  typeVariants = {
+  commonTypeVariants = {
     truetype = {
       suffix = "TTF";
       desc = "monospace TrueType";
@@ -61,7 +61,7 @@ let
     };
 
     variable = {
-      suffix = "Variable";
+      suffix = "VF";
       desc = "monospace variable";
     };
 
@@ -85,14 +85,41 @@ let
       desc = "Nerd Font unhinted";
     };
 
-    CN = {
-      suffix = "CN";
-      desc = "monospace CN";
+    NF-CN-unhinted = {
+      suffix = "NF-CN-unhinted";
+      desc = "Nerd Font CN unhinted";
+    };
+
+    NF-TC-unhinted = {
+      suffix = "NF-TC-unhinted";
+      desc = "Nerd Font TC unhinted";
+    };
+
+    NF-JP-unhinted = {
+      suffix = "NF-JP-unhinted";
+      desc = "Nerd Font JP unhinted";
+    };
+
+    NF-KR-unhinted = {
+      suffix = "NF-KR-unhinted";
+      desc = "Nerd Font KR unhinted";
+    };
+  };
+
+  extraTypeVariants = {
+    NF-VF = {
+      suffix = "NF-VF";
+      desc = "Nerd Font variable";
+    };
+
+    NFMono-unhinted = {
+      suffix = "NFMono-unhinted";
+      desc = "Nerd Font Mono unhinted";
     };
 
-    CN-unhinted = {
-      suffix = "CN-unhinted";
-      desc = "monospace CN unhinted";
+    NFPropo-unhinted = {
+      suffix = "NFPropo-unhinted";
+      desc = "Nerd Font Propo unhinted";
     };
 
     NF-CN = {
@@ -100,12 +127,44 @@ let
       desc = "Nerd Font CN";
     };
 
-    NF-CN-unhinted = {
-      suffix = "NF-CN-unhinted";
-      desc = "Nerd Font CN unhinted";
+    NF-CN-VF = {
+      suffix = "NF-CN-VF";
+      desc = "Nerd Font CN variable";
+    };
+
+    NF-TC = {
+      suffix = "NF-TC";
+      desc = "Nerd Font TC";
+    };
+
+    NF-TC-VF = {
+      suffix = "NF-TC-VF";
+      desc = "Nerd Font TC variable";
+    };
+
+    NF-JP = {
+      suffix = "NF-JP";
+      desc = "Nerd Font JP";
+    };
+
+    NF-JP-VF = {
+      suffix = "NF-JP-VF";
+      desc = "Nerd Font JP variable";
+    };
+
+    NF-KR = {
+      suffix = "NF-KR";
+      desc = "Nerd Font KR";
+    };
+
+    NF-KR-VF = {
+      suffix = "NF-KR-VF";
+      desc = "Nerd Font KR variable";
     };
   };
 
+  typeVariants = commonTypeVariants // extraTypeVariants;
+
   ligatureVariants = {
     No-Ligature = {
       suffix = "NL";
@@ -121,6 +180,17 @@ let
     };
   };
 
+  widthVariants = {
+    Narrow = {
+      suffix = "NR";
+      desc = "Narrow";
+    };
+    Slim = {
+      suffix = "SL";
+      desc = "Slim";
+    };
+  };
+
   combinedFonts =
     lib.concatMapAttrs (
       ligName: ligVariant:
@@ -139,6 +209,40 @@ let
         }
       ) typeVariants
     ) ligatureVariants
+    // lib.concatMapAttrs (
+      widthName: widthVariant:
+      lib.concatMapAttrs (
+        typeName: typeVariant:
+        let
+          pname = "MapleMono${widthVariant.suffix}-${typeVariant.suffix}";
+        in
+        {
+          "${widthVariant.suffix}-${typeVariant.suffix}" = maple-font {
+            inherit pname;
+            desc = "${widthVariant.desc} ${typeVariant.desc}";
+            hash = hashes.${pname};
+            inherit (typeVariant) suffix;
+          };
+        }
+      ) commonTypeVariants
+      // lib.concatMapAttrs (
+        ligName: ligVariant:
+        lib.concatMapAttrs (
+          typeName: typeVariant:
+          let
+            pname = "MapleMono${ligVariant.suffix}${widthVariant.suffix}-${typeVariant.suffix}";
+          in
+          {
+            "${ligVariant.suffix}${widthVariant.suffix}-${typeVariant.suffix}" = maple-font {
+              inherit pname;
+              desc = "${ligVariant.desc} ${widthVariant.desc} ${typeVariant.desc}";
+              hash = hashes.${pname};
+              inherit (typeVariant) suffix;
+            };
+          }
+        ) commonTypeVariants
+      ) ligatureVariants
+    ) widthVariants
     // lib.mapAttrs (
       _: value:
       let
diff --git a/pkgs/data/fonts/maple-font/hashes.json b/pkgs/data/fonts/maple-font/hashes.json
index 7346d8bef1a0..428ce18e7ed9 100644
--- a/pkgs/data/fonts/maple-font/hashes.json
+++ b/pkgs/data/fonts/maple-font/hashes.json
@@ -1,46 +1,178 @@
 {
-  "MapleMono-CN-unhinted": "sha256-1By3JyHpnP5PvRp7DxgqATRX3kaqYSAY+STdAkaZ07k=",
-  "MapleMono-CN": "sha256-yx55ssI9/3cq41F4TvK4RFSmGzkg6bIL1dtL8gfkRy0=",
-  "MapleMono-NF-CN-unhinted": "sha256-q4hSKTLPQBXf/q723txZoipf7+zcxuWD2fzZl9pbfKw=",
-  "MapleMono-NF-CN": "sha256-r5E7YyKQU0iz9Q5Dl/7cNbOogNte/8znlpADBR3NPpQ=",
-  "MapleMono-NF-unhinted": "sha256-gkjWJgZgvhBmtevpDSUTFYLfg4PzjbHChN0fLcnStG4=",
-  "MapleMono-NF": "sha256-WQmLh8iV2HFjXTdoDogACuKysltVQoGVsijsWJ41+4k=",
-  "MapleMono-OTF": "sha256-7PR7hRrkABsAVkOZURr43JYVM5066d7VToVH1tGtPaE=",
-  "MapleMono-TTF-AutoHint": "sha256-yDtFoH3Nzqy9SZhqhitW9g8xyLl2VG+uoaPyuj26QDU=",
-  "MapleMono-TTF": "sha256-OjX48Gab7z3e2d8gjMRSam91cyEOE0gW6QhKiYEnHXU=",
-  "MapleMono-Variable": "sha256-ueV2d8xOwGnOF4vZZdZs0UvSbBLjfYnXhv+Vkzm/jJM=",
-  "MapleMono-Woff2": "sha256-XjjoOwB+cVfCU8P1fApvgEFTePSFnUPrPPSx2FgAFoE=",
-  "MapleMonoNL-CN-unhinted": "sha256-gL9tuJILKZnZAOCPnlAx92hrrrctvbgIkfLBrpzsYG8=",
-  "MapleMonoNL-CN": "sha256-/Vpcmg3MBLNWta2pe5Imac7AnUfzLHiGq+PLLam0NkM=",
-  "MapleMonoNL-NF-CN-unhinted": "sha256-bTCsaUJyaltTEXyC5rN4FErAKmKo5rKHArlh24Y5Csk=",
-  "MapleMonoNL-NF-CN": "sha256-YQPTpz0Ald5rNOcJ8+yvEUfjWrdxfAMGjgfAuwqO+i4=",
-  "MapleMonoNL-NF-unhinted": "sha256-a3HytphxXBmdYH+nKbvEcqKYwQcvW1xRX3ykBX/OYAk=",
-  "MapleMonoNL-NF": "sha256-9rLG0ZgcozhylEnboMrwe6BXUe3R1LR0tG17MWs8DbM=",
-  "MapleMonoNL-OTF": "sha256-BZ4gVgTqrvxm8ECuwY9w7WLawY5Fq01g4DhHIUZD7wU=",
-  "MapleMonoNL-TTF-AutoHint": "sha256-rY2oGaoCVK84agd+OaNHZXqoxu/1WF4mEx9jcyGiq38=",
-  "MapleMonoNL-TTF": "sha256-L39wKhIc2RB1GEnd529DHYGlvhYYUH9XJGBtMUcCi4g=",
-  "MapleMonoNL-Variable": "sha256-v8LYpGBQ6Nc9p8CaWbrawexuvSz/Z4NUj5AFzlQluE8=",
-  "MapleMonoNL-Woff2": "sha256-7mjuolU/srX/+6abV+y15bpd1hMnhUhckA4+aA7X0iE=",
-  "MapleMonoNormal-CN-unhinted": "sha256-Sw23bRf9ED1lSGIoegf4O3xUeZFyixRRIq2kIB/Zqo0=",
-  "MapleMonoNormal-CN": "sha256-DulVez9MlFZLZnpF7p+yKBj4gNh78XBofHs9AVHFhMs=",
-  "MapleMonoNormal-NF-CN-unhinted": "sha256-pP+Bq2LsS+uwp+vNA1KJ/txVGKTy9j3JeBQfZ9GfGBw=",
-  "MapleMonoNormal-NF-CN": "sha256-JK6xTtdW14sRLmaS6gLGaeFq+qDwHnv9uzfS5j+kX6c=",
-  "MapleMonoNormal-NF-unhinted": "sha256-bjAfckcoVuGy8vkdJSKka0G2rgwUyY7IIDLb/B2CC8k=",
-  "MapleMonoNormal-NF": "sha256-3xwaXueEwooa0iiuEzXTu4I5rEg9udt/O6mGEE4Gl3I=",
-  "MapleMonoNormal-OTF": "sha256-aVSCsamEDYfh+yU2e7R4zcULFWYQX7q1QC1KoA87sPo=",
-  "MapleMonoNormal-TTF-AutoHint": "sha256-1MeM5hxkmVoM58MGY14xsCfveFETEJrL2amWf5yHeyI=",
-  "MapleMonoNormal-TTF": "sha256-OUuyK1d+L+PQmHeNSxe77ly7c833FTYyULuEe9cbh38=",
-  "MapleMonoNormal-Variable": "sha256-1ud9zOHF1oY2OS/U13pCLnRgLDH0Zd5j1eIiMB/F9jc=",
-  "MapleMonoNormal-Woff2": "sha256-MZcyS34l1rw+d9wNWXjxmm1kmjsvTLgwisPGDLkR5Dw=",
-  "MapleMonoNormalNL-CN-unhinted": "sha256-pUPwGnmNaz8DZ7EiEBuc77FpCgB+mA3ueZXl0I5ynUU=",
-  "MapleMonoNormalNL-CN": "sha256-IOMfTCGI4tqFGQSKkrPMBBPrAuO7lgxflKx8Za0Kni0=",
-  "MapleMonoNormalNL-NF-CN-unhinted": "sha256-G9a0vjBi5u8rSqpE4ETQXvpFAa/TxCNnhCFUvbA2fQs=",
-  "MapleMonoNormalNL-NF-CN": "sha256-r4CCxITLEQPabC76S3b0A/40L5o6yB/2ZbjGxmwviGM=",
-  "MapleMonoNormalNL-NF-unhinted": "sha256-30H37xTIqrjHNhjzyEcffdlO+ysbAolCPVTjJG3QIus=",
-  "MapleMonoNormalNL-NF": "sha256-OmZHjJaa0334tHz2fAZPxNQ6/a03bMcbScCdGMDXGeQ=",
-  "MapleMonoNormalNL-OTF": "sha256-WdtNGfp/kUZIUjsEovVc4TXALObDFibSN/thhDlcLfU=",
-  "MapleMonoNormalNL-TTF-AutoHint": "sha256-mxh+2EXBoaZWKywmSRSiRaMUU53Z67MJwjilZUnJ6As=",
-  "MapleMonoNormalNL-TTF": "sha256-XbJKKE0tBOUnp3WkfUGBaesdEWWBj/VGWVNLwGt9Yec=",
-  "MapleMonoNormalNL-Variable": "sha256-+nQjxTd6WH0gCCCUMa4Wr6pJzufddcpwxsf4YyykhLk=",
-  "MapleMonoNormalNL-Woff2": "sha256-b9bIZoZX1LVfEIoRXln6eggXV/KfWZ6/wwqFWLhXJb8="
+  "MapleMono-NF": "sha256-9/BD/DTMRDSTHVBMrd+efQirbVkxdzT1Ix8iSDz8Y4Q=",
+  "MapleMono-NF-CN": "sha256-NKHNAwSMOm+eOI4O40/btMKftGbTPPmGTpDHF3XuMmU=",
+  "MapleMono-NF-CN-VF": "sha256-QzmEp4fOcxmVTDlaFMidH5aa399548GL6dgKaVpy5wI=",
+  "MapleMono-NF-CN-unhinted": "sha256-SPhMqE6X202pIFuFW21WpkGqGZNwOscbeL48WoMjCMc=",
+  "MapleMono-NF-JP": "sha256-2BFps6BYK8WaYqq5lkauBpRYf5+LplqnCS8DvcvYDj8=",
+  "MapleMono-NF-JP-VF": "sha256-gD9YI5lF4ztFoi8Kf0OKV38SHisVZ2qlHZNe0NpQhkg=",
+  "MapleMono-NF-JP-unhinted": "sha256-XBq/8QkEWhs6SY6Ln3lbIvnh0DWwLog98mqBsTC0Su4=",
+  "MapleMono-NF-KR": "sha256-ShmaCWWxXWDCEXKS/NfV0tVPSbapmYsoQkeaxTxieCI=",
+  "MapleMono-NF-KR-VF": "sha256-dJoP0Dm1W8qUrEuNMdTFY9fKemlmv+RJaPLBGtkmQcc=",
+  "MapleMono-NF-KR-unhinted": "sha256-5utpGIIOw2R62+SyXbU4SQqKBFv5Y5ksrbeg4X0v67s=",
+  "MapleMono-NF-TC": "sha256-qmNMYDEoJcftEaJ0H6OZcVfrr3dzQBDTbGYYXyN+8aw=",
+  "MapleMono-NF-TC-VF": "sha256-VUJVpBbj0ZQhs/WaxVQ9gJSnEGMgcl7RgAgI2iy7zG0=",
+  "MapleMono-NF-TC-unhinted": "sha256-+Rq36YInkrI4PxiRlyEmE0vq0vJyVBJ9X8CUe54GiOI=",
+  "MapleMono-NF-VF": "sha256-HbFKxuGeoFBVhWscE7mJoKQbz7ovb6YKUIaIurPwHII=",
+  "MapleMono-NF-unhinted": "sha256-xtBFE+xwyNpFBF8hCBFHTnGkgc81ajybiTGlfDDRQwI=",
+  "MapleMono-NFMono-unhinted": "sha256-8UkBCvneb0fRyeM4TCzF8RGK/A579125JujfWm7BEpw=",
+  "MapleMono-NFPropo-unhinted": "sha256-7Wyo0vYWf+NeWUqCMU3bEetu648qZRMNm8QS/vWnqaA=",
+  "MapleMono-OTF": "sha256-WuKZac+qULMX39XPUbnAbCnvfo09a3MJ47NnRBdN/I4=",
+  "MapleMono-TTF": "sha256-hRPXkCU1EmMUbHlPeHBMw/HmnqPl6tdy3e7DNEo7cdU=",
+  "MapleMono-TTF-AutoHint": "sha256-xgomcWSYun6kc5r2B8DfAUUsnWgUL050OBT3DePqxhQ=",
+  "MapleMono-VF": "sha256-6cNTNOXmiJTSYzF5TfKcjoDNV7k55Ht6ZQeRYJTrNiQ=",
+  "MapleMono-Woff2": "sha256-EfRv/NDgvTE27bQoWJ5maTSRs/kj9wEiQIWvwZgJ/no=",
+  "MapleMonoNL-NF": "sha256-uSv8p+HsDLQT42ml/8WUPU4XAAdjxKtTcR1IgOvKyi8=",
+  "MapleMonoNL-NF-CN": "sha256-+dz02ooelwZfIzj/WWz6oJV1vX3Kp0UPBHINffVYs14=",
+  "MapleMonoNL-NF-CN-VF": "sha256-4ct4IB7MrIQu47fJc6HR4mdua4VQPlt/MoY6zdvMKt4=",
+  "MapleMonoNL-NF-CN-unhinted": "sha256-UnIHJO3Qob3pAs4bxn8mklUq+32e8+Rn2xU+1BE+Qzw=",
+  "MapleMonoNL-NF-JP": "sha256-HzA+tGYlbl+FGmrFxQSahKEdLtTdLv+hlq8n6no32+U=",
+  "MapleMonoNL-NF-JP-VF": "sha256-T9+QU1bmC+sbLaGE0p5B7Iv4oF18GULs+Pc5dheb4a0=",
+  "MapleMonoNL-NF-JP-unhinted": "sha256-h2sFing9FogC1K2lMZcNhZA/6u0N1ehqixLn046FolM=",
+  "MapleMonoNL-NF-KR": "sha256-gY/NakfXuqUmDHvbF81QRhzufHkiJV7nFpYhuaZk7yo=",
+  "MapleMonoNL-NF-KR-VF": "sha256-SdRVNS0BkP0zdGFQJji1vnaIFxqF+YMz8tte768wxro=",
+  "MapleMonoNL-NF-KR-unhinted": "sha256-f7Qw4nw4D5uuLKHVdC5tDyL3b8FU2nJFQ6A9SJQIkN0=",
+  "MapleMonoNL-NF-TC": "sha256-/uKdHV4esmX6L4FFA/JcekR08sMn7r6XAsfiuwDlDl0=",
+  "MapleMonoNL-NF-TC-VF": "sha256-NnUgIbFJ8pJg2h9s5MuPanLFrgEKZVIBXYaMZICtZBY=",
+  "MapleMonoNL-NF-TC-unhinted": "sha256-5j5T8CmM/KqGJntaBUBkEkfGcDTzHV0JKrjuy0NuxlY=",
+  "MapleMonoNL-NF-VF": "sha256-7/fZ7tz27eKyuZqopJKOV8+O/qAndshI6A9EiGbS0AY=",
+  "MapleMonoNL-NF-unhinted": "sha256-mk2YZAxtk2DpUmdjS72XAKv6KL23Hg0CcSr0R+1BFp4=",
+  "MapleMonoNL-NFMono-unhinted": "sha256-IoF2+wATkYvMsWuXeoKrW0792a2M1+48v3BbLUX6rto=",
+  "MapleMonoNL-NFPropo-unhinted": "sha256-y2FMezVtIQ8oqIlsweCi2MYHWp2IXunGzoYpVUMla5g=",
+  "MapleMonoNL-OTF": "sha256-Vz69aQiODk7KZrzGb5huI4Nd5fejTEhD7eQkpTIzodM=",
+  "MapleMonoNL-TTF": "sha256-IV4gvuncaOSM2YaUaxjCfPhcMXc4MbARq6qz8Luiswg=",
+  "MapleMonoNL-TTF-AutoHint": "sha256-rjSSOC0wzplG3HZ1eWlq557nmMAnJuNIfsdT2n00APQ=",
+  "MapleMonoNL-VF": "sha256-RQbqU8Vf+w//crHp4YzJPHTcCXH4u9vDAUxw2LstzhQ=",
+  "MapleMonoNL-Woff2": "sha256-pTSHcDAF3bihn+uZ2VDlBhu4su6Qg4N/Pp4JgkdZg4k=",
+  "MapleMonoNLNR-NF": "sha256-mfOT6ai5SCBCFAf0J3cqtlOXLwxjgoOPthEE24eHm8E=",
+  "MapleMonoNLNR-NF-CN-unhinted": "sha256-fCUnIZfbCxskoQzBL1JhkM2hD69J6JxZstuPa2pSOMY=",
+  "MapleMonoNLNR-NF-JP-unhinted": "sha256-ySN7uDg0EyjnMaPDDj0VDDNi08LS9YvRlfmopykeMyc=",
+  "MapleMonoNLNR-NF-KR-unhinted": "sha256-i17yXwaaRGEptNylFvFyhddZ/GqDlbV2dMI9E5S2A5Q=",
+  "MapleMonoNLNR-NF-TC-unhinted": "sha256-XkdAuGWc9Z0XUe+eZMkfe17P8wKDMwfj2LECxf1NnCk=",
+  "MapleMonoNLNR-NF-unhinted": "sha256-Lyb/NHRbECLUOGvcxGUu0mQGJc+QYN8GuV7hcwoZFkQ=",
+  "MapleMonoNLNR-OTF": "sha256-BngVU4XGZr8d0LppIVANm7lCKr6ilzupZA/1cOSV2tE=",
+  "MapleMonoNLNR-TTF": "sha256-/wQcPjZ6Txem+WMtJhd9YW7bRZX4/ygLgGjHpIt7Pvo=",
+  "MapleMonoNLNR-TTF-AutoHint": "sha256-9vnMQ2RRQmuG110TqJY69UelZPslqImQqE4mRW1iWgU=",
+  "MapleMonoNLNR-VF": "sha256-c2qeaNaw/OVCBL+wtyeYHM9xXrCnVZQfT7KxXfd+/6I=",
+  "MapleMonoNLNR-Woff2": "sha256-Ty6C8cnpgEx1D5jOUSjZxSlXQDFxUEqfBSLOcj16G5o=",
+  "MapleMonoNLSL-NF": "sha256-y1lPvJaUlfcdYO/cOuXE+zRYjfs8WiEGaaL85q5WnvU=",
+  "MapleMonoNLSL-NF-CN-unhinted": "sha256-lY+dtkAOPAe2kGgCFc1nFAN7fO6KFaOxu3tK+HzzIBg=",
+  "MapleMonoNLSL-NF-JP-unhinted": "sha256-jRuFl9bL6Z8wa2k1Jh264vvuflQmRxwfsqtqTUGNZ8o=",
+  "MapleMonoNLSL-NF-KR-unhinted": "sha256-KhpHNfka/UpQEJRkYmJd9MR4dkDPqmSP1R4BEoAKorY=",
+  "MapleMonoNLSL-NF-TC-unhinted": "sha256-uVk7//d2cpkF4p3Iey+6G4eBEytoQXq3UdiAVIprO3g=",
+  "MapleMonoNLSL-NF-unhinted": "sha256-dsSss5+FwxSK2Kx+d7ztk5DHhIxT/hWIA/sDlnY744A=",
+  "MapleMonoNLSL-OTF": "sha256-H5KOiAnGbt4qJVlBe0s/bwBruczVYS420JLJZVk3r2c=",
+  "MapleMonoNLSL-TTF": "sha256-GJI1X2bJw2CzfPimQ0aVgo2MWkCMX+rrAE9pSQQdjyc=",
+  "MapleMonoNLSL-TTF-AutoHint": "sha256-BRcBKybj49OpgZ7aVa0p38TVywhdwvvUTR3QD6o3HN0=",
+  "MapleMonoNLSL-VF": "sha256-Fo9L85lNIqxIQdQLWoLwnJuj2VviUGrDB3oF4+fGWT8=",
+  "MapleMonoNLSL-Woff2": "sha256-SL90Z4ff31o/mfbpNjMLq9s7DIGCCKGGi3vp2MZAAbs=",
+  "MapleMonoNR-NF": "sha256-rWX4tJP+QcyZU0nZwGHo1A8lAECvRulw2GfLq1egsBY=",
+  "MapleMonoNR-NF-CN-unhinted": "sha256-McvaL8IiF7xpHiR9JZNRn8HRt8gMp8feelRnEFV2Xf0=",
+  "MapleMonoNR-NF-JP-unhinted": "sha256-ysrbbYJig7SnB403w7ahBEtjDdDRb1hlLAf9HkGwJBU=",
+  "MapleMonoNR-NF-KR-unhinted": "sha256-QZs1JMAfpMgyaHwIsXf0AMjRyG1s/R/Sw7HhoP7wW7E=",
+  "MapleMonoNR-NF-TC-unhinted": "sha256-YBUv20pC9PnJBl5GooPqCkg8mgoDaCs6ukbz6vjTJy8=",
+  "MapleMonoNR-NF-unhinted": "sha256-b9W/nAfwwcgi4GEg8vvfyRUVvFwtLxtyAPejNxG161U=",
+  "MapleMonoNR-OTF": "sha256-L1LsHo6NGRczwYU6hY9hTBw+4KYr+GDyNqlhxcwxhT8=",
+  "MapleMonoNR-TTF": "sha256-M6U9H0qe8SYNvspt/Vfeh+Qm251maqBj8e83DJMMGAE=",
+  "MapleMonoNR-TTF-AutoHint": "sha256-X1VycERmSMM+ZK4qUOa/2//+mKpvaQkxhPmN/CiJQ8U=",
+  "MapleMonoNR-VF": "sha256-+XvUONO+HgKLTVo834/lqwPcrwrFY6ltqbPWmzuAR98=",
+  "MapleMonoNR-Woff2": "sha256-KxE2mSaDv91zb05w43zGmICTTeZ12E6CJXFLj07bQto=",
+  "MapleMonoNormal-NF": "sha256-edFY/0ISQLqRG9ekAQoh5TDawYvCcBTQ7iSo0PKqbz4=",
+  "MapleMonoNormal-NF-CN": "sha256-EsetoejKVtXVZu+8TFLoAT342sMQLLTvNNmKyAhVhEY=",
+  "MapleMonoNormal-NF-CN-VF": "sha256-uAwFru679pRLujKabhwNsax/aQQAAl9OHT+167n1s2o=",
+  "MapleMonoNormal-NF-CN-unhinted": "sha256-LyXL+Ghlqj22b3w9CMWkRVjdFQHm+TayE0uwtLMcHPo=",
+  "MapleMonoNormal-NF-JP": "sha256-Hs94HT9/Y+ThYkSVKYYc2+4VJhsoXKCMz7iJAnLmbwE=",
+  "MapleMonoNormal-NF-JP-VF": "sha256-QVx5o6WbJlZarAf/BwYnNMy0ksYy4ufOpJhNJgsreTM=",
+  "MapleMonoNormal-NF-JP-unhinted": "sha256-Ej+ETeXDBDe06ISJeLLfvoy/b1vUVkAQWADkvdIuD4g=",
+  "MapleMonoNormal-NF-KR": "sha256-nildLucgB2qbyI0DI1WQgfkXSDCz/PZNsKsCsUJrLfI=",
+  "MapleMonoNormal-NF-KR-VF": "sha256-iVRZ6Xhu2g0GTXuLN9tvv4MEAOBntVDyVF0DGMBhzk0=",
+  "MapleMonoNormal-NF-KR-unhinted": "sha256-n65mu7WPjVwsNJOyMDUdD0fXQmF5dVfKIYCt9nHbr/4=",
+  "MapleMonoNormal-NF-TC": "sha256-wmr/88XXCoxCPXDFAXEsboA8DHaBPP3ffpqqSKPpGD4=",
+  "MapleMonoNormal-NF-TC-VF": "sha256-aS6zCTVHyAiXsj4Kc3clX6FASGTQQYegwMJAZ4yxOrA=",
+  "MapleMonoNormal-NF-TC-unhinted": "sha256-7DZ1DQzURJAT/Z5VBM4xSG2RZfFFdcZOqwG8ztgekMA=",
+  "MapleMonoNormal-NF-VF": "sha256-HiAfGG2vtm35zPQf1v0a7G+nn2yhv/w09HzGQ+67sEE=",
+  "MapleMonoNormal-NF-unhinted": "sha256-JgK9/7bcu7/LehtT9TzIxWPVDl2HjpDstduy+IEPYXk=",
+  "MapleMonoNormal-NFMono-unhinted": "sha256-JHDa2resoRL6N4rdmsuEOjJawqWW9LR/GMdrUqsQwYw=",
+  "MapleMonoNormal-NFPropo-unhinted": "sha256-XTOS/nbzxEqGizb0OE/5k4MvhHXY9MblEj2NU29JFh0=",
+  "MapleMonoNormal-OTF": "sha256-VvkyYEZTrvnbyOoH86B7MIAwzcO14qQZ657m5b/EQEo=",
+  "MapleMonoNormal-TTF": "sha256-JsOV3+/Fs/Kacpl+hjHipyc3u8V52sHgwjPxQIQED0w=",
+  "MapleMonoNormal-TTF-AutoHint": "sha256-EQJ+8SElKa0eMHw5MPbHLyFTWe60q1FtZZdb7+wCD6o=",
+  "MapleMonoNormal-VF": "sha256-JKhZoEbTFc81BTvNAERTVnX03SMm0/+OKCGDYsFTWqc=",
+  "MapleMonoNormal-Woff2": "sha256-qcrCAMhrgTrZqgplRCPqbfw4isGFAD88B+2XLj99O4U=",
+  "MapleMonoNormalNL-NF": "sha256-JoyfjHmUcIlT0vqQMIzqJS8Nt2WhRDdfmCDpyvg4xDw=",
+  "MapleMonoNormalNL-NF-CN": "sha256-yCxa4MVMo0Y7xDaprTV7xu6kdgg2xUI7j6QfXZ//IyE=",
+  "MapleMonoNormalNL-NF-CN-VF": "sha256-tDLMe7AIBCHAF6ZFSQd2Vrm3iN4uZffK3lxDO/4Il1Y=",
+  "MapleMonoNormalNL-NF-CN-unhinted": "sha256-n2Jj9Hodvh+DLAHwRNQ84fc7IZUAFAPl47Zjs2ayJ0g=",
+  "MapleMonoNormalNL-NF-JP": "sha256-0ekaA6jVVvsP6MdqX9n9eO0fNeiD1VelGfY/Q1cBxXU=",
+  "MapleMonoNormalNL-NF-JP-VF": "sha256-5HrU9VP1vcy3qtWovxRjbO22mj+6QMISnK2XrKjl3k8=",
+  "MapleMonoNormalNL-NF-JP-unhinted": "sha256-O0rjGJ5fIGaa8blcWRVlyn6Wmyfq6FiJzuK3HnVxsoI=",
+  "MapleMonoNormalNL-NF-KR": "sha256-sPcrbkc4JODmjy6WW5ke47KKEBXqp+ngHrowaavUKWM=",
+  "MapleMonoNormalNL-NF-KR-VF": "sha256-zUJCqb4JaGooYeU3feUd237LSVNAuIlhxHZN87+E8kc=",
+  "MapleMonoNormalNL-NF-KR-unhinted": "sha256-gm08wwJnmwyPGWyIancttPaSRIL3nVyOa8bvIUzmB2M=",
+  "MapleMonoNormalNL-NF-TC": "sha256-P/S6XoHXCkSiagnnf9+EzBxIoLUO8/TdrYY9d3SYIm4=",
+  "MapleMonoNormalNL-NF-TC-VF": "sha256-oZDUby9eOGD6vrzQsscJdakrRK64SikDUjer2qux0/g=",
+  "MapleMonoNormalNL-NF-TC-unhinted": "sha256-JALV5fIA6hl8xUs0Ljqld3r84BkTNhlSCEzS/r/QROg=",
+  "MapleMonoNormalNL-NF-VF": "sha256-vdjAlEJk3g2rj/xZ31mfVR6w3r0B8h/WwQ6rsETxlxg=",
+  "MapleMonoNormalNL-NF-unhinted": "sha256-qO/ur1e/GqtlzXCMR3c+IDPuWT4EC0W6jeNj6bZbPu8=",
+  "MapleMonoNormalNL-NFMono-unhinted": "sha256-QeWudBg3sPNIjfMe6oi7Valnch76JEQLuqEhGadniYE=",
+  "MapleMonoNormalNL-NFPropo-unhinted": "sha256-q0gcxLqO64Dk5pEtl50SL8UXWOS7xhJnOjnzbf0niAM=",
+  "MapleMonoNormalNL-OTF": "sha256-tXMXhnLpqyt/MuAsgKx9L5Ouko5ZL/3ELyV6J4pVGPc=",
+  "MapleMonoNormalNL-TTF": "sha256-c+v5Vau/zXA8qTrwG5MVYOOVNdzmxuN1j4IbJEcUumQ=",
+  "MapleMonoNormalNL-TTF-AutoHint": "sha256-JJImQRt3r7bqEg5FGARDDTL74cR6oa0hPatOmUTWRAM=",
+  "MapleMonoNormalNL-VF": "sha256-4T3/5Oe4U958FX1KkSpJoontqoOjtUkdRI/RBgEtaW8=",
+  "MapleMonoNormalNL-Woff2": "sha256-Q1rMT4B+CKXzZlIJnkDj2Lcfy980YGHM4pQ/G+AF4is=",
+  "MapleMonoNormalNLNR-NF": "sha256-0mgjgGsSGWCP3uadMRcabBqlsLhPzH2pYJ4o0kYPX3Y=",
+  "MapleMonoNormalNLNR-NF-CN-unhinted": "sha256-r13wAyBpyQjalM35R/qBRjYK7Ip+U+PUPxoAv4KCQS4=",
+  "MapleMonoNormalNLNR-NF-JP-unhinted": "sha256-jCjdY/IB8cSY4GgLK+BY/G7UTeuoQMJOIh4qsoQEt3s=",
+  "MapleMonoNormalNLNR-NF-KR-unhinted": "sha256-H+EpE0qR+Kgnnx8Ch+lI8bYipAaslu1528c5E74wZvQ=",
+  "MapleMonoNormalNLNR-NF-TC-unhinted": "sha256-q5hZnAt1B+bKAS6vAjR0ZHJPBeetca5UsLcAIYrzblw=",
+  "MapleMonoNormalNLNR-NF-unhinted": "sha256-votZLHr0aRXOkCEHwW0kLnz9f1aPfMD7uLHDZhnfPhk=",
+  "MapleMonoNormalNLNR-OTF": "sha256-f+PcIAnpyQ6s7jeKXVDVUJfzxzGTmsX2FitJXgjHt+o=",
+  "MapleMonoNormalNLNR-TTF": "sha256-HHi3Kv3wC6uUfVJg4SX2uJ8v1Ybs63K8zRTqhRGT6Gg=",
+  "MapleMonoNormalNLNR-TTF-AutoHint": "sha256-war4rG6KCuydnaDVLeh9EFGDuvPnVoliP9S+Cu+fm9o=",
+  "MapleMonoNormalNLNR-VF": "sha256-jYdfXhxRlrDyhZ5zAz1aY8JG/QwDa8OJL6MoMn4fGrY=",
+  "MapleMonoNormalNLNR-Woff2": "sha256-F7gzbqELK37W1D4J5dUFXjY5xoKO4MfCK3eKU99qJbI=",
+  "MapleMonoNormalNLSL-NF": "sha256-SRkDG9ok2T3WdVls1gcvl1/T9CZbJqZQnlv0LNWFM4w=",
+  "MapleMonoNormalNLSL-NF-CN-unhinted": "sha256-TuazxaQGtR5IGqNMyiU6lwhAiH7ig4zEqnFbWs2+N10=",
+  "MapleMonoNormalNLSL-NF-JP-unhinted": "sha256-NHgv/NrRvpDAHmIFfv7VMVSGIkTcXARt5aKYciinoV8=",
+  "MapleMonoNormalNLSL-NF-KR-unhinted": "sha256-9O3lwgOqOS3NlmzujMB1GvZEZTKLawDNws03xPB+I6s=",
+  "MapleMonoNormalNLSL-NF-TC-unhinted": "sha256-alUWSXkK4Qd0drN9jda5nPPe2RJaSQQMLQpCqbLfbWg=",
+  "MapleMonoNormalNLSL-NF-unhinted": "sha256-4QrFM7+KsOQp5HO/uMQ3ZIU7ci4dkSTxbg8dWPQHG4I=",
+  "MapleMonoNormalNLSL-OTF": "sha256-MfxxSNyPl0BP5aj+S3DBH1vSZrOqKqxr+k6Rf1oHWX8=",
+  "MapleMonoNormalNLSL-TTF": "sha256-1hTlOAY6tZnN9rjnX074efFX5vmQkhrePlUj2fHIsIA=",
+  "MapleMonoNormalNLSL-TTF-AutoHint": "sha256-33Be4NjpTJEwB9FU+dOW2ShY+TcX+OJXdpbCngi0zVA=",
+  "MapleMonoNormalNLSL-VF": "sha256-B270R2wpzZQ+X2AddbVt4J8wPzln6vxd81H/rl/6sCM=",
+  "MapleMonoNormalNLSL-Woff2": "sha256-+E4+SiDoIouvk8nm2szmUZn0Xs07dQhFMhxxZvwe4s0=",
+  "MapleMonoNormalNR-NF": "sha256-/Fj8b2AqEF/oJS8gS9MPk/aUr1N9i4x+1LUk26VCIqA=",
+  "MapleMonoNormalNR-NF-CN-unhinted": "sha256-xGTabMX8pRpX/IptpK6KQGu92s4b6sa4VSigZ/OEeho=",
+  "MapleMonoNormalNR-NF-JP-unhinted": "sha256-MLsYQZBiIOny2IXKl9qtxQAShRTVMj3D4CSGyJP2XLg=",
+  "MapleMonoNormalNR-NF-KR-unhinted": "sha256-P9utGSBKimxobsRSLK8unutoXK7HX7om/A4StEXRBJY=",
+  "MapleMonoNormalNR-NF-TC-unhinted": "sha256-Ej+evFIU5LLR1IN5ZI3vCDkPOAvb5J8CJ4CDIbwYwB4=",
+  "MapleMonoNormalNR-NF-unhinted": "sha256-PxhsyevnCe/ugzcQEAsYFFtrXq6Evzv/eVNM+v9x7VA=",
+  "MapleMonoNormalNR-OTF": "sha256-RmdJSu2n+02xuZHv8MI9hgnJrXadsoi0uIvPrvHrDnc=",
+  "MapleMonoNormalNR-TTF": "sha256-tiog+HNp/V2gchwBad/E1jhjT6ZakDl5FU9dW9QkbCA=",
+  "MapleMonoNormalNR-TTF-AutoHint": "sha256-QR6I5WdSyK5vo2asnrhaLB2D5Mpq8wYXQgZLXeChbP8=",
+  "MapleMonoNormalNR-VF": "sha256-XNPRy7ZBGiHThU6/dReSowwPPPzZuIQRtOElggpuUG0=",
+  "MapleMonoNormalNR-Woff2": "sha256-WP7er6dLoqYGbR+2g3DOUG3MtISFAXq8k6Zj654ae5A=",
+  "MapleMonoNormalSL-NF": "sha256-D/zzuF4pB50agQjzXp6yj+MLcwUvuyvGjc3ICKC6gUI=",
+  "MapleMonoNormalSL-NF-CN-unhinted": "sha256-4eGqNOhIpAfrLG0+bHKe6MVq+WD9O+wxiZlBR3nPW8o=",
+  "MapleMonoNormalSL-NF-JP-unhinted": "sha256-BsuVhDBA7VJeFTRYRKkPTEPCyKXU7BF12TIvdt9AJzk=",
+  "MapleMonoNormalSL-NF-KR-unhinted": "sha256-Bf+hHKsR8D5fqBhC7RONDGJMbWruVhLvNM6KSXRKLZI=",
+  "MapleMonoNormalSL-NF-TC-unhinted": "sha256-l3s09SSRYPdZx70bRhJdHxu++XG//itlsJcr6/iTbD8=",
+  "MapleMonoNormalSL-NF-unhinted": "sha256-q8PzX0kgEKynLqoEYBYi/p5s6StOGe3EZl7EvJtda2I=",
+  "MapleMonoNormalSL-OTF": "sha256-hGd6DF3s5wvOrIfEf9AcAp5rRbeW47p6jF+E1CI8SiQ=",
+  "MapleMonoNormalSL-TTF": "sha256-4PUXpx0NrEHHFUiVnD5SCHYUVtUce+zrKt6IGCgMALU=",
+  "MapleMonoNormalSL-TTF-AutoHint": "sha256-4nAipWPN/dEvNJhUKrfMA9oiK6mm8pVY2RtO4bd50z8=",
+  "MapleMonoNormalSL-VF": "sha256-Vg07g5gWN7Bph3ir7c2rv70RNq/2F+CP4ksquwjQAB8=",
+  "MapleMonoNormalSL-Woff2": "sha256-AUliTYo99qJj8zy6PQXo9+W0bQgnV6hXfVyzSCjY3gI=",
+  "MapleMonoSL-NF": "sha256-lfdb+s2AlLojgDeddky7maEeopwZILqCDW8bPfk1jJg=",
+  "MapleMonoSL-NF-CN-unhinted": "sha256-klFfzEzCvGaicpjgoyvp4fcl8sdlDXywyRbtsjh2DbM=",
+  "MapleMonoSL-NF-JP-unhinted": "sha256-36itc6CEZyS2cLy3sXHze7pIZ15i67GxH6v5z32U9Ds=",
+  "MapleMonoSL-NF-KR-unhinted": "sha256-7Tz/qEX51XG4yPYc/XDvWpBIv03mSN6sw8VlH9PNZKc=",
+  "MapleMonoSL-NF-TC-unhinted": "sha256-NR+XcVUsuYMbQLCZPzQaLduFTwhfuMAjKGpLIKN1im8=",
+  "MapleMonoSL-NF-unhinted": "sha256-QyRBNXv15g+YHW7qA5vQQvIz/rFxJliFgl3X6AUsJSw=",
+  "MapleMonoSL-OTF": "sha256-vnbvV3rpWVtu7VFdXKCxPS4hHn4798MZDXiWhU3JwD8=",
+  "MapleMonoSL-TTF": "sha256-W3c+DH4Q9yiZ/tUcC+LeYaHBhhYH5qi7qdWUKoCPCk4=",
+  "MapleMonoSL-TTF-AutoHint": "sha256-ttOxZGtVyocAuye//RIhUHxaryJHwXNkiN1kZIRur/M=",
+  "MapleMonoSL-VF": "sha256-x+O4Y27M4H6tg6piL60xH/vi6rhdtl7HcQS62P/iMAg=",
+  "MapleMonoSL-Woff2": "sha256-p5rYCZz1MeWcSlo8YFkzXMbNCwaTMlQEST/8ygrCiug="
 }
diff --git a/pkgs/data/fonts/maple-font/update.py b/pkgs/data/fonts/maple-font/update.py
index 1d3b2f87b4cd..6ef72d5e5137 100644
--- a/pkgs/data/fonts/maple-font/update.py
+++ b/pkgs/data/fonts/maple-font/update.py
@@ -24,31 +24,28 @@ def process_github_release(url, token=None):
     release_data = response.json()
     assets = release_data.get('assets', [])
     result = {}
-    sha256_pattern = re.compile(r"^[a-fA-F0-9]{64}$")
+    sha256_pattern = re.compile(r"^sha256:([a-fA-F0-9]{64})$")
     for asset in assets:
-        if not asset['name'].endswith('.sha256'):
+        name = asset['name']
+        if not name.endswith('.zip'):
             continue
-        download_url = asset['browser_download_url']
-        content_response = requests.get(download_url, headers=headers)
-        if content_response.status_code != 200:
-            raise RuntimeError(
-                f"Failed to download {asset['name']}: "
-                f"{content_response.status_code} {content_response.text}"
-            )
-        hex_hash = content_response.text.strip()
-        if not sha256_pattern.match(hex_hash):
-            raise ValueError(f"Invalid SHA256 format in {asset['name']}")
+        digest = asset.get('digest') or ''
+        match = sha256_pattern.match(digest)
+        if not match:
+            raise ValueError(f"Missing or invalid SHA256 digest for {name}: {digest!r}")
+        hex_hash = match.group(1)
         try:
             byte_data = bytes.fromhex(hex_hash)
             base64_hash = base64.b64encode(byte_data).decode('utf-8')
         except Exception as e:
-            raise RuntimeError(f"Error processing {asset['name']}: {str(e)}")
-        filename = asset['name'][:-7]
+            raise RuntimeError(f"Error processing {name}: {str(e)}")
+        filename = name[:-4]
         result[filename] = f"sha256-{base64_hash}"
     output_file = f"{repo}_{tag}_hashes.json"
     with open(output_file, 'w', encoding='utf-8') as f:
-        json.dump(result, f, indent=2, ensure_ascii=False)
-    print(f"Successfully generated {output_file}")
+        json.dump(result, f, indent=2, sort_keys=True, ensure_ascii=False)
+        f.write('\n')
+    print(f"Successfully generated {output_file} ({len(result)} entries)")
 if __name__ == "__main__":
     parser = argparse.ArgumentParser(description='Process GitHub release hashes')
     parser.add_argument('url', help='GitHub release URL')
