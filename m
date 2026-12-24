From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdownlint-cli2: 0.24.2 -> 0.25.0
Date: Thu, 24 Dec 2026 16:13:50 +0000
Message-ID: <606967.patch.8110b5940cf6@nixpkgs.nixlore.dev>
In-Reply-To: <606967@nixpkgs.nixlore.dev>
References: <606967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606967/commits/8110b5940cf6ec338ba3d2e60445936dd9f3bebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/markdownlint-cli2/package-lock.json    | 770 ++++++++----------
 pkgs/by-name/ma/markdownlint-cli2/package.nix |   6 +-
 2 files changed, 347 insertions(+), 429 deletions(-)

diff --git a/pkgs/by-name/ma/markdownlint-cli2/package-lock.json b/pkgs/by-name/ma/markdownlint-cli2/package-lock.json
index 0d5b8e24daea..638561b38b4c 100644
--- a/pkgs/by-name/ma/markdownlint-cli2/package-lock.json
+++ b/pkgs/by-name/ma/markdownlint-cli2/package-lock.json
@@ -1,16 +1,16 @@
 {
   "name": "markdownlint-cli2",
-  "version": "0.24.2",
+  "version": "0.25.0",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "markdownlint-cli2",
-      "version": "0.24.2",
+      "version": "0.25.0",
       "license": "MIT",
       "dependencies": {
         "globby": "16.2.4",
-        "js-yaml": "5.5.0",
+        "js-yaml": "5.5.1",
         "jsonc-parser": "3.3.1",
         "jsonpointer": "5.0.1",
         "markdown-it": "15.0.3",
@@ -24,18 +24,18 @@
       },
       "devDependencies": {
         "@eslint/js": "10.0.1",
-        "@playwright/test": "1.65.0",
-        "@stylistic/eslint-plugin": "5.10.0",
+        "@playwright/test": "1.65.2",
+        "@stylistic/eslint-plugin": "6.1.0",
         "ajv": "8.20.0",
-        "concurrently": "10.0.7",
+        "concurrently": "10.1.0",
         "cpy": "13.2.3",
         "cpy-cli": "7.0.0",
-        "eslint": "10.14.0",
+        "eslint": "10.16.0",
         "eslint-node-test": "1.0.1",
         "eslint-package-json": "3.0.0",
-        "eslint-plugin-jsdoc": "65.4.5",
-        "eslint-plugin-n": "18.5.0",
-        "eslint-plugin-unicorn": "79.0.0",
+        "eslint-plugin-jsdoc": "65.7.4",
+        "eslint-plugin-n": "18.6.0",
+        "eslint-plugin-unicorn": "80.0.0",
         "execa": "10.2.1",
         "junit-report-builder": "5.1.2",
         "markdown-it-emoji": "3.1.0",
@@ -58,26 +58,26 @@
       }
     },
     "node_modules/@cacheable/memory": {
-      "version": "2.2.0",
-      "resolved": "https://registry.npmjs.org/@cacheable/memory/-/memory-2.2.0.tgz",
-      "integrity": "sha512-CTLKqLItRCEixEAewD3/j9DB3/o96gpTPD4eJ1v+DGOlxZRZncRQkGYqqnAGCscYd6RNeXfGeiuCphsPtqyIfQ==",
+      "version": "2.2.2",
+      "resolved": "https://registry.npmjs.org/@cacheable/memory/-/memory-2.2.2.tgz",
+      "integrity": "sha512-3hVfIqv0zB6W6TmFQS/O5qJY5G/PHpIFWn97VJso4m/GhjQra3X5Pwr7ST1e2QH5I0XBVCY55IK4ZvaP/HO1qw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@cacheable/utils": "^2.5.0",
+        "@cacheable/utils": "^2.5.2",
         "@keyv/bigmap": "^1.3.1",
-        "hookified": "^1.15.1",
+        "hookified": "^3.0.4",
         "keyv": "^5.6.0"
       }
     },
     "node_modules/@cacheable/utils": {
-      "version": "2.5.0",
-      "resolved": "https://registry.npmjs.org/@cacheable/utils/-/utils-2.5.0.tgz",
-      "integrity": "sha512-buipgOVDkkPXNR5+xBpDw7Zk2n1EvU7qBJCNUcL7rhQ//kfpOXPAvQ511Os0vpLYJ1pZnvudNytkQt2hst3wqA==",
+      "version": "2.5.2",
+      "resolved": "https://registry.npmjs.org/@cacheable/utils/-/utils-2.5.2.tgz",
+      "integrity": "sha512-tg+/fHidqcD3cDa1n3CzrGjCVL9UzxP4UORvMgNtR1qSa3k95v8qkD3JfigHJwkoyec3ewI4pDlSIvWbs709pQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "hashery": "^1.5.1",
+        "hashery": "^3.0.2",
         "keyv": "^5.6.0"
       }
     },
@@ -130,17 +130,17 @@
       }
     },
     "node_modules/@es-joy/jsdoccomment": {
-      "version": "1.1.0",
-      "resolved": "https://registry.npmjs.org/@es-joy/jsdoccomment/-/jsdoccomment-1.1.0.tgz",
-      "integrity": "sha512-DpIIjjhvlQqpQrsDC8x911I/8mx6athyl/Tk9+lIq5UtQrNmh3EtLaDYKeeu58wh5HIzUfRhjy84S4szWZ9q+A==",
+      "version": "1.2.14",
+      "resolved": "https://registry.npmjs.org/@es-joy/jsdoccomment/-/jsdoccomment-1.2.14.tgz",
+      "integrity": "sha512-xgrHwTWw44XS2vGr8ED2JIebSm+F7L8xeWwN4q1x4OgA5yJSoIkzyg/fg1dJfYEn3cnDtBUgd0sS8YITegsBFA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@types/estree": "^1.0.10",
-        "@typescript-eslint/types": "^8.72.1",
-        "comment-parser": "1.4.9",
+        "@types/estree": "^1.0.11",
+        "@typescript-eslint/types": "^8.74.0",
+        "comment-parser": "1.4.11",
         "esquery": "^1.7.0",
-        "jsdoc-type-pratt-parser": "~9.5.0"
+        "jsdoc-type-pratt-parser": "~9.5.1"
       },
       "engines": {
         "node": "^22.22.2 || >=24.15.0"
@@ -175,23 +175,10 @@
         "eslint": "^6.0.0 || ^7.0.0 || >=8.0.0"
       }
     },
-    "node_modules/@eslint-community/eslint-utils/node_modules/eslint-visitor-keys": {
-      "version": "3.4.3",
-      "resolved": "https://registry.npmjs.org/eslint-visitor-keys/-/eslint-visitor-keys-3.4.3.tgz",
-      "integrity": "sha512-wpc+LXeiyiisxPlEkUzU6svyS1frIO3Mgxj1fdy7Pm8Ygzguax2N3Fa/D/ag1WqbOprdI+uY6wMUl8/a2G+iag==",
-      "dev": true,
-      "license": "Apache-2.0",
-      "engines": {
-        "node": "^12.22.0 || ^14.17.0 || >=16.0.0"
-      },
-      "funding": {
-        "url": "https://opencollective.com/eslint"
-      }
-    },
     "node_modules/@eslint-community/regexpp": {
-      "version": "4.12.3",
-      "resolved": "https://registry.npmjs.org/@eslint-community/regexpp/-/regexpp-4.12.3.tgz",
-      "integrity": "sha512-R76UKbvsqI68DJJVTVyqFKqU98CN4+B+acxNfEA2IFarSzP0SjtKf/3+fFiXzTyv5Fj3PxLkGHe2wnVWWMxobQ==",
+      "version": "4.12.4",
+      "resolved": "https://registry.npmjs.org/@eslint-community/regexpp/-/regexpp-4.12.4.tgz",
+      "integrity": "sha512-1qH3WeISXHFS8P3QI0lntHlMrlfTh1OarxlRbPNDEkSCqoyXC3apBE7MDyRKOL8HpuW48aQtff30wvEFww/4ww==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -199,9 +186,9 @@
       }
     },
     "node_modules/@eslint/config-array": {
-      "version": "0.23.6",
-      "resolved": "https://registry.npmjs.org/@eslint/config-array/-/config-array-0.23.6.tgz",
-      "integrity": "sha512-WrTH7nioI9QPY4NZGnsywmecswJdgeq4BCM76qok9VgjTO29ZgUzUvcuJLVPYVQM4uDbaPBU0M33R9DIxI8X3w==",
+      "version": "0.23.7",
+      "resolved": "https://registry.npmjs.org/@eslint/config-array/-/config-array-0.23.7.tgz",
+      "integrity": "sha512-Ix1tmZjA7/OmE7ROAfORe83hVnqlDzLpZVHFjHQt5mvLm1U03qMexpaxKqFIL362QV32SoPaZqmKQr3tdqFY2w==",
       "dev": true,
       "license": "Apache-2.0",
       "dependencies": {
@@ -213,23 +200,6 @@
         "node": "^20.19.0 || ^22.13.0 || >=24"
       }
     },
-    "node_modules/@eslint/config-array/node_modules/minimatch": {
-      "version": "11.0.9",
-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
-      "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
-      "dev": true,
-      "license": "BlueOak-1.0.0",
-      "dependencies": {
-        "@isaacs/nonrecursive-glob-match": "^1.1.0",
-        "brace-expansion": "^5.0.12"
-      },
-      "engines": {
-        "node": "20 || >=22"
-      },
-      "funding": {
-        "url": "https://github.com/sponsors/isaacs"
-      }
-    },
     "node_modules/@eslint/config-helpers": {
       "version": "0.7.0",
       "resolved": "https://registry.npmjs.org/@eslint/config-helpers/-/config-helpers-0.7.0.tgz",
@@ -257,13 +227,13 @@
       }
     },
     "node_modules/@eslint/css-tree": {
-      "version": "4.1.3",
-      "resolved": "https://registry.npmjs.org/@eslint/css-tree/-/css-tree-4.1.3.tgz",
-      "integrity": "sha512-3WQJPt+KXGZ6H6ielW9EnKSJyIL0s2H2a6ILgdtj7w1vj0HOy7quWJ2ZAscVIVNT/Z49PqvqQ7qrWiDBpRUBeQ==",
+      "version": "4.1.5",
+      "resolved": "https://registry.npmjs.org/@eslint/css-tree/-/css-tree-4.1.5.tgz",
+      "integrity": "sha512-9ME5iv3FufIP9pb8x1XykowZG7WjjcIQfbZo1pciGEtnSQ2NURlSZnB/SrD7ajKKRcHiQo4VvPJxDKRrIxHUpw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "mdn-data": "2.37.2",
+        "mdn-data": "2.38.1",
         "source-map-js": "^1.2.1"
       },
       "engines": {
@@ -292,9 +262,9 @@
       }
     },
     "node_modules/@eslint/json": {
-      "version": "2.1.1",
-      "resolved": "https://registry.npmjs.org/@eslint/json/-/json-2.1.1.tgz",
-      "integrity": "sha512-ffVzPZALaJzxuo46ggBtJ9c8YBWKLMh/R35aFBHk/dRobmFNortJlHJfBWbHGuydoFeVZbvPy0PLX2wvCI9T9w==",
+      "version": "2.1.2",
+      "resolved": "https://registry.npmjs.org/@eslint/json/-/json-2.1.2.tgz",
+      "integrity": "sha512-PwlV4KEEAD+Yni9wBIFb7/Pv/Hl0QoncfgkrDV5QixenlOFSzuNA9OCq4TXwbQxaII6ouMWSdAxvpvA/frW7OA==",
       "dev": true,
       "license": "Apache-2.0",
       "dependencies": {
@@ -384,9 +354,9 @@
       }
     },
     "node_modules/@humanwhocodes/momoa": {
-      "version": "3.3.13",
-      "resolved": "https://registry.npmjs.org/@humanwhocodes/momoa/-/momoa-3.3.13.tgz",
-      "integrity": "sha512-AbKq3EW41+HY6pNMJgAOrz68iyiTTf0Nr1JRHHfuG5zwniJ9Dw8J3U7oa1I2ptpqYwmEf1sXKOGK6lbdZ9eqmg==",
+      "version": "3.3.16",
+      "resolved": "https://registry.npmjs.org/@humanwhocodes/momoa/-/momoa-3.3.16.tgz",
+      "integrity": "sha512-DCWRt3+bpkqufboz3ITteXTTK/O59SZ9g+j3uuzhgcS7gk5QzWVN38ghNpXfwRJmyG3JIpBwR2sonTlgw7fE+A==",
       "dev": true,
       "license": "Apache-2.0",
       "engines": {
@@ -408,9 +378,9 @@
       }
     },
     "node_modules/@isaacs/nonrecursive-glob-match": {
-      "version": "1.1.0",
-      "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.0.tgz",
-      "integrity": "sha512-GPm/Dbvk5RLmhRnxXIa7nTpK0xtl4E0wj0MslsuNiJ1FIROU+2+9lgUC/dgF7Ey4QCWhfEsgxilMRMCdHPfDfw==",
+      "version": "1.1.10",
+      "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.10.tgz",
+      "integrity": "sha512-pQMvZGBgtTvvolXXMI9LP5wlvBWgSXYV9tsjn46E7oh6+LSm+xKCLwBEGblk6XUlyjcbKd1m4khoIwaiMCXs+w==",
       "dev": true,
       "license": "BlueOak-1.0.0"
     },
@@ -431,6 +401,26 @@
         "keyv": "^5.6.0"
       }
     },
+    "node_modules/@keyv/bigmap/node_modules/hashery": {
+      "version": "1.5.1",
+      "resolved": "https://registry.npmjs.org/hashery/-/hashery-1.5.1.tgz",
+      "integrity": "sha512-iZyKG96/JwPz1N55vj2Ie2vXbhu440zfUfJvSwEqEbeLluk7NnapfGqa7LH0mOsnDxTF85Mx8/dyR6HfqcbmbQ==",
+      "dev": true,
+      "license": "MIT",
+      "dependencies": {
+        "hookified": "^1.15.0"
+      },
+      "engines": {
+        "node": ">=20"
+      }
+    },
+    "node_modules/@keyv/bigmap/node_modules/hookified": {
+      "version": "1.15.1",
+      "resolved": "https://registry.npmjs.org/hookified/-/hookified-1.15.1.tgz",
+      "integrity": "sha512-MvG/clsADq1GPM2KGo2nyfaWVyn9naPiXrqIe4jYjXNZQt238kWyOGrsyc/DmRAQ+Re6yeo6yX/yoNCG5KAEVg==",
+      "dev": true,
+      "license": "MIT"
+    },
     "node_modules/@keyv/serialize": {
       "version": "1.1.1",
       "resolved": "https://registry.npmjs.org/@keyv/serialize/-/serialize-1.1.1.tgz",
@@ -474,13 +464,13 @@
       }
     },
     "node_modules/@playwright/test": {
-      "version": "1.65.0",
-      "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.65.0.tgz",
-      "integrity": "sha512-iGURLGuKDLakSEl7Pgfv8h7f+XLT+V861Wfhz0zlEl5nyFuKUopdkFBPKqTllTUp06aOwPuH8iuUEb3yp3MpbQ==",
+      "version": "1.65.2",
+      "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.65.2.tgz",
+      "integrity": "sha512-YCNiTHPXCL7V3SOXfjAW27WcmwhqtInvsSbz8by1nRKZ7n6/GGgZfXtEx2ALLs+yUpiMptPFCT9V4HskTVw8Tg==",
       "dev": true,
       "license": "Apache-2.0",
       "dependencies": {
-        "playwright": "1.65.0"
+        "playwright": "1.65.2"
       },
       "bin": {
         "playwright": "cli.js"
@@ -522,24 +512,32 @@
       }
     },
     "node_modules/@stylistic/eslint-plugin": {
-      "version": "5.10.0",
-      "resolved": "https://registry.npmjs.org/@stylistic/eslint-plugin/-/eslint-plugin-5.10.0.tgz",
-      "integrity": "sha512-nPK52ZHvot8Ju/0A4ucSX1dcPV2/1clx0kLcH5wDmrE4naKso7TUC/voUyU1O9OTKTrR6MYip6LP0ogEMQ9jPQ==",
+      "version": "6.1.0",
+      "resolved": "https://registry.npmjs.org/@stylistic/eslint-plugin/-/eslint-plugin-6.1.0.tgz",
+      "integrity": "sha512-U6X+5shXSFpniAR4Pi4O+ccDxscyky6obXKd+O5P8pGPkGwo4vTdsXynA0ldCi4lwpEPdDLtZbAsci+AnpMvXw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@eslint-community/eslint-utils": "^4.9.1",
-        "@typescript-eslint/types": "^8.56.0",
-        "eslint-visitor-keys": "^4.2.1",
-        "espree": "^10.4.0",
-        "estraverse": "^5.3.0",
-        "picomatch": "^4.0.3"
+        "@eslint-community/eslint-utils": "^4.10.1",
+        "@typescript-eslint/types": "^8.74.0",
+        "@typescript-eslint/visitor-keys": "^8.74.0",
+        "espree": "^11.2.0",
+        "picomatch": "^4.0.7"
       },
       "engines": {
-        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
+        "node": "^20.19.0 || ^22.13.0 || >=24"
       },
       "peerDependencies": {
-        "eslint": "^9.0.0 || ^10.0.0"
+        "eslint": "^9.0.0 || ^10.0.0",
+        "oxlint": "^1.55.0"
+      },
+      "peerDependenciesMeta": {
+        "eslint": {
+          "optional": true
+        },
+        "oxlint": {
+          "optional": true
+        }
       }
     },
     "node_modules/@types/debug": {
@@ -551,17 +549,10 @@
         "@types/ms": "*"
       }
     },
-    "node_modules/@types/esrecurse": {
-      "version": "4.3.1",
-      "resolved": "https://registry.npmjs.org/@types/esrecurse/-/esrecurse-4.3.1.tgz",
-      "integrity": "sha512-xJBAbDifo5hpffDBuHl0Y8ywswbiAp/Wi7Y/GtAgSlZyIABppyurxVueOPE8LUQOxdlgi6Zqce7uoEpqNTeiUw==",
-      "dev": true,
-      "license": "MIT"
-    },
     "node_modules/@types/estree": {
-      "version": "1.0.10",
-      "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.10.tgz",
-      "integrity": "sha512-lTyOMnOcmRBzdCv6/4zUZCrEhV0xrqQiUZBZtVcbmLHBXKLnN8q89v/wKRF/Q0HbwVsqbIG3o5HDoFl9sduM+g==",
+      "version": "1.0.11",
+      "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.11.tgz",
+      "integrity": "sha512-YBdNe5JcjYR0sPhJW1QIeRCmI11YhYvaRuGCs9+WCeTTb+Yhb2BE2XMe5/wAqF10FK5g3+q1PDhQABfT7aX0gg==",
       "dev": true,
       "license": "MIT"
     },
@@ -591,14 +582,14 @@
       "license": "MIT"
     },
     "node_modules/@typescript-eslint/project-service": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.73.0.tgz",
-      "integrity": "sha512-/pEf8Rc4Mjk+qJnY0uO1+Gadeal8uv50xpuic+srG2vIVatA0XxvWMUeMtFvs6OCHqftiQ7/+qH4aehG5stzIA==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.77.0.tgz",
+      "integrity": "sha512-l12aAWXIt75NneURk/9B/QhN95eV+5Vq8uRxFIAZeaJwMZEDyMrdZCWb5ahXLigU5h4LBX6r9F2mcee45rXKnQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.73.0",
-        "@typescript-eslint/types": "^8.73.0",
+        "@typescript-eslint/tsconfig-utils": "^8.77.0",
+        "@typescript-eslint/types": "^8.77.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -613,14 +604,14 @@
       }
     },
     "node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.73.0.tgz",
-      "integrity": "sha512-/TjD738Iq2rzj5z0ixVOi+TsvgjAzZPLPaH1yWdDBytR/HTR5gMpyYWZeCe5WTQZLwk3ho8AV7U3muoQCRtXBQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.77.0.tgz",
+      "integrity": "sha512-XwAZH/uDu+mmfxj+8RQQPVJhAKi+sXVMB2Q2GmfhlpdBgi1EgyZikbT2UpqhUBsWryOxY36euvrTygKb/hiPpg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.73.0",
-        "@typescript-eslint/visitor-keys": "8.73.0"
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -631,9 +622,9 @@
       }
     },
     "node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.73.0.tgz",
-      "integrity": "sha512-lmtCFOfYaJfpqZywGuXi4FpNtE+NQ+YLe3T0K9rtEDcW8ZuGWvfI++pj8r05sYMI8vWT2CYK4rWyedmD6Rp4og==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.77.0.tgz",
+      "integrity": "sha512-0L+RQvK6DSK4OMfYilcVVbUEbNQfbNv5CNYROO/iTOZ3P2+KFP+D7aPQQIwhUovrNFQGxp4i7ZAEk7A5mmtONg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -648,9 +639,9 @@
       }
     },
     "node_modules/@typescript-eslint/types": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.73.0.tgz",
-      "integrity": "sha512-O/1ytYzflF16QDKXx4/qOXg1IuZp+n7hr9t+S0nv7N/2Tl8rJiNCshztV1gcSUvHbPtoX3+zmNbtSAyVbzxVfw==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.77.0.tgz",
+      "integrity": "sha512-NHEz9nEsuZ/r0TdZsix3DesI3E6RYtkg/AjvomHxMQxh0/UCmLf9Ie2SJ08gxosqbygj/GHlMl//cnaIjxb8aA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -662,16 +653,16 @@
       }
     },
     "node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.73.0.tgz",
-      "integrity": "sha512-InjlBkSdWceIwIBWSwS3ENUp+i0O02PGX3Zv2wnihWJC1WDVGvG7mTHuf8b57uAaITj94d6tRPDH+sUEtXdRQQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.77.0.tgz",
+      "integrity": "sha512-vzGgZBLFLQjFSP57Zb+HD1KG+xvS6XnJWJDl7EwYFuD2onhBNOLg5cXGls/MJUedEIy/+iO8OhCijFzA1TDSFw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.73.0",
-        "@typescript-eslint/tsconfig-utils": "8.73.0",
-        "@typescript-eslint/types": "8.73.0",
-        "@typescript-eslint/visitor-keys": "8.73.0",
+        "@typescript-eslint/project-service": "8.77.0",
+        "@typescript-eslint/tsconfig-utils": "8.77.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -687,42 +678,29 @@
       },
       "peerDependencies": {
         "@typescript/native": "npm:typescript@>=7.1.0-dev.20261009.1 || >=7.1.0-beta <7.1.0-dev",
+        "tsrs": ">=7.1.0-beta.tsrs2",
         "typescript": ">=4.8.4 <6.1.0"
       },
       "peerDependenciesMeta": {
         "@typescript/native": {
           "optional": true
+        },
+        "tsrs": {
+          "optional": true
         }
       }
     },
-    "node_modules/@typescript-eslint/typescript-estree/node_modules/minimatch": {
-      "version": "11.0.9",
-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
-      "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
-      "dev": true,
-      "license": "BlueOak-1.0.0",
-      "dependencies": {
-        "@isaacs/nonrecursive-glob-match": "^1.1.0",
-        "brace-expansion": "^5.0.12"
-      },
-      "engines": {
-        "node": "20 || >=22"
-      },
-      "funding": {
-        "url": "https://github.com/sponsors/isaacs"
-      }
-    },
     "node_modules/@typescript-eslint/utils": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.73.0.tgz",
-      "integrity": "sha512-j2SVJJvVkXdUL0WcEzo4vEH1mO1vIi8KlVukcYA2MgMZvYN2LlZR4PmsW+GTSxSW24j6Q/EP7+MOifLtg5hmsA==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.77.0.tgz",
+      "integrity": "sha512-KYzsvQe0SpAbLwxQr4QgCNhOl6Vq3HvcqS73GUsZbSWS2Q+XnyQkKB3PffGvMmwZabUfGBp7BVz7xSad077IOA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.9.1",
-        "@typescript-eslint/scope-manager": "8.73.0",
-        "@typescript-eslint/types": "8.73.0",
-        "@typescript-eslint/typescript-estree": "8.73.0"
+        "@typescript-eslint/scope-manager": "8.77.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/typescript-estree": "8.77.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -737,13 +715,13 @@
       }
     },
     "node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.73.0.tgz",
-      "integrity": "sha512-k4lsFVpRZICbltkIEEH4hZRkwXkqDF1GHBpClKQOHQY+RkoZAAuyc1ci3I6p+CB6v3U4jaHIUshc4RzzQXZWLg==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.77.0.tgz",
+      "integrity": "sha512-e9PamQeZQ8a69fJwJ4jX18GIGFUgnax2uKBVWJlXznN7wJI8crevWDo3hKIDE5Yw9MAwlb7ICG/uV3DAq4EfsQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.73.0",
+        "@typescript-eslint/types": "8.77.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -768,9 +746,9 @@
       }
     },
     "node_modules/acorn": {
-      "version": "8.19.0",
-      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.19.0.tgz",
-      "integrity": "sha512-oJlA3XiRm7Cyk6qFD2Jn8ak9B7jSy0qy00ADO3+8dpT0LSjFihQYv4C02LFCSYJV3Q37xYwwRy5m+IpIiUzqWw==",
+      "version": "8.19.2",
+      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.19.2.tgz",
+      "integrity": "sha512-UlXz1bm+5jr58+6wbIbp2doUeFW8j+aQzLQjdP5o3jymYJ4GzQcYgqEKrMXG+4GSaQ3UB6pF6TmtxQwLmLq6gA==",
       "dev": true,
       "license": "MIT",
       "bin": {
@@ -849,9 +827,9 @@
       }
     },
     "node_modules/are-docs-informative": {
-      "version": "0.1.1",
-      "resolved": "https://registry.npmjs.org/are-docs-informative/-/are-docs-informative-0.1.1.tgz",
-      "integrity": "sha512-sqRsNQBwbKLRX0jV5Cu5uzmtflf892n4Vukz7T659ebL4pz3mpOqCMU7lxMoBTFwnp10E3YB5ZcyHM41W5bcDA==",
+      "version": "0.1.2",
+      "resolved": "https://registry.npmjs.org/are-docs-informative/-/are-docs-informative-0.1.2.tgz",
+      "integrity": "sha512-ivIO3M7NYwWxOmC0uU9wBGF/c6b8VdKmYuIbH6cwpvfw8W5MttFaecUmMqOl77D/rZU9ipN/eB1E17ry+SEI4Q==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -859,9 +837,9 @@
       }
     },
     "node_modules/argparse": {
-      "version": "3.0.4",
-      "resolved": "https://registry.npmjs.org/argparse/-/argparse-3.0.4.tgz",
-      "integrity": "sha512-fwWK3Zq22l4XJJjx5mcBHGikIk+hJqO+32dPm0Jur7+rtG5x1scOjSfdT9ZKeWHPpsya/l0HHK4tDImBkTrtvA==",
+      "version": "3.0.5",
+      "resolved": "https://registry.npmjs.org/argparse/-/argparse-3.0.5.tgz",
+      "integrity": "sha512-U1dXhyJkpza1NJXMyVfCTWtELao3TFxb8BW060AdsHFNCOtfRxPCCB9vQTthvAJJv7WdSX1wFBc6r4/y/zeiyw==",
       "funding": [
         {
           "type": "github",
@@ -885,9 +863,9 @@
       }
     },
     "node_modules/baseline-browser-mapping": {
-      "version": "2.11.39",
-      "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.39.tgz",
-      "integrity": "sha512-Q9buOYhr2ggrEZpImICecZTJHCCd8yXkRUokFlUEQ8uiD6oP82F4W4jWnhOHZYV+wlvrC51V7Wy0ULyWjil5Wg==",
+      "version": "2.11.46",
+      "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.46.tgz",
+      "integrity": "sha512-Jk24mGVzPSBapc3c6BQYCfVl0utM/TSF2m45rv7N751py9N6Xyfu+gDyAXEUxxREstjLmpCgHq4ucYuQaP9BQQ==",
       "dev": true,
       "license": "Apache-2.0",
       "bin": {
@@ -898,9 +876,9 @@
       }
     },
     "node_modules/brace-expansion": {
-      "version": "5.0.13",
-      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.0.13.tgz",
-      "integrity": "sha512-Vh3dmFbc4wZeox7M9I/0L9GfFd83Su4+yCck/OF9Gi/P/dAHn0RT7X4K9R7gMNMhDck3DvhR6QXsnQdjjgwNvQ==",
+      "version": "5.1.6",
+      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.6.tgz",
+      "integrity": "sha512-5lEFQ+l0ycwynRkc7f9Cny32Pe2tmBvE2G7qtlXR+bFo270j9N0v5pUDuJQDzbzFPwVjEEijs70FMeAnv4bsSw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -923,9 +901,9 @@
       }
     },
     "node_modules/browserslist": {
-      "version": "4.29.6",
-      "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.6.tgz",
-      "integrity": "sha512-CmVVIQ3RVc5HxYEc9X84GvxK/C8C1wH8TlKAiO7uTxF8PDwt7r8t9Qk3J9NkMOVzX5O/HbLv3yzxZg9HPrnI9w==",
+      "version": "4.30.0",
+      "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.30.0.tgz",
+      "integrity": "sha512-t4ozzUM4hG9tl8A7aKwCVFmXBSbKDkYeduivsnuYQ50ZremInN4uYkxAq4AnwqLxOp03cC4cMf3Dl2VkCxOUEQ==",
       "dev": true,
       "funding": [
         {
@@ -943,10 +921,10 @@
       ],
       "license": "MIT",
       "dependencies": {
-        "baseline-browser-mapping": "^2.11.37",
-        "caniuse-lite": "^1.0.30001826",
-        "electron-to-chromium": "^1.5.486",
-        "node-releases": "^2.0.64",
+        "baseline-browser-mapping": "^2.11.45",
+        "caniuse-lite": "^1.0.30001835",
+        "electron-to-chromium": "^1.5.513",
+        "node-releases": "^2.0.70",
         "update-browserslist-db": "^1.4.0"
       },
       "bin": {
@@ -970,23 +948,23 @@
       }
     },
     "node_modules/cacheable": {
-      "version": "2.5.0",
-      "resolved": "https://registry.npmjs.org/cacheable/-/cacheable-2.5.0.tgz",
-      "integrity": "sha512-60cyAOytib/OzBw1JNSoSV/boK1AtHryDIjvVBk7XbN4ugfkM3+Sry7fEjNgPMGgOjuaZPAp8ruZ0Cxafwyq9g==",
+      "version": "2.6.0",
+      "resolved": "https://registry.npmjs.org/cacheable/-/cacheable-2.6.0.tgz",
+      "integrity": "sha512-VluBvpFvZJHlgdtHed9KbiYojHJowXnGMeA2ynHZ5YtFHNx5upeqnwuw3U0C3IWRbjjolaRxC+l18zr96ei3KA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@cacheable/memory": "^2.2.0",
-        "@cacheable/utils": "^2.5.0",
-        "hookified": "^1.15.0",
+        "@cacheable/memory": "^2.2.2",
+        "@cacheable/utils": "^2.5.2",
+        "hookified": "^3.0.4",
         "keyv": "^5.6.0",
-        "qified": "^0.10.1"
+        "qified": "^0.13.2"
       }
     },
     "node_modules/caniuse-lite": {
-      "version": "1.0.30001827",
-      "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001827.tgz",
-      "integrity": "sha512-YWEDr46gSO81M8w6uPbaIy4++IXsirx2asUqvllNiD4BPf75ibxclUjWEqp8ObCenRv+UM2n5Y8xuRPT8V8FrQ==",
+      "version": "1.0.30001835",
+      "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001835.tgz",
+      "integrity": "sha512-IG9v1v4TDMba/t3JZ1D1z1N+t2WIkFg3OnHbYwKR0tgbFbDK86BjYKUF1tPV4AzSESzvrSEDCPHvNs6oL5oyww==",
       "dev": true,
       "funding": [
         {
@@ -1005,13 +983,13 @@
       "license": "CC-BY-4.0"
     },
     "node_modules/chalk": {
-      "version": "5.6.2",
-      "resolved": "https://registry.npmjs.org/chalk/-/chalk-5.6.2.tgz",
-      "integrity": "sha512-7NzBL0rN6fMUW+f7A6Io4h40qQlG+xGmtMxfbnH/K7TAtt8JQWVQK+6g0UXKMeVJoyV5EkkNsErQ8pVD3bLHbA==",
+      "version": "6.0.1",
+      "resolved": "https://registry.npmjs.org/chalk/-/chalk-6.0.1.tgz",
+      "integrity": "sha512-/Ce6KNm3vIbWdMlNna6RVIZ/ICQxnJxCicet5LBKK9ZffBkqzDw0xh9EiKSljdRtiIQ1S1z4YgcscUUGzNCWrA==",
       "dev": true,
       "license": "MIT",
       "engines": {
-        "node": "^12.17.0 || ^14.13 || >=16.0.0"
+        "node": ">=22"
       },
       "funding": {
         "url": "https://github.com/chalk/chalk?sponsor=1"
@@ -1113,9 +1091,9 @@
       }
     },
     "node_modules/comment-parser": {
-      "version": "1.4.9",
-      "resolved": "https://registry.npmjs.org/comment-parser/-/comment-parser-1.4.9.tgz",
-      "integrity": "sha512-+2AvZKjJaNq9GQljm3tr0utwrig5BL+jgJGvz5rDpGKNIp+ojcRXWUwBbh/sGIi1QCprR6PsKFakub+w1v+4hQ==",
+      "version": "1.4.11",
+      "resolved": "https://registry.npmjs.org/comment-parser/-/comment-parser-1.4.11.tgz",
+      "integrity": "sha512-bZMt5Mw4GgsMmnOZ5mHsHzyexC5JgzDbyMk5P0/RMqVPbK9sL+qOQyTGO95xCWQ8VhUzCbTdKkgcgGuofaVjuw==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -1123,18 +1101,18 @@
       }
     },
     "node_modules/concurrently": {
-      "version": "10.0.7",
-      "resolved": "https://registry.npmjs.org/concurrently/-/concurrently-10.0.7.tgz",
-      "integrity": "sha512-zMCeLhawVIj3SLbpg0/BWCdJl1wcBSpcHKbNrhaM01P3xAlEWcH30Lea2q+F4uGZ7YM0scDK0dgpWyn1uCJj6w==",
+      "version": "10.1.0",
+      "resolved": "https://registry.npmjs.org/concurrently/-/concurrently-10.1.0.tgz",
+      "integrity": "sha512-Zg+cmqvXKtvYnrticZHTusSBbkerXjBJUjvta/ujFIskBX3luCQrKIX/yTuFC42XS/6x6Voe/NeAjwsfrdFz0g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "chalk": "5.6.2",
+        "chalk": "6.0.1",
         "rxjs": "7.8.2",
         "shell-quote": "1.12.0",
-        "supports-color": "10.2.2",
+        "supports-color": "11.0.0",
         "tree-kill": "1.2.2",
-        "yargs": "18.0.0"
+        "yargs": "18.2.0"
       },
       "bin": {
         "conc": "dist/bin/index.js",
@@ -1165,13 +1143,13 @@
       }
     },
     "node_modules/core-js-compat": {
-      "version": "3.51.0",
-      "resolved": "https://registry.npmjs.org/core-js-compat/-/core-js-compat-3.51.0.tgz",
-      "integrity": "sha512-52r6fkXgxv4GLMjmFcMWRx7X9bw071xTTdrDcdyPGRqU2oE+9pCG0bAOMifSBdLw0JRBZKEF0q3B55qPlLuE8g==",
+      "version": "3.52.0",
+      "resolved": "https://registry.npmjs.org/core-js-compat/-/core-js-compat-3.52.0.tgz",
+      "integrity": "sha512-Lms1atqlfKPJyc4eB3hMYNoRUWBa8lyg2TyZwff2NdnGTLciuOLpJfnvaurfb/5L3pZDiqiXvJ6VHj2SQhVUuw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "browserslist": "^4.29.3"
+        "browserslist": "^4.29.6"
       },
       "engines": {
         "node": ">=6.4.0"
@@ -1224,9 +1202,9 @@
       }
     },
     "node_modules/cross-spawn": {
-      "version": "7.0.6",
-      "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.0.6.tgz",
-      "integrity": "sha512-uV2QOWP2nWzsy2aMp8aRibhi9dlzF5Hgh5SHaB9OiTGEyDTiJJyx0uy51QXdyWbtAHNua4XJzUKca3OzKUd3vA==",
+      "version": "7.1.2",
+      "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.1.2.tgz",
+      "integrity": "sha512-8BPK2r+sKWC8sDinRwLwrFMq2lXTBBwzYYEB9LiCznfMurOi4FOvQflq3XOLGG+HPdMSVpe+k/s96+AtDEOgPg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1311,9 +1289,9 @@
       }
     },
     "node_modules/electron-to-chromium": {
-      "version": "1.5.492",
-      "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.492.tgz",
-      "integrity": "sha512-4uMs7omhajKiud0GqALLTazS/zyvHLTLmDWVTR+e6BnyJo5bSNrph/JoRWEFJJmY75ct9hCiSGsbFF9fLe5gDw==",
+      "version": "1.5.514",
+      "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.514.tgz",
+      "integrity": "sha512-RXFaN3odEsS5dAlmZ2k3HJ506RnVpTNBDobgViNgEQ5oz2OFAgOvB1DNgbdz/uff65MD5ngGKF8s3m3anj9uSw==",
       "dev": true,
       "license": "ISC"
     },
@@ -1325,9 +1303,9 @@
       "license": "MIT"
     },
     "node_modules/enhanced-resolve": {
-      "version": "5.27.0",
-      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.0.tgz",
-      "integrity": "sha512-Do6BB2xzlcc/odFg+XEYyneAx4T/WfywO71yw9ePS2tVfRsf7JVR4mUeELadIeHzixkzbG5DpluiEFPi2WGfYQ==",
+      "version": "5.27.3",
+      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.3.tgz",
+      "integrity": "sha512-2NjfiEb9rnQdwYRribMsOKy+XV7pCs4tMw3Irqmdfw6re4dHxGdTkrbdXH54kdkOy2SOPN191ORPDpWN4K9zQQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1387,9 +1365,9 @@
       }
     },
     "node_modules/eslint": {
-      "version": "10.14.0",
-      "resolved": "https://registry.npmjs.org/eslint/-/eslint-10.14.0.tgz",
-      "integrity": "sha512-T0pNsxkb9IKmtQjhpK3d7nWOpFv+YHuMbTJnSVMoQblF0onvXfErrtp4V1jHtsQPan7dKaGVD0q1WCXnzMF31A==",
+      "version": "10.16.0",
+      "resolved": "https://registry.npmjs.org/eslint/-/eslint-10.16.0.tgz",
+      "integrity": "sha512-Xu3PRLG/wCaZWZ20gkExUcNqL2mWWsXTR+Lln3Sof4Y9WuA678fH9hrlQ8B6UNwbTnsKdDdBYOd2jxtycXVTGQ==",
       "dev": true,
       "license": "MIT",
       "workspaces": [
@@ -1398,7 +1376,7 @@
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.8.0",
         "@eslint-community/regexpp": "^4.12.2",
-        "@eslint/config-array": "^0.23.5",
+        "@eslint/config-array": "^0.23.7",
         "@eslint/config-helpers": "^0.7.0",
         "@eslint/core": "^1.2.1",
         "@eslint/plugin-kit": "^0.7.3",
@@ -1423,7 +1401,7 @@
         "imurmurhash": "^0.1.4",
         "is-glob": "^4.0.0",
         "json-stable-stringify-without-jsonify": "^1.0.1",
-        "minimatch": "^10.2.6",
+        "minimatch": "^11.0.5",
         "natural-compare": "^1.4.0",
         "optionator": "^0.9.3"
       },
@@ -1529,18 +1507,18 @@
       }
     },
     "node_modules/eslint-plugin-jsdoc": {
-      "version": "65.4.5",
-      "resolved": "https://registry.npmjs.org/eslint-plugin-jsdoc/-/eslint-plugin-jsdoc-65.4.5.tgz",
-      "integrity": "sha512-qQiYrQDTi4b5jO6oy1oeKokbBZC8nRbjZBgjhR9tHE//naMCjjRzprqhd/4jU+Pj2exPeCDdWogg22gxSJSCEg==",
+      "version": "65.7.4",
+      "resolved": "https://registry.npmjs.org/eslint-plugin-jsdoc/-/eslint-plugin-jsdoc-65.7.4.tgz",
+      "integrity": "sha512-ECFcASds9u6TDjEV1gPKLBu0tXcUUDMXhHlqGK4HgF38l99Bi+ydfwSQX/BhmwC5fbtSX5rPiFWPJJiSxKnZ4w==",
       "dev": true,
       "license": "BSD-3-Clause",
       "dependencies": {
         "@es-joy/escodegen": "^5.0.1",
-        "@es-joy/jsdoccomment": "~1.1.0",
+        "@es-joy/jsdoccomment": "~1.2.7",
         "@es-joy/resolve.exports": "1.2.0",
-        "@typescript-eslint/utils": "^8.72.1",
+        "@typescript-eslint/utils": "^8.74.0",
         "are-docs-informative": "^0.1.1",
-        "comment-parser": "1.4.9",
+        "comment-parser": "1.4.11",
         "debug": "^4.4.3",
         "escape-string-regexp": "^5.0.0",
         "espree": "^11.2.0",
@@ -1578,37 +1556,6 @@
         "url": "https://github.com/sponsors/sindresorhus"
       }
     },
-    "node_modules/eslint-plugin-jsdoc/node_modules/eslint-visitor-keys": {
-      "version": "5.0.1",
-      "resolved": "https://registry.npmjs.org/eslint-visitor-keys/-/eslint-visitor-keys-5.0.1.tgz",
-      "integrity": "sha512-tD40eHxA35h0PEIZNeIjkHoDR4YjjJp34biM0mDvplBe//mB+IHCqHDGV7pxF+7MklTvighcCPPZC7ynWyjdTA==",
-      "dev": true,
-      "license": "Apache-2.0",
-      "engines": {
-        "node": "^20.19.0 || ^22.13.0 || >=24"
-      },
-      "funding": {
-        "url": "https://opencollective.com/eslint"
-      }
-    },
-    "node_modules/eslint-plugin-jsdoc/node_modules/espree": {
-      "version": "11.2.0",
-      "resolved": "https://registry.npmjs.org/espree/-/espree-11.2.0.tgz",
-      "integrity": "sha512-7p3DrVEIopW1B1avAGLuCSh1jubc01H2JHc8B4qqGblmg5gI9yumBgACjWo4JlIc04ufug4xJ3SQI8HkS/Rgzw==",
-      "dev": true,
-      "license": "BSD-2-Clause",
-      "dependencies": {
-        "acorn": "^8.16.0",
-        "acorn-jsx": "^5.3.2",
-        "eslint-visitor-keys": "^5.0.1"
-      },
-      "engines": {
-        "node": "^20.19.0 || ^22.13.0 || >=24"
-      },
-      "funding": {
-        "url": "https://opencollective.com/eslint"
-      }
-    },
     "node_modules/eslint-plugin-jsdoc/node_modules/spdx-expression-parse": {
       "version": "5.0.0",
       "resolved": "https://registry.npmjs.org/spdx-expression-parse/-/spdx-expression-parse-5.0.0.tgz",
@@ -1621,9 +1568,9 @@
       }
     },
     "node_modules/eslint-plugin-n": {
-      "version": "18.5.0",
-      "resolved": "https://registry.npmjs.org/eslint-plugin-n/-/eslint-plugin-n-18.5.0.tgz",
-      "integrity": "sha512-M7uF6MTN/An+AXqvyIbXq7npJIZOkd5eKo8iMMvWrcDVNyZVdA6TF2lw01aKQfCEidRfpnR78GhAjZorlXNHiw==",
+      "version": "18.6.0",
+      "resolved": "https://registry.npmjs.org/eslint-plugin-n/-/eslint-plugin-n-18.6.0.tgz",
+      "integrity": "sha512-/UcgYfzZhQ6E/b/j4B9gMt6PotgTrF9lT/qMYnPzXYax5UR127J60I1BoF1R1Oa0Kq7LGhY0JUEm93JucJIbWA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1658,9 +1605,9 @@
       }
     },
     "node_modules/eslint-plugin-unicorn": {
-      "version": "79.0.0",
-      "resolved": "https://registry.npmjs.org/eslint-plugin-unicorn/-/eslint-plugin-unicorn-79.0.0.tgz",
-      "integrity": "sha512-k7MWrjoVTVCnjKpgaxBuScPNSPomLvDpsd9uADpWrIFzrnwiec27eWhGrmmyuTj1bC3xVNYP4QfG3MEzEw6ifg==",
+      "version": "80.0.0",
+      "resolved": "https://registry.npmjs.org/eslint-plugin-unicorn/-/eslint-plugin-unicorn-80.0.0.tgz",
+      "integrity": "sha512-aHqSTSY0VglZtQfPrAJQiYNGJgOnI2O5+yuavD3oVXnToUL15kqIN/Dl10pAxpud2v/rrXSiepRaDlYuNxjlWg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1677,7 +1624,6 @@
         "identifier-regex": "^1.1.0",
         "indent-string": "^5.0.0",
         "is-builtin-module": "^5.0.0",
-        "micromark": "^4.0.3",
         "parse5": "^8.0.1",
         "pluralize": "^8.0.0",
         "quote-js-string": "^0.1.0",
@@ -1688,7 +1634,7 @@
         "yaml": "^2.9.1"
       },
       "engines": {
-        "node": ">=22"
+        "node": ">=22.13"
       },
       "funding": {
         "url": "https://github.com/sindresorhus/eslint-plugin-unicorn?sponsor=1"
@@ -1704,9 +1650,9 @@
       }
     },
     "node_modules/eslint-plugin-unicorn/node_modules/globals": {
-      "version": "17.14.0",
-      "resolved": "https://registry.npmjs.org/globals/-/globals-17.14.0.tgz",
-      "integrity": "sha512-UtdkTVyAJePQv0J2M9Xe4L0ruNSDV314XiIJsADI2Zf40bcdAonE/D/OhAU8AT99oij9mhLByb+NvA3QWZYgCg==",
+      "version": "17.15.1",
+      "resolved": "https://registry.npmjs.org/globals/-/globals-17.15.1.tgz",
+      "integrity": "sha512-F38EYmQkyFjZRJYF47oJBW7OrGX7bwqDeMJVty5FjcsaP7yxt32w+cx+4unNrLBwfkGTiyDu1S+cHj+/ZL+7gQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -1717,15 +1663,13 @@
       }
     },
     "node_modules/eslint-scope": {
-      "version": "9.1.2",
-      "resolved": "https://registry.npmjs.org/eslint-scope/-/eslint-scope-9.1.2.tgz",
-      "integrity": "sha512-xS90H51cKw0jltxmvmHy2Iai1LIqrfbw57b79w/J7MfvDfkIkFZ+kj6zC3BjtUwh150HsSSdxXZcsuv72miDFQ==",
+      "version": "9.1.3",
+      "resolved": "https://registry.npmjs.org/eslint-scope/-/eslint-scope-9.1.3.tgz",
+      "integrity": "sha512-2xcpwhZm063GTeitwFjQM9AXfCFCNVJVMbvCmNbFs1H+Q8RTx/VkH3HvfvDmDAvg3xiThSTqZ7XcTMsLsHfitQ==",
       "dev": true,
       "license": "BSD-2-Clause",
       "dependencies": {
-        "@types/esrecurse": "^4.3.1",
         "@types/estree": "^1.0.8",
-        "esrecurse": "^4.3.0",
         "estraverse": "^5.2.0"
       },
       "engines": {
@@ -1736,13 +1680,13 @@
       }
     },
     "node_modules/eslint-visitor-keys": {
-      "version": "4.2.1",
-      "resolved": "https://registry.npmjs.org/eslint-visitor-keys/-/eslint-visitor-keys-4.2.1.tgz",
-      "integrity": "sha512-Uhdk5sfqcee/9H/rCOJikYz67o0a2Tw2hGRPOG2Y1R2dg7brRe1uG0yaNQDHu+TO/uQPF/5eCapvYSmHUjt7JQ==",
+      "version": "3.4.3",
+      "resolved": "https://registry.npmjs.org/eslint-visitor-keys/-/eslint-visitor-keys-3.4.3.tgz",
+      "integrity": "sha512-wpc+LXeiyiisxPlEkUzU6svyS1frIO3Mgxj1fdy7Pm8Ygzguax2N3Fa/D/ag1WqbOprdI+uY6wMUl8/a2G+iag==",
       "dev": true,
       "license": "Apache-2.0",
       "engines": {
-        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
+        "node": "^12.22.0 || ^14.17.0 || >=16.0.0"
       },
       "funding": {
         "url": "https://opencollective.com/eslint"
@@ -1778,7 +1722,14 @@
         "url": "https://opencollective.com/eslint"
       }
     },
-    "node_modules/eslint/node_modules/espree": {
+    "node_modules/eslint/node_modules/json-schema-traverse": {
+      "version": "0.4.1",
+      "resolved": "https://registry.npmjs.org/json-schema-traverse/-/json-schema-traverse-0.4.1.tgz",
+      "integrity": "sha512-xbbCH5dCYU5T8LcEhhuh7HJ88HXuW3qsI3Y0zOZFKfZEHcpWiHU/Jxzk629Brsab/mMiHQti9wMP+845RPe3Vg==",
+      "dev": true,
+      "license": "MIT"
+    },
+    "node_modules/espree": {
       "version": "11.2.0",
       "resolved": "https://registry.npmjs.org/espree/-/espree-11.2.0.tgz",
       "integrity": "sha512-7p3DrVEIopW1B1avAGLuCSh1jubc01H2JHc8B4qqGblmg5gI9yumBgACjWo4JlIc04ufug4xJ3SQI8HkS/Rgzw==",
@@ -1796,26 +1747,14 @@
         "url": "https://opencollective.com/eslint"
       }
     },
-    "node_modules/eslint/node_modules/json-schema-traverse": {
-      "version": "0.4.1",
-      "resolved": "https://registry.npmjs.org/json-schema-traverse/-/json-schema-traverse-0.4.1.tgz",
-      "integrity": "sha512-xbbCH5dCYU5T8LcEhhuh7HJ88HXuW3qsI3Y0zOZFKfZEHcpWiHU/Jxzk629Brsab/mMiHQti9wMP+845RPe3Vg==",
-      "dev": true,
-      "license": "MIT"
-    },
-    "node_modules/espree": {
-      "version": "10.4.0",
-      "resolved": "https://registry.npmjs.org/espree/-/espree-10.4.0.tgz",
-      "integrity": "sha512-j6PAQ2uUr79PZhBjP5C5fhl8e39FmRnOjsD5lGnWrFU8i2G776tBK7+nP8KuQUTTyAZUwfQqXAgrVH5MbH9CYQ==",
+    "node_modules/espree/node_modules/eslint-visitor-keys": {
+      "version": "5.0.1",
+      "resolved": "https://registry.npmjs.org/eslint-visitor-keys/-/eslint-visitor-keys-5.0.1.tgz",
+      "integrity": "sha512-tD40eHxA35h0PEIZNeIjkHoDR4YjjJp34biM0mDvplBe//mB+IHCqHDGV7pxF+7MklTvighcCPPZC7ynWyjdTA==",
       "dev": true,
-      "license": "BSD-2-Clause",
-      "dependencies": {
-        "acorn": "^8.15.0",
-        "acorn-jsx": "^5.3.2",
-        "eslint-visitor-keys": "^4.2.1"
-      },
+      "license": "Apache-2.0",
       "engines": {
-        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
+        "node": "^20.19.0 || ^22.13.0 || >=24"
       },
       "funding": {
         "url": "https://opencollective.com/eslint"
@@ -1848,19 +1787,6 @@
         "node": ">=0.10"
       }
     },
-    "node_modules/esrecurse": {
-      "version": "4.3.0",
-      "resolved": "https://registry.npmjs.org/esrecurse/-/esrecurse-4.3.0.tgz",
-      "integrity": "sha512-KmfKL3b6G+RXvP8N1vr3Tq1kL/oCFgn2NYXEtqP8/L3pKapUA4G8cFVaoF3SU323CD4XypR/ffioHmkti6/Tag==",
-      "dev": true,
-      "license": "BSD-2-Clause",
-      "dependencies": {
-        "estraverse": "^5.2.0"
-      },
-      "engines": {
-        "node": ">=4.0"
-      }
-    },
     "node_modules/estraverse": {
       "version": "5.3.0",
       "resolved": "https://registry.npmjs.org/estraverse/-/estraverse-5.3.0.tgz",
@@ -1975,9 +1901,9 @@
       "license": "BSD-3-Clause"
     },
     "node_modules/fastq": {
-      "version": "1.20.3",
-      "resolved": "https://registry.npmjs.org/fastq/-/fastq-1.20.3.tgz",
-      "integrity": "sha512-XKv5nnLs6nLF71NgiKJLIZFLkPyIEuOselLG7ujZnGrRfQK8HpvY+WqKhAJUAdLomwVHErVS4LfxFlPq0/FTAw==",
+      "version": "1.20.5",
+      "resolved": "https://registry.npmjs.org/fastq/-/fastq-1.20.5.tgz",
+      "integrity": "sha512-+dv5giXJKX0KDuv811PTv40wzmuwvan6gane0VJdtiThfHRFUzPIKp+Q9e1kT/oanUDCgj7ppIp8X2E2JWt8KQ==",
       "license": "ISC",
       "dependencies": {
         "reusify": "^1.0.4"
@@ -2018,13 +1944,13 @@
       }
     },
     "node_modules/file-entry-cache": {
-      "version": "11.1.5",
-      "resolved": "https://registry.npmjs.org/file-entry-cache/-/file-entry-cache-11.1.5.tgz",
-      "integrity": "sha512-+PFTHITI08JIGhnNpGNI8T8inUpgZfk3GNEqfT9R2zZV2iFXg3CvqzSl/uEhs7TSGujYRELEANyDvS8Fj7+S7Q==",
+      "version": "11.1.7",
+      "resolved": "https://registry.npmjs.org/file-entry-cache/-/file-entry-cache-11.1.7.tgz",
+      "integrity": "sha512-aSZGs82wJcgA4Glc/SYnd93U8Odp/p2NhksStVjstLTS4aqKShQ2MKP13iE+yVibPCAhr/kePUSceis7dcSs3A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "flat-cache": "^6.1.23"
+        "flat-cache": "^6.1.25"
       }
     },
     "node_modules/fill-range": {
@@ -2070,21 +1996,21 @@
       }
     },
     "node_modules/flat-cache": {
-      "version": "6.1.23",
-      "resolved": "https://registry.npmjs.org/flat-cache/-/flat-cache-6.1.23.tgz",
-      "integrity": "sha512-f++BY9pTk+983xK1FLzlLpmM0i0z+jHmx3QESGkURMXujQZz1k5wzwX6hjnQ8goaD0B+sYnDK1yZ6MTyZfUaqA==",
+      "version": "6.1.25",
+      "resolved": "https://registry.npmjs.org/flat-cache/-/flat-cache-6.1.25.tgz",
+      "integrity": "sha512-TTBpZ6VOf6SMqd4q8CyzeJNWyHEUI9eRmqjxKeBV4akeepNBlIqWqXt2YQlZVUi2dq2dbDI4NXvuIaxqwn4Wkg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "cacheable": "^2.5.0",
-        "flatted": "^3.4.2",
-        "hookified": "^1.15.0"
+        "cacheable": "^2.6.0",
+        "flatted": "^3.4.4",
+        "hookified": "^3.0.4"
       }
     },
     "node_modules/flatted": {
-      "version": "3.4.4",
-      "resolved": "https://registry.npmjs.org/flatted/-/flatted-3.4.4.tgz",
-      "integrity": "sha512-5+ybhBZANEJxaH3X5evAFatUxLfEHSr7n6kYJ+1Qd0mUqr4eu9gIf6GDbWHf8RJijHrjjO8G+la14SlL2SeS1Q==",
+      "version": "3.6.1",
+      "resolved": "https://registry.npmjs.org/flatted/-/flatted-3.6.1.tgz",
+      "integrity": "sha512-y+dSAAo8rcx1/R6Z3XbZkNN2bou7nx+EhemVqSpklBZdLCxJbtCG4WnuGXrDanpFht8umbN0+4BLlf8wtDoLhg==",
       "dev": true,
       "license": "ISC"
     },
@@ -2128,9 +2054,9 @@
       }
     },
     "node_modules/get-tsconfig": {
-      "version": "4.14.3",
-      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.3.tgz",
-      "integrity": "sha512-++QEw4DIY7WGoukz+/+A/8dGYPT9l9yIadnmSgZ8Rjr3YVSVDipQSO9CdnJo9ePqFqUUqh+wk9uIaoiAwsiPkA==",
+      "version": "4.14.8",
+      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.8.tgz",
+      "integrity": "sha512-aqQA2jGYL4N1yJe7hVWK/XqClvOfnRf5xfUU/cvML3TSVv57LBHrpJmFjnH/6WjNYY8K94nwD51VdtpSmIAfLg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -2188,9 +2114,9 @@
       }
     },
     "node_modules/globby/node_modules/ignore": {
-      "version": "7.0.16",
-      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.16.tgz",
-      "integrity": "sha512-52N+Y4HRMOJmbLmr+DqO4iSRyyB7N52gm7PWCT6h0p978+oKbqHCB7gIJIwZvBUsjlSdWbrBFqUSmIFNZMpn0A==",
+      "version": "7.0.18",
+      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.18.tgz",
+      "integrity": "sha512-bI/oTzsM5+A0ZoAToYlhqkGAsbmxf8P2umUxhZXW12h2OzBYmy5BqRITFzd7FIzbS7fK15X4t6JmyzXgzdel+g==",
       "license": "MIT",
       "engines": {
         "node": ">= 4"
@@ -2224,24 +2150,27 @@
       }
     },
     "node_modules/hashery": {
-      "version": "1.5.1",
-      "resolved": "https://registry.npmjs.org/hashery/-/hashery-1.5.1.tgz",
-      "integrity": "sha512-iZyKG96/JwPz1N55vj2Ie2vXbhu440zfUfJvSwEqEbeLluk7NnapfGqa7LH0mOsnDxTF85Mx8/dyR6HfqcbmbQ==",
+      "version": "3.0.6",
+      "resolved": "https://registry.npmjs.org/hashery/-/hashery-3.0.6.tgz",
+      "integrity": "sha512-o5cIFPKDvcNbz8gjVfiguXhjnByXuEPLT3c39hsxD59sLA/6odMTRQNT2DFskAo/i8URfwLZfnqJG1xjVCBi+Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "hookified": "^1.15.0"
+        "hookified": "^3.1.0"
       },
       "engines": {
-        "node": ">=20"
+        "node": ">=22.18"
       }
     },
     "node_modules/hookified": {
-      "version": "1.15.1",
-      "resolved": "https://registry.npmjs.org/hookified/-/hookified-1.15.1.tgz",
-      "integrity": "sha512-MvG/clsADq1GPM2KGo2nyfaWVyn9naPiXrqIe4jYjXNZQt238kWyOGrsyc/DmRAQ+Re6yeo6yX/yoNCG5KAEVg==",
+      "version": "3.3.1",
+      "resolved": "https://registry.npmjs.org/hookified/-/hookified-3.3.1.tgz",
+      "integrity": "sha512-ORUEDMQ9CkwDKKg4hAwMiCQ4famgD9kSsVzpfsDlyviBRWJ1As3M9yaJvpIH702Ru7MJGFnOLeabeHKxwqE/5A==",
       "dev": true,
-      "license": "MIT"
+      "license": "MIT",
+      "engines": {
+        "node": ">=22.18.0"
+      }
     },
     "node_modules/hosted-git-info": {
       "version": "10.1.1",
@@ -2257,9 +2186,9 @@
       }
     },
     "node_modules/html-entities": {
-      "version": "2.6.0",
-      "resolved": "https://registry.npmjs.org/html-entities/-/html-entities-2.6.0.tgz",
-      "integrity": "sha512-kig+rMn/QOVRvr7c86gQ8lWXq+Hkv6CbAH1hLu+RG338StTpE8Z0b44SDVaqVu7HGKf27frdmUYEs9hTUX/cLQ==",
+      "version": "2.6.1",
+      "resolved": "https://registry.npmjs.org/html-entities/-/html-entities-2.6.1.tgz",
+      "integrity": "sha512-mmxyZh6DfbtWaS80qiA4FmM74U9SxM72m/MYy27Dz4B/VL2vQ+vIf732aolGGUAlkFlz+yG5YGueGwObLRI06w==",
       "dev": true,
       "funding": [
         {
@@ -2481,9 +2410,9 @@
       "license": "ISC"
     },
     "node_modules/js-yaml": {
-      "version": "5.5.0",
-      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-5.5.0.tgz",
-      "integrity": "sha512-paNr4LFIFPjeeSmwNYdrb8FafLLG/Cr2Af3GjbsHJ5CxIjH4r0c2emlmRdAtpPAieP1gRVzk6buBbVP5gBMGAg==",
+      "version": "5.5.1",
+      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-5.5.1.tgz",
+      "integrity": "sha512-yGfcrUmqLe9gF2XWYmoS05HHltnn8w+OW/F7EYBUXXTnqTRjOcliEcSQ/K4joI5ioKhwkAemxHAnxMNuwT5JLg==",
       "funding": [
         {
           "type": "github",
@@ -2503,9 +2432,9 @@
       }
     },
     "node_modules/jsdoc-type-pratt-parser": {
-      "version": "9.5.0",
-      "resolved": "https://registry.npmjs.org/jsdoc-type-pratt-parser/-/jsdoc-type-pratt-parser-9.5.0.tgz",
-      "integrity": "sha512-Qu/AuBJocEUhxq187P4Ud7xGBHB+NhtrclSrS7Utkr6uNeeh8BrZ5+Ax/AGe8VXQLGY+4oYgbUp04hY8iGsIWA==",
+      "version": "9.5.1",
+      "resolved": "https://registry.npmjs.org/jsdoc-type-pratt-parser/-/jsdoc-type-pratt-parser-9.5.1.tgz",
+      "integrity": "sha512-kdYJpnvQhLMYvnVVvRjn8SC/o/7bBF3sh6L+ByjLcmc+14XTAZSjJYrIUP8QFcbbhQmwPWzIWTOEHcUoXaiO3A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -2586,9 +2515,9 @@
       }
     },
     "node_modules/katex": {
-      "version": "0.16.47",
-      "resolved": "https://registry.npmjs.org/katex/-/katex-0.16.47.tgz",
-      "integrity": "sha512-Eeo8Ys1doU1z+x8AZsPpQu+p/QcZBI5PeOo7QGQdy2x2m0MU/hYagBbGOmXwr5KVbEfVuWv9LpnQWeehogurjg==",
+      "version": "0.18.2",
+      "resolved": "https://registry.npmjs.org/katex/-/katex-0.18.2.tgz",
+      "integrity": "sha512-3snve4y0SXTMequLim1FMiPvLGElySam0blN5xQZBqEY3lOJz1TnuaaiugnBZBqHzlSAGmFTYL7MCQkORuLKCA==",
       "funding": [
         "https://opencollective.com/katex",
         "https://github.com/sponsors/katex"
@@ -2626,9 +2555,9 @@
       }
     },
     "node_modules/linkify-it": {
-      "version": "6.1.0",
-      "resolved": "https://registry.npmjs.org/linkify-it/-/linkify-it-6.1.0.tgz",
-      "integrity": "sha512-wJ/TwpSDTLepCrQoYWYIExIKg5Zchex2Nn5yk2mFnB+6PtdkHtyLx742md9csRjjOnGkKIS/RrbY7l8D6gT9Vw==",
+      "version": "6.1.2",
+      "resolved": "https://registry.npmjs.org/linkify-it/-/linkify-it-6.1.2.tgz",
+      "integrity": "sha512-cSnsAHdN6l53Dnq8OWZhivjOtShE/c39QDt891RYmA8KLN9Wt8szHE63V8Z7b2tTADnFnp5/i/Y07DHRzEUnTQ==",
       "funding": [
         {
           "type": "github",
@@ -2668,9 +2597,9 @@
       "license": "MIT"
     },
     "node_modules/lru-cache": {
-      "version": "11.5.3",
-      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.3.tgz",
-      "integrity": "sha512-U4N8FgzmWxc8k1VH8Kr6lQg18U7Fjvby6wXHVRX/ZZ7IwWbRMgrRbP0Wrb5q5NVinryp4SQampHKdvtecItxUg==",
+      "version": "11.6.6",
+      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.6.6.tgz",
+      "integrity": "sha512-Heyr7jU6mBSH7OHibrSrq9YqnGbWmIoYpJgGwhht+5bKBRHK1yPNf/OFk+1MnWTewID1IoALBqctcte5zvu/Kw==",
       "dev": true,
       "license": "BlueOak-1.0.0",
       "engines": {
@@ -2769,14 +2698,14 @@
       }
     },
     "node_modules/markdownlint-cli2": {
-      "version": "0.24.2",
-      "resolved": "https://registry.npmjs.org/markdownlint-cli2/-/markdownlint-cli2-0.24.2.tgz",
-      "integrity": "sha512-bgxzhJkgR7t2puRgePHZYVqKzC90etPzxOC+9ZNATjAVJB2zs7EAolfF1inVsrkgYN+ykVIHIxk0WypG2VVLZA==",
+      "version": "0.25.0",
+      "resolved": "https://registry.npmjs.org/markdownlint-cli2/-/markdownlint-cli2-0.25.0.tgz",
+      "integrity": "sha512-+Gka+mNxfqZGTimFEfV+dhMUMwVS8yiDJvA7AvKuwt9Y1CIpKSlhb16Kh2JjnZ7LHuddgf0bqv5m9Af3knahRA==",
       "license": "MIT",
       "peer": true,
       "dependencies": {
         "globby": "16.2.4",
-        "js-yaml": "5.5.0",
+        "js-yaml": "5.5.1",
         "jsonc-parser": "3.3.1",
         "jsonpointer": "5.0.1",
         "markdown-it": "15.0.3",
@@ -2918,9 +2847,9 @@
       }
     },
     "node_modules/mdn-data": {
-      "version": "2.37.2",
-      "resolved": "https://registry.npmjs.org/mdn-data/-/mdn-data-2.37.2.tgz",
-      "integrity": "sha512-rz9YOBGItdSbe7HcSArUbhiAv4SB/4DKRYg96CSFS2CcIYMbUvBtZlzA1NCbk2AdgbmYwMqwNblLpR441lLeiQ==",
+      "version": "2.38.1",
+      "resolved": "https://registry.npmjs.org/mdn-data/-/mdn-data-2.38.1.tgz",
+      "integrity": "sha512-Szm3orFLXzfE0+i+lTqxl37von6JY7Du5PRj7Lw6ScS4NiLVK5565eWJ9JkpImJ26OWkXXgX6r4Q51SZYcLHCw==",
       "dev": true,
       "license": "CC0-1.0"
     },
@@ -3510,16 +3439,17 @@
       }
     },
     "node_modules/minimatch": {
-      "version": "10.2.6",
-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-10.2.6.tgz",
-      "integrity": "sha512-vpLQEs+VLCr1nU0BXS07maYoFwlDAH0gngQuuttxIwutDFEMHq2blX+8vpgxDdK3J1PwjCJiep77OitTZ4Ll1A==",
+      "version": "11.0.22",
+      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.22.tgz",
+      "integrity": "sha512-1/hfIjxy9W/DwrhEJSixQiEok82IMlLFK8Wsov3AkQrDz4nYD2jkRhSApxw0enJAodDGUf6Z14aS0IFj5f9SxA==",
       "dev": true,
       "license": "BlueOak-1.0.0",
       "dependencies": {
-        "brace-expansion": "^5.0.8"
+        "@isaacs/nonrecursive-glob-match": "^1.1.10",
+        "brace-expansion": "^5.1.6"
       },
       "engines": {
-        "node": "18 || 20 || >=22"
+        "node": "20 || >=22"
       },
       "funding": {
         "url": "https://github.com/sponsors/isaacs"
@@ -3539,9 +3469,9 @@
       "license": "MIT"
     },
     "node_modules/node-releases": {
-      "version": "2.0.65",
-      "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.65.tgz",
-      "integrity": "sha512-PfvofsGQ+MiOQIPkX9fU8ELUWmy5zL74CdQaph/ismKszfFkfwXaw0cGiwbwym2hT9k5+mdyl8O5WQ1MD8EHmA==",
+      "version": "2.0.71",
+      "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.71.tgz",
+      "integrity": "sha512-cStaBkGexA4a3nKGgUOEwSMTmRkRtj6KQGFAPpa/erYWTA72Hkc63mAP1pAC+TA96cdXdGbX5mKDojzdqRR1Kg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -3707,9 +3637,9 @@
       }
     },
     "node_modules/p-map": {
-      "version": "7.1.1",
-      "resolved": "https://registry.npmjs.org/p-map/-/p-map-7.1.1.tgz",
-      "integrity": "sha512-6Lh3jQPLthYujSrlw6ccWXBGZTkoTCz27Hd92g79LH/kjAbgoEu0t442cCCNbegPSJsA0lwDX8z0bcKtkpA32g==",
+      "version": "7.1.2",
+      "resolved": "https://registry.npmjs.org/p-map/-/p-map-7.1.2.tgz",
+      "integrity": "sha512-pwkZBFsy3HUZPeQjWLqYeSxW7tZS+3sCitdRIaEgnib19IJOsZIlNfsKr7yHr9pYpJQTbTkzboRLvngjgjv7ag==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -3848,13 +3778,13 @@
       }
     },
     "node_modules/playwright": {
-      "version": "1.65.0",
-      "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.65.0.tgz",
-      "integrity": "sha512-F3AMWcR44qMBt4kq+6Kb6mX7bjGXshktKFOPULd7reED6ZJWevjbNRqysP7q+AATE9kdPEZBibex1BYsvpVoeA==",
+      "version": "1.65.2",
+      "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.65.2.tgz",
+      "integrity": "sha512-Bfg9lfUnqknFzjWrvz2GMckl656TWYwDHiR+T8MQK1V+Sp1D+ODuxpcsnMQ31BYH+LBiKs6kXRMInesqO8F41w==",
       "dev": true,
       "license": "Apache-2.0",
       "dependencies": {
-        "playwright-core": "1.65.0"
+        "playwright-core": "1.65.2"
       },
       "bin": {
         "playwright": "cli.js"
@@ -3864,9 +3794,9 @@
       }
     },
     "node_modules/playwright-core": {
-      "version": "1.65.0",
-      "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.65.0.tgz",
-      "integrity": "sha512-vNSKgH6YqtN7cdT/L334zo0a+YwkrpicyrHJlWWPIm/Q+Nn2SWInil01oT0mbu96U4GgoRtCYQD9CzJQgju+lA==",
+      "version": "1.65.2",
+      "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.65.2.tgz",
+      "integrity": "sha512-aHu9F46Mx5ha9iiB+VLZMUUtex3PBw4am9MHptc0IXaJhz++6YXsH96eEyThwCwMkIUiB8TdZcwXqnb3xKDzmA==",
       "dev": true,
       "license": "Apache-2.0",
       "bin": {
@@ -3942,25 +3872,18 @@
       }
     },
     "node_modules/qified": {
-      "version": "0.10.1",
-      "resolved": "https://registry.npmjs.org/qified/-/qified-0.10.1.tgz",
-      "integrity": "sha512-+Owyggi9IxT1ePKGafcI87ubSmxol6smwJ+RAHDQlx9+9cPwFWDiKFFCPuWhr9ignlGpZ9vDQLw67N4dcTVFEA==",
+      "version": "0.13.4",
+      "resolved": "https://registry.npmjs.org/qified/-/qified-0.13.4.tgz",
+      "integrity": "sha512-LaDq8WI96p84Ep/TLtUevOKqrf5SNG1F/tGWIqNvWXpJVUoxED4BFYEs0aPxqDGTkHhp8flRhVzIEiO7F9GOPA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "hookified": "^2.1.1"
+        "hookified": "^3.3.0"
       },
       "engines": {
-        "node": ">=20"
+        "node": ">=22"
       }
     },
-    "node_modules/qified/node_modules/hookified": {
-      "version": "2.2.0",
-      "resolved": "https://registry.npmjs.org/hookified/-/hookified-2.2.0.tgz",
-      "integrity": "sha512-p/LgFzRN5FeoD3DLS6bkUapeye6E4SI6yJs6KetENd18S+FBthqYq2amJUWpt5z0EQwwHemidjY5OqJGEKm5uA==",
-      "dev": true,
-      "license": "MIT"
-    },
     "node_modules/queue-microtask": {
       "version": "1.2.3",
       "resolved": "https://registry.npmjs.org/queue-microtask/-/queue-microtask-1.2.3.tgz",
@@ -4190,9 +4113,9 @@
       }
     },
     "node_modules/source-map-js": {
-      "version": "1.2.4",
-      "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.4.tgz",
-      "integrity": "sha512-J7ZjMvHd9O1fcT/5V09QWaaSl2BbWx3F6O08spde82Namf9UB0GxRVIPiNbVsdKkoizHiSpTodo3vp2bAy91MA==",
+      "version": "1.3.0",
+      "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.3.0.tgz",
+      "integrity": "sha512-pdUVfIWcK0kCgK831ibqkZDcL7I9zljjOu0TQFnA+fiQ6y1CYqYB7RkTOHHO45FGMg5P/Mvk/+4ToQ7gAYAL5Q==",
       "dev": true,
       "license": "BSD-3-Clause",
       "engines": {
@@ -4282,13 +4205,13 @@
       }
     },
     "node_modules/supports-color": {
-      "version": "10.2.2",
-      "resolved": "https://registry.npmjs.org/supports-color/-/supports-color-10.2.2.tgz",
-      "integrity": "sha512-SS+jx45GF1QjgEXQx4NJZV9ImqmO2NPz5FNsIHrsDjh2YsHnawpan7SNQ1o8NuhrbHZy9AZhIoCUiCeaW/C80g==",
+      "version": "11.0.0",
+      "resolved": "https://registry.npmjs.org/supports-color/-/supports-color-11.0.0.tgz",
+      "integrity": "sha512-/zyImLdxhdygBIaVX0xTlQhKaCDLCrm665aqHk8xqK/Pa6k61fL6gwQGQq1k31yNyz6x55PppQgF2DMyPQa5xw==",
       "dev": true,
       "license": "MIT",
       "engines": {
-        "node": ">=18"
+        "node": ">=22"
       },
       "funding": {
         "url": "https://github.com/chalk/supports-color?sponsor=1"
@@ -4311,10 +4234,23 @@
         "url": "https://github.com/chalk/supports-hyperlinks?sponsor=1"
       }
     },
+    "node_modules/supports-hyperlinks/node_modules/supports-color": {
+      "version": "10.2.2",
+      "resolved": "https://registry.npmjs.org/supports-color/-/supports-color-10.2.2.tgz",
+      "integrity": "sha512-SS+jx45GF1QjgEXQx4NJZV9ImqmO2NPz5FNsIHrsDjh2YsHnawpan7SNQ1o8NuhrbHZy9AZhIoCUiCeaW/C80g==",
+      "dev": true,
+      "license": "MIT",
+      "engines": {
+        "node": ">=18"
+      },
+      "funding": {
+        "url": "https://github.com/chalk/supports-color?sponsor=1"
+      }
+    },
     "node_modules/tapable": {
-      "version": "2.3.4",
-      "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.4.tgz",
-      "integrity": "sha512-NHFiWnAbMJxNNpBwiO7jJVGDuqMxT9/oV8v57RR+fgBQShkJil5inGD8/xWy0hjLyHQyX1tu27QANhlz3KBqCg==",
+      "version": "2.3.6",
+      "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.6.tgz",
+      "integrity": "sha512-PLvwBVHOkT+I3o03s88ZTNf9xid1+7kS5qGKxIXUsC8iEfpmvRYCzptLiajDcpbS8tVmMUlAFQk9NdgF1UUQWA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -4465,9 +4401,9 @@
       }
     },
     "node_modules/update-browserslist-db": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.4.0.tgz",
-      "integrity": "sha512-WPJuOnjI9FWDct4fB+ej4Mz8opLaw5CDcZ2t44tFZ0vIQVYWzBhWR3mkixuUj/A7+vY4V9+ApOZ2YYLwdgq46w==",
+      "version": "1.4.1",
+      "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.4.1.tgz",
+      "integrity": "sha512-6wmRjs6dnDMdO/Lez70VsBVHFnnKnhH2klppmVds65i3Pf4U93jaxLp789FgG0lJcAdED7bvxPSK5HFDvbMlzQ==",
       "dev": true,
       "funding": [
         {
@@ -4630,16 +4566,16 @@
       }
     },
     "node_modules/yargs": {
-      "version": "18.0.0",
-      "resolved": "https://registry.npmjs.org/yargs/-/yargs-18.0.0.tgz",
-      "integrity": "sha512-4UEqdc2RYGHZc7Doyqkrqiln3p9X2DZVxaGbwhn2pi7MrRagKaOcIKe8L3OxYcbhXLgLFUS3zAYuQjKBQgmuNg==",
+      "version": "18.2.0",
+      "resolved": "https://registry.npmjs.org/yargs/-/yargs-18.2.0.tgz",
+      "integrity": "sha512-9OpKOLeaoNFecEp7P6iYbzze/5CqWoH7N3SMs/6y1XF4nMvFMspEGZzJ6uFi9MmQwXhyzqYoSEKO3tvA3Z/o2w==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "cliui": "^9.0.1",
         "escalade": "^3.1.1",
         "get-caller-file": "^2.0.5",
-        "string-width": "^7.2.0",
+        "string-width": "^8.2.1",
         "y18n": "^5.0.5",
         "yargs-parser": "^22.0.0"
       },
@@ -4648,33 +4584,15 @@
       }
     },
     "node_modules/yargs-parser": {
-      "version": "22.0.0",
-      "resolved": "https://registry.npmjs.org/yargs-parser/-/yargs-parser-22.0.0.tgz",
-      "integrity": "sha512-rwu/ClNdSMpkSrUb+d6BRsSkLUq1fmfsY6TOpYzTwvwkg1/NRG85KBy3kq++A8LKQwX6lsu+aWad+2khvuXrqw==",
+      "version": "22.0.1",
+      "resolved": "https://registry.npmjs.org/yargs-parser/-/yargs-parser-22.0.1.tgz",
+      "integrity": "sha512-gkUDz4TQOR0uDZku22nSnyeaCEpfoKlTKLGH1T5dpNU25rDX185GjC0y2xupfLAX0V+cxwjAoqREmh9XWqv5vQ==",
       "dev": true,
       "license": "ISC",
       "engines": {
         "node": "^20.19.0 || ^22.12.0 || >=23"
       }
     },
-    "node_modules/yargs/node_modules/string-width": {
-      "version": "7.2.0",
-      "resolved": "https://registry.npmjs.org/string-width/-/string-width-7.2.0.tgz",
-      "integrity": "sha512-tsaTIkKW9b4N+AEj+SVA+WhJzV7/zMhcSu78mLKWSk7cXMOSHsBKFWUs0fWwq8QyK3MgJBQRX6Gbi4kYbdvGkQ==",
-      "dev": true,
-      "license": "MIT",
-      "dependencies": {
-        "emoji-regex": "^10.3.0",
-        "get-east-asian-width": "^1.0.0",
-        "strip-ansi": "^7.1.0"
-      },
-      "engines": {
-        "node": ">=18"
-      },
-      "funding": {
-        "url": "https://github.com/sponsors/sindresorhus"
-      }
-    },
     "node_modules/yocto-queue": {
       "version": "0.1.0",
       "resolved": "https://registry.npmjs.org/yocto-queue/-/yocto-queue-0.1.0.tgz",
diff --git a/pkgs/by-name/ma/markdownlint-cli2/package.nix b/pkgs/by-name/ma/markdownlint-cli2/package.nix
index a7e370531700..8761d540a843 100644
--- a/pkgs/by-name/ma/markdownlint-cli2/package.nix
+++ b/pkgs/by-name/ma/markdownlint-cli2/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "markdownlint-cli2";
-  version = "0.24.2";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "DavidAnson";
     repo = "markdownlint-cli2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9mRNYWYKAPJ4OKuPUd3I4LJ6q6Nnv7drqhLcygH3pZs=";
+    hash = "sha256-6JxCcv3CswlfREauodeT43jGnzqSyvHB53fG8VM/6Pk=";
   };
 
-  npmDepsHash = "sha256-jpzQTU2k9Ehfju+ASs3VjW4yHuxE+2igHm1cJhc6xp8=";
+  npmDepsHash = "sha256-ISZNhTA67W8Q6RoRw9YinAsRH/7w/d1S3bzP5rTjXSs=";
 
   postPatch = ''
     rm -f .npmrc
