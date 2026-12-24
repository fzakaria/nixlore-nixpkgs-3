From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i18next-cli: 1.98.0 -> 1.99.2
Date: Thu, 24 Dec 2026 11:12:49 +0000
Message-ID: <606860.patch.79d3a68e21f6@nixpkgs.nixlore.dev>
In-Reply-To: <606860@nixpkgs.nixlore.dev>
References: <606860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606860/commits/79d3a68e21f691a78f1a3cb87d4a8ee5f63c6652
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i1/i18next-cli/package-lock.json | 1405 ++++++++---------
 pkgs/by-name/i1/i18next-cli/package.nix       |    6 +-
 2 files changed, 691 insertions(+), 720 deletions(-)

diff --git a/pkgs/by-name/i1/i18next-cli/package-lock.json b/pkgs/by-name/i1/i18next-cli/package-lock.json
index 7991b10af96a..a95aaea21945 100644
--- a/pkgs/by-name/i1/i18next-cli/package-lock.json
+++ b/pkgs/by-name/i1/i18next-cli/package-lock.json
@@ -1,24 +1,24 @@
 {
   "name": "i18next-cli",
-  "version": "1.98.0",
+  "version": "1.99.2",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "i18next-cli",
-      "version": "1.98.0",
+      "version": "1.99.2",
       "license": "MIT",
       "dependencies": {
         "@croct/json5-parser": "^0.2.2",
-        "@formatjs/icu-messageformat-parser": "3.5.23",
-        "@inquirer/confirm": "6.4.0",
-        "@inquirer/input": "5.2.0",
-        "@inquirer/password": "5.3.0",
-        "@inquirer/select": "5.3.0",
-        "@swc/core": "1.16.22",
-        "chokidar": "^5.0.0",
-        "commander": "15.1.0",
-        "glob": "14.0.6",
+        "@formatjs/icu-messageformat-parser": "^3.5.23",
+        "@inquirer/confirm": "^8.0.1",
+        "@inquirer/input": "^7.0.1",
+        "@inquirer/password": "^7.0.1",
+        "@inquirer/select": "^7.0.1",
+        "@swc/core": "^1.16.22",
+        "chokidar": "^6.0.1",
+        "commander": "^15.1.0",
+        "glob": "^15.0.8",
         "html-parse-stringify": "^4.0.1",
         "i18next": "^27.0.1",
         "i18next-resources-for-ts": "^2.1.2",
@@ -26,8 +26,8 @@
         "jsonc-parser": "^3.3.1",
         "magic-string": "^1.4.5",
         "messageformat": "^4.1.0",
-        "minimatch": "11.0.9",
-        "nano-spawn": "3.0.0",
+        "minimatch": "^11.0.13",
+        "nano-spawn": "^3.0.0",
         "react-i18next": "^18.0.0",
         "yaml": "^2.9.1",
         "yocto-spinner": "^1.2.2"
@@ -36,33 +36,33 @@
         "i18next-cli": "dist/esm/cli.js"
       },
       "devDependencies": {
-        "@rollup/plugin-replace": "^6.0.3",
-        "@rollup/plugin-terser": "^1.0.2",
-        "@rollup/plugin-typescript": "^12.3.1",
+        "@rollup/plugin-replace": "^6.1.0",
+        "@rollup/plugin-terser": "^1.1.0",
+        "@rollup/plugin-typescript": "^12.4.0",
         "@types/inquirer": "^9.0.10",
         "@types/node": "^26.6.6",
         "@types/react": "^19.3.0",
-        "@typescript-eslint/parser": "8.73.0",
-        "@vitest/coverage-v8": "5.1.1",
-        "eslint": "10.15.0",
+        "@typescript-eslint/parser": "8.76.0",
+        "@vitest/coverage-v8": "5.1.2",
+        "eslint": "10.17.0",
         "eslint-import-resolver-typescript": "^4.4.5",
-        "eslint-plugin-import-x": "4.18.1",
+        "eslint-plugin-import-x": "4.20.3",
         "memfs": "4.80.1",
         "neostandard": "^0.14.1",
         "react": "^19.3.1",
-        "rollup": "4.68.7",
+        "rollup": "5.0.2",
         "typescript": "^6.0.3",
         "unplugin-swc": "^2.0.0",
-        "vitest": "5.1.1"
+        "vitest": "5.1.2"
       },
       "engines": {
         "node": ">=22"
       }
     },
     "node_modules/@babel/helper-string-parser": {
-      "version": "7.29.17",
-      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.17.tgz",
-      "integrity": "sha512-iY5lvqFhfgMXp4o4zWads4NvQZXizBxzCoADPOgFMcMwk1XefAdBJbc9i1y94aflY57lokjOjRTa3AOOW9R7BQ==",
+      "version": "7.29.20",
+      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.20.tgz",
+      "integrity": "sha512-sPRQqeKNPZPktD7DhGmytVyH0Ay2SSAMww5db18ElaHSYjeQAJU6sDteBQSNRK9lJyOMPReVD5AzsFDAE2vhew==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -70,9 +70,9 @@
       }
     },
     "node_modules/@babel/helper-validator-identifier": {
-      "version": "7.29.17",
-      "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.17.tgz",
-      "integrity": "sha512-AG+olLB+teKhkQ2WYJeaZqJwNLjtWTz1waQIP/tEYITzVzpdHLP7IXx2c/bH2JTsNCgvWlkqdCv91xcb8lul8Q==",
+      "version": "7.29.20",
+      "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.20.tgz",
+      "integrity": "sha512-k1kpe/n+l8pQW3pgxjRZQbnesfk1DSQpVV7pQ98VEe0EtK4LD79cFg576z6epzA/5WsKv5Gm866TD2tkH2+kvA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -80,13 +80,13 @@
       }
     },
     "node_modules/@babel/parser": {
-      "version": "7.29.19",
-      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.19.tgz",
-      "integrity": "sha512-zLFoY8ICIT25yZLAN+y6TwE6B2tCqS0N68EKlsIIaF+7l2uYt10aytozcrz8rd3NIyYSJmDPw1cGmsHj0ePprg==",
+      "version": "7.29.21",
+      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.21.tgz",
+      "integrity": "sha512-PBD4t1z/yythmTKxpfqMBzoILri96GfWiGk/oB9N6D9dRdX+8MRgv7SWuS2JKGMgqzPv8OmCRjQndxa0y9km7Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/types": "^7.29.18"
+        "@babel/types": "^7.29.20"
       },
       "bin": {
         "parser": "bin/babel-parser.js"
@@ -96,23 +96,23 @@
       }
     },
     "node_modules/@babel/runtime": {
-      "version": "7.29.19",
-      "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.19.tgz",
-      "integrity": "sha512-+JezpAGYSxs8/Yd+4fNxF/LkLzqd/YXn6RGpTsU4peX1EhXkUUYJ/A4fgEDh74BRCaznV/1jaN7ovUS+xN/Hbg==",
+      "version": "7.29.20",
+      "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.20.tgz",
+      "integrity": "sha512-Q7uQeXR2XfuvErVZpkPQR71QDIuQ7jNCDgERD8JWLWyREcNj3MGHnt8DMstJPlCnwx5SwNcDsg7ZB/5GqcW+LQ==",
       "license": "MIT",
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/types": {
-      "version": "7.29.18",
-      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.18.tgz",
-      "integrity": "sha512-mE7CnaDw8d6YZeACu9N6OVAI/XJ0G4QmWGBfQ0jC+1UOvZheAwPeygLhDZ1sCce9lR4q/NuCfa4r6Jqs86Mgcg==",
+      "version": "7.29.20",
+      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.20.tgz",
+      "integrity": "sha512-Ba/6lOf3owPUZdMZL2e28M8VRCJ9MTC8Kni0sIdTAneihvp+frPRIuVDBMktmpx2Wpk74ZH7OYQ+SZq+KN58Kg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-string-parser": "^7.29.17",
-        "@babel/helper-validator-identifier": "^7.29.17"
+        "@babel/helper-string-parser": "^7.29.20",
+        "@babel/helper-validator-identifier": "^7.29.20"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -129,26 +129,26 @@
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
@@ -367,22 +367,22 @@
       }
     },
     "node_modules/@inquirer/ansi": {
-      "version": "2.1.2",
-      "resolved": "https://registry.npmjs.org/@inquirer/ansi/-/ansi-2.1.2.tgz",
-      "integrity": "sha512-gs91nc/KlpNAEWKdSrxZ+Sqwv/IxWMXvGkORdr0gmAz1eDre1o9Y7RCusRMS78TvUyNGiy+nPjQpIsMk2FDZfg==",
+      "version": "3.0.0",
+      "resolved": "https://registry.npmjs.org/@inquirer/ansi/-/ansi-3.0.0.tgz",
+      "integrity": "sha512-8pNussqb3nGqsQsCVy88QFufzJ6rd+S0oVbyGgAEnADlUgUGK2pmZa+jTKGLKLeaklgybN9e28ADhccrT/TAgQ==",
       "license": "MIT",
       "engines": {
-        "node": ">=23.5.0 || ^22.13.0 || ^20.17.0"
+        "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
       }
     },
     "node_modules/@inquirer/confirm": {
-      "version": "6.4.0",
-      "resolved": "https://registry.npmjs.org/@inquirer/confirm/-/confirm-6.4.0.tgz",
-      "integrity": "sha512-+DCZxrOF01Q/1SzTQkgycAQPS/Jf+Yol0h1P/MVmopukTsxGOu1h/LKqf30y0eHKFZYYrgUMVhGDhEbPmSPi9A==",
+      "version": "8.0.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/confirm/-/confirm-8.0.2.tgz",
+      "integrity": "sha512-ez96ua+vqCUyyy6sGGxNzzCCqT2FXf9duP4cqzAw6YmLcDIEIamM9QqE97ONmiTwmKR6vY6QTL1GPwuCrZDQZg==",
       "license": "MIT",
       "dependencies": {
-        "@inquirer/core": "^12.1.0",
-        "@inquirer/type": "4.3.0"
+        "@inquirer/core": "^14.0.2",
+        "@inquirer/type": "5.1.0"
       },
       "engines": {
         "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
@@ -397,39 +397,22 @@
       }
     },
     "node_modules/@inquirer/core": {
-      "version": "12.1.2",
-      "resolved": "https://registry.npmjs.org/@inquirer/core/-/core-12.1.2.tgz",
-      "integrity": "sha512-nKOyNA7cimSDAxFP0P4kl4cOpt1FsGghAlh/PQBoHoz4tKmg9PWhlGD2OEJMuZevR3g8X4SVNrIo7Z6iRzCC4Q==",
+      "version": "14.0.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/core/-/core-14.0.2.tgz",
+      "integrity": "sha512-kli7pNyAtLbFd9Yl8cdQ9BTVzLQQgeDmOHUwaV2NCW+6uUp96QPPrvHtceSxH2STeWdMMT2B4acujIQDXXQYZw==",
       "license": "MIT",
       "dependencies": {
-        "@inquirer/ansi": "^2.1.2",
-        "@inquirer/figures": "^2.1.1",
-        "@inquirer/type": "4.3.2",
+        "@inquirer/ansi": "^3.0.0",
+        "@inquirer/figures": "^3.0.0",
+        "@inquirer/type": "5.1.0",
         "cli-width": "^4.1.0",
         "fast-string-width": "^3.0.2",
         "fast-wrap-ansi": "^0.2.0",
-        "mute-stream": "^3.0.0",
+        "mute-stream": "^4.0.0",
         "signal-exit": "^4.1.0"
       },
       "engines": {
-        "node": ">=23.5.0 || ^22.13.0 || ^20.17.0"
-      },
-      "peerDependencies": {
-        "@types/node": ">=18"
-      },
-      "peerDependenciesMeta": {
-        "@types/node": {
-          "optional": true
-        }
-      }
-    },
-    "node_modules/@inquirer/core/node_modules/@inquirer/type": {
-      "version": "4.3.2",
-      "resolved": "https://registry.npmjs.org/@inquirer/type/-/type-4.3.2.tgz",
-      "integrity": "sha512-8qv52TJcz1pUvUcZ4VFJ2xSQQEI3DVbCUJFfVORQ6qAqgb8XaUuNZaZ6ET3D8p9ZBv2dWvNAKPamXNYk+o2vig==",
-      "license": "MIT",
-      "engines": {
-        "node": ">=23.5.0 || ^22.13.0 || ^20.17.0"
+        "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
       },
       "peerDependencies": {
         "@types/node": ">=18"
@@ -441,22 +424,22 @@
       }
     },
     "node_modules/@inquirer/figures": {
-      "version": "2.1.1",
-      "resolved": "https://registry.npmjs.org/@inquirer/figures/-/figures-2.1.1.tgz",
-      "integrity": "sha512-63AOoKi9Wlsd1G+X5dKRg15GzN/WIEf0VghxHkcVn9JswideMlwq40qJMAO3II6JyhpDZPmi3CmVKjwOSYBAmA==",
+      "version": "3.0.0",
+      "resolved": "https://registry.npmjs.org/@inquirer/figures/-/figures-3.0.0.tgz",
+      "integrity": "sha512-ky0IXEptzTbT/z8OhIbk2L/jl3VMHMsdROXZPgMgsrdZQrMaTumKVA9hydmSt9nJnhBTdDKY3yF5u1/0sBJQ4A==",
       "license": "MIT",
       "engines": {
-        "node": ">=23.5.0 || ^22.13.0 || ^20.17.0"
+        "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
       }
     },
     "node_modules/@inquirer/input": {
-      "version": "5.2.0",
-      "resolved": "https://registry.npmjs.org/@inquirer/input/-/input-5.2.0.tgz",
-      "integrity": "sha512-sIUPnN2X7M+7dq3RUd+e9QRacYnM+6B+kSucwQgj5VC5Eo/f+CIr2NyPBumxsViI+wzfokkgop/3x3KfHxNyJw==",
+      "version": "7.0.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/input/-/input-7.0.2.tgz",
+      "integrity": "sha512-K1adXCASOvEGEbmWpju+ZRDtZynGH5Eq+zCHJeMF0XanldrkYDIz4kCJd59uVL4uGfAzi1OIsOLY+dwgANdeKQ==",
       "license": "MIT",
       "dependencies": {
-        "@inquirer/core": "^12.1.0",
-        "@inquirer/type": "4.3.0"
+        "@inquirer/core": "^14.0.2",
+        "@inquirer/type": "5.1.0"
       },
       "engines": {
         "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
@@ -471,14 +454,14 @@
       }
     },
     "node_modules/@inquirer/password": {
-      "version": "5.3.0",
-      "resolved": "https://registry.npmjs.org/@inquirer/password/-/password-5.3.0.tgz",
-      "integrity": "sha512-KVqW4G/UbMK06uBN76xF89JKYC9YBWU7v+Kc2tUwMCO8pg3ASBr0HVabl1KaSqF94O2KiRu8aKx4EicN78PK+A==",
+      "version": "7.0.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/password/-/password-7.0.2.tgz",
+      "integrity": "sha512-MOzVB3zYOHneyyZRHRZ9+owTzQrSYJ/hHrvb6oObo15PtIgp2r5VPS2o7A1j0hKp4NIR7cgPnGwQYrE9NFV8Mg==",
       "license": "MIT",
       "dependencies": {
-        "@inquirer/ansi": "^2.1.0",
-        "@inquirer/core": "^12.1.0",
-        "@inquirer/type": "4.3.0"
+        "@inquirer/ansi": "^3.0.0",
+        "@inquirer/core": "^14.0.2",
+        "@inquirer/type": "5.1.0"
       },
       "engines": {
         "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
@@ -493,15 +476,15 @@
       }
     },
     "node_modules/@inquirer/select": {
-      "version": "5.3.0",
-      "resolved": "https://registry.npmjs.org/@inquirer/select/-/select-5.3.0.tgz",
-      "integrity": "sha512-Fmgfl0qjqCQo+/tjQpgnRXKh5N7/VpYcJh+AlYU2eHmHZLMGUBDzo+Gwc2ODzWJfXNRZmgaMhz4qULcO/C/rXg==",
+      "version": "7.0.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/select/-/select-7.0.2.tgz",
+      "integrity": "sha512-XDMYOGV934MhdivTSVxd8tzak5tiKq8ML6HThfFhROzQFfI1mBRUG+Ifm/JOIPHR4NML2YIplBXEgv69iU+iuQ==",
       "license": "MIT",
       "dependencies": {
-        "@inquirer/ansi": "^2.1.0",
-        "@inquirer/core": "^12.1.0",
-        "@inquirer/figures": "^2.1.0",
-        "@inquirer/type": "4.3.0"
+        "@inquirer/ansi": "^3.0.0",
+        "@inquirer/core": "^14.0.2",
+        "@inquirer/figures": "^3.0.0",
+        "@inquirer/type": "5.1.0"
       },
       "engines": {
         "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
@@ -516,9 +499,9 @@
       }
     },
     "node_modules/@inquirer/type": {
-      "version": "4.3.0",
-      "resolved": "https://registry.npmjs.org/@inquirer/type/-/type-4.3.0.tgz",
-      "integrity": "sha512-/IA8q2nyjgyl0NGSjqiRXB8gh3We7Pzx9C0c+6Zoolu905jFc79anerrUG7+n65+qs310DRK43yi2WDI8nY59A==",
+      "version": "5.1.0",
+      "resolved": "https://registry.npmjs.org/@inquirer/type/-/type-5.1.0.tgz",
+      "integrity": "sha512-6GiRugio+hNwfI5Y+qWSh0zYASS1lIHk375187xFJOQO6YDWOXaJH6ZlG+tVCGeRXL0OdGVpGy1UaG+jqKhVzQ==",
       "license": "MIT",
       "engines": {
         "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
@@ -533,9 +516,9 @@
       }
     },
     "node_modules/@isaacs/nonrecursive-glob-match": {
-      "version": "1.1.0",
-      "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.0.tgz",
-      "integrity": "sha512-GPm/Dbvk5RLmhRnxXIa7nTpK0xtl4E0wj0MslsuNiJ1FIROU+2+9lgUC/dgF7Ey4QCWhfEsgxilMRMCdHPfDfw==",
+      "version": "1.1.10",
+      "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.10.tgz",
+      "integrity": "sha512-pQMvZGBgtTvvolXXMI9LP5wlvBWgSXYV9tsjn46E7oh6+LSm+xKCLwBEGblk6XUlyjcbKd1m4khoIwaiMCXs+w==",
       "license": "BlueOak-1.0.0"
     },
     "node_modules/@jridgewell/gen-mapping": {
@@ -1046,6 +1029,26 @@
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
@@ -1054,9 +1057,9 @@
       "license": "MIT"
     },
     "node_modules/@oxc-project/types": {
-      "version": "0.161.0",
-      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.161.0.tgz",
-      "integrity": "sha512-9vJdwWhmlmA/bqykS4fdREI7aDvCjoYucXAB8ARsIZWFLx/1NeNXhTPgQab6ZuDp99exJXBlY1mY/oJf7rXYqg==",
+      "version": "0.164.0",
+      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.164.0.tgz",
+      "integrity": "sha512-1JjEcP70HexWwqyVcprAljkmeuPuX455ayiUrqnbXEt3NeN/N0+qxCkln3Gywccyd625TfmrqY3nwoLyKO6r6g==",
       "dev": true,
       "license": "MIT",
       "peer": true,
@@ -1065,9 +1068,9 @@
       }
     },
     "node_modules/@rolldown/binding-android-arm-eabi": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.4.0.tgz",
-      "integrity": "sha512-XvouOmCwiV6erLhn4u3gtzT3RE/tXmtG+0HS4r7t1sbUmSLzK4ZUsi8/dexfb/jGEgmjdh+9vWjsOz6pjpHw0Q==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.6.0.tgz",
+      "integrity": "sha512-YMjMgmqf/nk+tzo2uKPmggduG4Ep9PU55Q9neFpo1b22ptLEl0+Ojww4pPh9uFaI7En7ylfX/RUh9WU6RBGq6w==",
       "cpu": [
         "arm"
       ],
@@ -1083,9 +1086,9 @@
       }
     },
     "node_modules/@rolldown/binding-android-arm64": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.4.0.tgz",
-      "integrity": "sha512-Yp+iVZ3jPyljcLjH+0uJvcWZ4Gn92+hSoWyEJ76YL7LlPT1D5jxIdhi7tFdAJcszVVHn0bE3XnjWtoeMrQnGjA==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.6.0.tgz",
+      "integrity": "sha512-Arp/Q73KCgnKzor/mYxJe7+Ev3d6aO+hdkK18DdILNRANJ+13MuE5GW6b1msPa56Glselr+WIIMIgvWswbGuMg==",
       "cpu": [
         "arm64"
       ],
@@ -1101,9 +1104,9 @@
       }
     },
     "node_modules/@rolldown/binding-darwin-arm64": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.4.0.tgz",
-      "integrity": "sha512-vROGxLbehwpEJznzoVmAt6unArrRCBVTXAaBnldxHCASDhenMULoPjqZzkWwnQ3/20C/pERj/adTTr9PQynl6w==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.6.0.tgz",
+      "integrity": "sha512-kUcrlr6013TFzjkM4tcZfPFRERTn2RsGgrOjdxCCPrp1Qnx1DXN3fwAQDAtfO7i2KzpzcnVc90YSeI3/8KHGhQ==",
       "cpu": [
         "arm64"
       ],
@@ -1119,9 +1122,9 @@
       }
     },
     "node_modules/@rolldown/binding-darwin-x64": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.4.0.tgz",
-      "integrity": "sha512-A12NhHpNYUBQn6zyQ3Di58VvGdcJID2Knd0+fjOiEA9AnOYl/A4D61skc/J/2DNU4XUB6v59ALhuJQwPUFxXXw==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.6.0.tgz",
+      "integrity": "sha512-3yNPT2FTwiEBdkevHdXKtP8a0Q6voIUrSQFPEoljKSPJYEUZybGKkWM1sOxbkpC7MxGKEfx7QjIZN0Fjd1KQWA==",
       "cpu": [
         "x64"
       ],
@@ -1137,9 +1140,9 @@
       }
     },
     "node_modules/@rolldown/binding-freebsd-x64": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.4.0.tgz",
-      "integrity": "sha512-JQEGbCIyh3JiOZwWd4R4AJUSo0g6f4jdsJIkgFizVqw/57rc8j4a3VAw8gJUehSXTH0ZDPSUJWTvuexqZj63lQ==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.6.0.tgz",
+      "integrity": "sha512-76kz89+iJAc5BsCB9/l1+uD0/OcTAEs2sfYD5chqZzYI8Ndpt8omRYrh5PkXfx7ZGtdLj/0QAPOSvMEKiTnVYA==",
       "cpu": [
         "x64"
       ],
@@ -1155,9 +1158,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-arm-gnueabihf": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.4.0.tgz",
-      "integrity": "sha512-uIqIOaVL+fXepn9456vCfc6kd1Vej9juCiQHP55tifjtKOvl6k4zVTeEUNcJUHXCSSmDgcTuvMtQU8o9SaDQrQ==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.6.0.tgz",
+      "integrity": "sha512-8cKhSRoBx+lZlsSC2wLmxFYRZTdhFL9i2nbmX7X87yV3q0684LJuV/BGLXfegeLq5UDY4I4aaEiMkx3hRaZhlw==",
       "cpu": [
         "arm"
       ],
@@ -1173,9 +1176,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-arm64-gnu": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.4.0.tgz",
-      "integrity": "sha512-OLLIjbthXdV25tvt0t/Jg1lOQb3BIIBRd3FwBpIR8w5pLJW5RkWwEEU6izcmh8kTBFOz79MKukqNrt5BNuYLCw==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.6.0.tgz",
+      "integrity": "sha512-UqQU5+Sb1Pz69Owl0aOWPFy0d1n3HAKM5aVATw2nH3IpoZkfMi96p5vJRtjJxEPfPRaA3v5Kdku1ExbeM7lG0A==",
       "cpu": [
         "arm64"
       ],
@@ -1194,9 +1197,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-arm64-musl": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.4.0.tgz",
-      "integrity": "sha512-m82cq/8eVjEwNHiqY50PWlMUH7H41PJVuj4B5i6oHjRLvst5uelqfE4ssd+pOcRW0bFn4cyzZ50gXimZghlwSg==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.6.0.tgz",
+      "integrity": "sha512-i1FzHA/zY03Ri01exOVOjfDEGn2agbJFWcVjUdr13dGHfoLk6L4O/sN/3eyBBhtFJkPamKYols5Z2fIFk7GonA==",
       "cpu": [
         "arm64"
       ],
@@ -1215,9 +1218,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-ppc64-gnu": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.4.0.tgz",
-      "integrity": "sha512-PE0c4F0YSFEu8Ce0QnCoI63gtFQqT2WrJM2PGN3lcR0iXL6CNLMx9h2NrGf4nOWurIvjKBUx8SJ0ol11jNvj+Q==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.6.0.tgz",
+      "integrity": "sha512-2Yj9aJhXZUXjg832eLgdqx1MFqsLWLC0285bJOPDk8xywNaDMqUo+hDhglwDA0/sj25U0RzB7wGZBxbHGWKxug==",
       "cpu": [
         "ppc64"
       ],
@@ -1236,9 +1239,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-s390x-gnu": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.4.0.tgz",
-      "integrity": "sha512-dZdyz6Jopus+HPoGUnFu+y2zJoBdueWw+WV1B3nOaKi//sUnxp6gjLNYlb/srfPnFR/aSX4n3JbdhclzZgDRDA==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.6.0.tgz",
+      "integrity": "sha512-t3ULUwmiMOnCY/g7FlqGJMbjiNZ0L0JcwD9LKQfo+UOVgC2EYStbptS7E0CkyquNAv1RuVISfLgjkLyNo9KIlw==",
       "cpu": [
         "s390x"
       ],
@@ -1257,9 +1260,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-x64-gnu": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.4.0.tgz",
-      "integrity": "sha512-ORhO42q6+vHmpu9jns2WB3WoBYGLJLJYqtFJLRow0J+WqdGls0W6WTfYIPS6U0/j4JRzkcdH/KEAi1Pa83mcjQ==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.6.0.tgz",
+      "integrity": "sha512-Y9Re7e4aVfA/lfgVMbbMb9+D2d4kZzqnIz1EpfM38anIuz2fE1TkJt+143oXY7qvOk+lyVBxljBXWaWRdUZlCg==",
       "cpu": [
         "x64"
       ],
@@ -1278,9 +1281,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-x64-musl": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.4.0.tgz",
-      "integrity": "sha512-7vfFdVAExGFf2Kh9RDJKtID/M/p/BDohXjWXHonANmFu+cPgYqpTFjsm7KgBkKnBo1LYcz4yTn1QISl+W9GGzw==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.6.0.tgz",
+      "integrity": "sha512-OxehJv+vK1JmD950aDJ60SdunzRWgXs3CEu0L7TSObEN9KLfK6ivszN2t7U+Yyd5oFK7ltkkfd3IAdio5triJw==",
       "cpu": [
         "x64"
       ],
@@ -1299,9 +1302,9 @@
       }
     },
     "node_modules/@rolldown/binding-openharmony-arm64": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.4.0.tgz",
-      "integrity": "sha512-xR9cPk5OrPYlvVfbnI9VdomeeGweeuVAlcZ+KepplkhRkmG3+ySWW7tAvdPCfH0qXprZUSYUrK5zeGH8/YsyEw==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.6.0.tgz",
+      "integrity": "sha512-RaxEZO6i52uiwpySyPtHtt+5piyxCGuK+3wKiR79rYpEa8S0/4ckQ4589m8yhRZuRWuZo8JsmfhT/LDF8GbLCA==",
       "cpu": [
         "arm64"
       ],
@@ -1317,9 +1320,9 @@
       }
     },
     "node_modules/@rolldown/binding-wasm32-wasi": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-wasm32-wasi/-/binding-wasm32-wasi-1.4.0.tgz",
-      "integrity": "sha512-Bi7qc/VJz4duyeXTJ1nI0HO/D+maonNcInrCFx3llXWWVJvZWRWpWUPNnGcdmf9X+cZtX0vJaFWC7dVUKFGpvw==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-wasm32-wasi/-/binding-wasm32-wasi-1.6.0.tgz",
+      "integrity": "sha512-YNbCfRtylAMEQkflmrQoUXmkmJ1lURu/Fm7SWHw3Pb3ZRhnFiOc4Ma+57/qHGF2tiQfOW/3J7gUk6xHpzw1Maw==",
       "cpu": [
         "wasm32"
       ],
@@ -1328,16 +1331,16 @@
       "optional": true,
       "peer": true,
       "dependencies": {
-        "@oxc-project/types": "0.161.0"
+        "@oxc-project/types": "0.164.0"
       },
       "engines": {
         "node": "^20.19.0 || ^22.13.0 || >=23.5.0"
       }
     },
     "node_modules/@rolldown/binding-win32-arm64-msvc": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.4.0.tgz",
-      "integrity": "sha512-/MMbq8Mi+juPmbS28EBuGF9ehP3iN2ExyxuZFae8msWHV0bOsxGD4/9GS/awOTy351CakTPUMBWRHFXdKYjFgw==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.6.0.tgz",
+      "integrity": "sha512-8sFFBSzh/1HOH31mK2lvjVKsWB/nWS8SpxV/WmaJEsvhr2xQ4umPknatY2vDVPlq/L8om65dGZyRDlnz5gwD1Q==",
       "cpu": [
         "arm64"
       ],
@@ -1353,9 +1356,9 @@
       }
     },
     "node_modules/@rolldown/binding-win32-x64-msvc": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.4.0.tgz",
-      "integrity": "sha512-5o9rlhYacTJjg6lmW/FxDNzVUhXja0OIsEZ0eexT5aauCaFlWu4bv5zCt2ZcXq3Wq2C6RWSEHjBemldmwIOj4A==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.6.0.tgz",
+      "integrity": "sha512-LQWydeQypYkdXkFeOVqhzvqajAsiVGaUdwOSa4lojwYv17SNCpelIPhLeTiZt3suqe8SEk1toilbAw77g3pRAw==",
       "cpu": [
         "x64"
       ],
@@ -1483,9 +1486,9 @@
       }
     },
     "node_modules/@rollup/rollup-android-arm-eabi": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-android-arm-eabi/-/rollup-android-arm-eabi-4.68.7.tgz",
-      "integrity": "sha512-ZL7MgOeMUiBum1bjzzyBotE3DuHVz+UUxcDVlLL7gpdhDM4RpjG4bZOIly7ensIcXw9jhWl7HTIIQ9KsgjykGQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-android-arm-eabi/-/rollup-android-arm-eabi-5.0.2.tgz",
+      "integrity": "sha512-FiC4GJzL2Z1koAyyYVZIWNVqT+rb53Dh4qVJEwPt1lub4ZWqSQ2ZG0E13ut51gjtmYRXcX3l42pPVPI19l0jwg==",
       "cpu": [
         "arm"
       ],
@@ -1497,9 +1500,9 @@
       ]
     },
     "node_modules/@rollup/rollup-android-arm64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-android-arm64/-/rollup-android-arm64-4.68.7.tgz",
-      "integrity": "sha512-cKZ2Hz/xt5DLY/vdUmMXEn3gnjLgwdeB/npHagbdTljLvBE6b/xKcPCcRWTiT0pHeVf8akl5Cb9K7ylRxbtHng==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-android-arm64/-/rollup-android-arm64-5.0.2.tgz",
+      "integrity": "sha512-fikcyw7RFS6FQmU3ccDgImFpQAo47mhs5See3B3jU/7q95XoykZKHF1cZpp/aR/uK6qAU4Br/xNNYy8q2Cunrg==",
       "cpu": [
         "arm64"
       ],
@@ -1511,9 +1514,9 @@
       ]
     },
     "node_modules/@rollup/rollup-android-x64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-android-x64/-/rollup-android-x64-4.68.7.tgz",
-      "integrity": "sha512-P9vs1uCC2drepKKuiXrhY+r7ry/jtDCrBS8SUCYm2Rr7rVTR9eFH6XVAmD9TdfYFlDgRe5r1eH8tLQVuz+l/VA==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-android-x64/-/rollup-android-x64-5.0.2.tgz",
+      "integrity": "sha512-uU6HKYOrOOP7Zx94SFSLGZyhPMpb9S6LQ/tqPqB/7UTOMToguo9niW6cgbKYr1eopz+eFQZPq5eAPrmqpsVtNA==",
       "cpu": [
         "x64"
       ],
@@ -1525,9 +1528,9 @@
       ]
     },
     "node_modules/@rollup/rollup-darwin-arm64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-darwin-arm64/-/rollup-darwin-arm64-4.68.7.tgz",
-      "integrity": "sha512-Lgu2AV7jbOTNNhkQ/OurNm7Snqu1Ux/3y7k8q47fbpPa3q63aIzKKp1xFzax5KH4pcdUzbnX/riuFsxKflsF+g==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-darwin-arm64/-/rollup-darwin-arm64-5.0.2.tgz",
+      "integrity": "sha512-gtGnbx+VSPViZNtwbgq7fbhucuu7xXiZvYzc7vhfG+Djn0JXCcWta1vsEARpHycQYgyk7PsuaVsp4VJbsRi1Qw==",
       "cpu": [
         "arm64"
       ],
@@ -1539,9 +1542,9 @@
       ]
     },
     "node_modules/@rollup/rollup-darwin-x64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-darwin-x64/-/rollup-darwin-x64-4.68.7.tgz",
-      "integrity": "sha512-wKo6rOzla+/3rN8QBqTgcrsQMfyqwa3y14TvCTotLLib/ACWTxX1zWDTYze90s2RWtYiSfTlavHLmZv0Jsafrw==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-darwin-x64/-/rollup-darwin-x64-5.0.2.tgz",
+      "integrity": "sha512-vFZMgN3+OJt5QfhNWLMQdCk3zNd2qlQ/oAq/IdTT4Zbdh4nBUos2UZxPyzlSthchulMUD64wua2dMNARJQNgZg==",
       "cpu": [
         "x64"
       ],
@@ -1553,9 +1556,9 @@
       ]
     },
     "node_modules/@rollup/rollup-freebsd-arm64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-freebsd-arm64/-/rollup-freebsd-arm64-4.68.7.tgz",
-      "integrity": "sha512-vAeCwbFyEu/vBt9O/uHCHJSvwtOpTSssnM/PoZgn8rmvAkS+9ixaUfJZ2IP3ltom+rvpuQQEIEqltPY7qhC9lQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-freebsd-arm64/-/rollup-freebsd-arm64-5.0.2.tgz",
+      "integrity": "sha512-kvQvgGpZ/OWrJdWdFi17OhqZ5Du/iD08m/fREVbVQKAHOvSMd+YBZYKmpycOgRAQO4L7hAxfy/j3jkYs655pww==",
       "cpu": [
         "arm64"
       ],
@@ -1567,9 +1570,9 @@
       ]
     },
     "node_modules/@rollup/rollup-freebsd-x64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-freebsd-x64/-/rollup-freebsd-x64-4.68.7.tgz",
-      "integrity": "sha512-HvjSxOKI+6Si4ytmaoCEpjwDMrH/1s0uWeTAhdE5oXY8/RMI92hCePI/psZuJtY5EHWoT7MfyvTz0HBDZb1ZwQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-freebsd-x64/-/rollup-freebsd-x64-5.0.2.tgz",
+      "integrity": "sha512-FXQAynLuFToRDrxSbZbGFOR4n+bKSVaGEZ6vTwW01JzfjoxucECODtyGihraSvLXM0JA+Fkd+TTaLbgi1FifnA==",
       "cpu": [
         "x64"
       ],
@@ -1581,9 +1584,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-arm-gnueabihf": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm-gnueabihf/-/rollup-linux-arm-gnueabihf-4.68.7.tgz",
-      "integrity": "sha512-nz/Eu1sag3w5gPiKLJhAbKa4D9hUUJpDc9XzKXxGNHZqwgT2AbuVS2e4k9CIoLQp5dPhSN9ntiEVuz2jTzu1Gg==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm-gnueabihf/-/rollup-linux-arm-gnueabihf-5.0.2.tgz",
+      "integrity": "sha512-SEG5gDdWBqRnToDdQH3kmyOdcan+ktqf07SLbx9tNp+TadEQ4qVLulm2KQAvwsfK495rWh+XrZsdRAP0tCBYgQ==",
       "cpu": [
         "arm"
       ],
@@ -1598,9 +1601,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-arm-musleabihf": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm-musleabihf/-/rollup-linux-arm-musleabihf-4.68.7.tgz",
-      "integrity": "sha512-05CEv2G/kI261A1WQBZL8gx6xXULjPfVnTKAkfnV/0uqHeLo+dNEOeUzMaiK/HDGR0Z1Nn7KJjm/34bNbNcfTA==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm-musleabihf/-/rollup-linux-arm-musleabihf-5.0.2.tgz",
+      "integrity": "sha512-ouRB2gleSyyQnViDmtLyVRtzODQtWvbM+rcCNtFCYFBNpV/z19iMtBxw1lyiq4LT3X2Oyko4FFnVLG2mqp/Tfg==",
       "cpu": [
         "arm"
       ],
@@ -1615,9 +1618,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-arm64-gnu": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm64-gnu/-/rollup-linux-arm64-gnu-4.68.7.tgz",
-      "integrity": "sha512-wrqk3EkxQt98lTdiYhjcaWmFHwvKiSgHFi7XmPTSF4X8+uGUTBOAc0CaynEvpUhBgkPRbwASrYoU/5uJPF+LFA==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm64-gnu/-/rollup-linux-arm64-gnu-5.0.2.tgz",
+      "integrity": "sha512-CWDCHNgvbih9wo6al02mVtUpziuGqlyZ8RTIF4dAp0UTHub4xStkVd9pTudNXZQHvedLSuQg39oZtLefXAMWkw==",
       "cpu": [
         "arm64"
       ],
@@ -1632,9 +1635,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-arm64-musl": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm64-musl/-/rollup-linux-arm64-musl-4.68.7.tgz",
-      "integrity": "sha512-DnuEUWvzeSxHxzu5lvrN+I/UzrcQkR/fQ4Bibetdp73Rf7aP0XgFpalSDuHmVWsCLETE+Lrl3GVOqIvFP7rcjw==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-arm64-musl/-/rollup-linux-arm64-musl-5.0.2.tgz",
+      "integrity": "sha512-nUzqUM1TRt7R0bKj4Eun7rI/2YJyy2K/DBbSMUZfLml5vbV0a5Yei91R5l9tshOKNiEOqJjkjNbI+XIOM8bVPw==",
       "cpu": [
         "arm64"
       ],
@@ -1649,9 +1652,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-loong64-gnu": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-loong64-gnu/-/rollup-linux-loong64-gnu-4.68.7.tgz",
-      "integrity": "sha512-n0sr2s+rzVw8ntRucOxGhWeJ9lEl9KxCRzF3RmnZLE/tRnfKiloLuK8UqWrKFqVigEAh0IkRkPz5LVaV9/ZfvA==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-loong64-gnu/-/rollup-linux-loong64-gnu-5.0.2.tgz",
+      "integrity": "sha512-eAxiXDBYoiXJJn8YhjLwAMWRIGPF6h1/Jm6v90d6rvUpSAx2RbCbGDuIf16kcs9uf2BFVjLjXoanyB4nJ67dgw==",
       "cpu": [
         "loong64"
       ],
@@ -1666,9 +1669,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-loong64-musl": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-loong64-musl/-/rollup-linux-loong64-musl-4.68.7.tgz",
-      "integrity": "sha512-qDVJyMCbh7ekjt1kM9CZsyCFZvv5UW1QTIx3YfJ/gh8LkqpoPNpl9dCeYeOa+bsDOGTWZiMG2riXuoFSRISimQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-loong64-musl/-/rollup-linux-loong64-musl-5.0.2.tgz",
+      "integrity": "sha512-rGxHQ9ypzSFzwFTmbCZRrNWbaTOJdnCAbrj+PMYDw6NLpAFjViZpcriRdaeB+a0RaUpDdpNkm5oAwf9QXYIUug==",
       "cpu": [
         "loong64"
       ],
@@ -1683,9 +1686,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-ppc64-gnu": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-ppc64-gnu/-/rollup-linux-ppc64-gnu-4.68.7.tgz",
-      "integrity": "sha512-GiIOHHIzgpMoR5DT1pA1b9qMk5i0Ngg2FRj4D6XFSBC8e/axHuIdB7K/OBozO2RtCVAMnH1rXcuJrGScg+bvzA==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-ppc64-gnu/-/rollup-linux-ppc64-gnu-5.0.2.tgz",
+      "integrity": "sha512-sqKrmbHy+ZKLrqT9tjBss88mQzACszXAcHS07bTKfY6Bd6E9aXHNfgIoS5ytypjkOnPDkRxEPksPX5GT7Oj/kA==",
       "cpu": [
         "ppc64"
       ],
@@ -1700,9 +1703,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-ppc64-musl": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-ppc64-musl/-/rollup-linux-ppc64-musl-4.68.7.tgz",
-      "integrity": "sha512-B132V2fwDl7UGLhvK6s3Ay7eNQ4dmDSDgsBm/Wwbz+Wgnunz0le4R2wzDp6TL5ExMu3MC1auJIrVtk2gOyxbyw==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-ppc64-musl/-/rollup-linux-ppc64-musl-5.0.2.tgz",
+      "integrity": "sha512-mBINChKoo2vOBDbBbbRL/LDvvQWpvBSLthsw3+kVutlo962ROXheunTXMq0ucwG0/ckR6qWVtkpj7qnQLXVNNw==",
       "cpu": [
         "ppc64"
       ],
@@ -1717,9 +1720,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-riscv64-gnu": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-riscv64-gnu/-/rollup-linux-riscv64-gnu-4.68.7.tgz",
-      "integrity": "sha512-3NueHQilbssjxgJMx9hXBV+U5keb3CBzmW5WhoBG3iSLFcmz9U2FVoG4MUYpZoZ+KSNMQPN2AA79dTxlEF0VxQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-riscv64-gnu/-/rollup-linux-riscv64-gnu-5.0.2.tgz",
+      "integrity": "sha512-FO87zQq8v80llJsSPb743YSYrjM53qHtbQQCBKuHvQ33kZ/PdZQp4ZqBRZeX1nTozlFLbP6Nzh2CIEsISAKE1Q==",
       "cpu": [
         "riscv64"
       ],
@@ -1734,9 +1737,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-riscv64-musl": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-riscv64-musl/-/rollup-linux-riscv64-musl-4.68.7.tgz",
-      "integrity": "sha512-8XRwbf76oAF1zZzg6OT8EY3swvCptZnLmiqMgO5+STyhTZ9s7rXa+tY8jESZW9IDyKACcVBGqa/RACDaLzRVjQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-riscv64-musl/-/rollup-linux-riscv64-musl-5.0.2.tgz",
+      "integrity": "sha512-+5ZRJzmRpLbsC6XL7j1t1aiYJAXgyvyUeGgKuO7ZqaDGPnZunXX48vgeIViO0IKm+Vi02iqUc/Lj+QHjo/EWYw==",
       "cpu": [
         "riscv64"
       ],
@@ -1751,9 +1754,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-s390x-gnu": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-s390x-gnu/-/rollup-linux-s390x-gnu-4.68.7.tgz",
-      "integrity": "sha512-pvqqfjNdxVLvmovH681K5cPIL9DXj5n1RROaa0vb9JrtHddiScLrkHPRKj5flTKHF1M7xvRy0SS2yTRIc2TO0Q==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-s390x-gnu/-/rollup-linux-s390x-gnu-5.0.2.tgz",
+      "integrity": "sha512-QM4ots1vddPoSCQjYB+QhA1quvi6R7Op30UJ6vIpPV5OPUOd4Eh8gopbfS8qGcJZ80RaRjncHs5Ys3YWDFlz/g==",
       "cpu": [
         "s390x"
       ],
@@ -1768,9 +1771,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-x64-gnu": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-x64-gnu/-/rollup-linux-x64-gnu-4.68.7.tgz",
-      "integrity": "sha512-rsTjTf5HAm6F4sI6uUfJf2pc+7AWBKxgc2RveGvwB2OvVa1GezSSCDD1rtXPuFhcg3itPv7iHgcZsq/RwWvJ4Q==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-x64-gnu/-/rollup-linux-x64-gnu-5.0.2.tgz",
+      "integrity": "sha512-IixmpiqkVrcnRmykMak3NJOCqSxgoQCNJVeXHIQAy5D35wQgWT8k6lManY2KMbb50wDg3AddUdV2ZVLXSdVE+w==",
       "cpu": [
         "x64"
       ],
@@ -1785,9 +1788,9 @@
       ]
     },
     "node_modules/@rollup/rollup-linux-x64-musl": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-x64-musl/-/rollup-linux-x64-musl-4.68.7.tgz",
-      "integrity": "sha512-VNLvsYMD5+zLCi5SohwDdL8PpicC9PnArLwyMJXXUcAduzrM3k9aZT9XiHw+mn5dOWr3UEyfyqJbOvxwJ2fCWQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-linux-x64-musl/-/rollup-linux-x64-musl-5.0.2.tgz",
+      "integrity": "sha512-upukUVYUL4fd+A7gb+2oKkvXNu+fE9NmRPHefMIqi4jKQHgPamA6orgyv8aTn6vvoPqFJxkjlh3GhHxG3GVsQg==",
       "cpu": [
         "x64"
       ],
@@ -1802,9 +1805,9 @@
       ]
     },
     "node_modules/@rollup/rollup-openbsd-x64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-openbsd-x64/-/rollup-openbsd-x64-4.68.7.tgz",
-      "integrity": "sha512-7aOjdahkwiECWWOmjAemPd21yeQ18TW59DUiLWttzolMe5tDwHyBhlOfmxRUHOQnepTNkZ2Qwp1T6LxFZ5v7yQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-openbsd-x64/-/rollup-openbsd-x64-5.0.2.tgz",
+      "integrity": "sha512-Sr+7UzZkuO4k1UVnSFzPBGH6M5fdJHz4eJYvm/ri9ICltswwK/KCV5e0AeMQ8IR836A878uYztKMa/lwvLWgmA==",
       "cpu": [
         "x64"
       ],
@@ -1816,9 +1819,9 @@
       ]
     },
     "node_modules/@rollup/rollup-openharmony-arm64": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-openharmony-arm64/-/rollup-openharmony-arm64-4.68.7.tgz",
-      "integrity": "sha512-BnNkTwE4FMCAoz3UYiJ6D6Y3pGozYIYZ2W+onH64uhiTI2iwD3KOaNSlkuHYfupZVemls3YTlvbPnuKwHsraiQ==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-openharmony-arm64/-/rollup-openharmony-arm64-5.0.2.tgz",
+      "integrity": "sha512-fTL7KzsdiJ5kihpHMCd2snpwAXR/OiBhBzk8vNfZnAaabFsjv2vEe7Wn2xrv8mPt7BxP7REhr68AeUv+NjvujA==",
       "cpu": [
         "arm64"
       ],
@@ -1830,9 +1833,9 @@
       ]
     },
     "node_modules/@rollup/rollup-win32-arm64-msvc": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-arm64-msvc/-/rollup-win32-arm64-msvc-4.68.7.tgz",
-      "integrity": "sha512-OH8tGWsJcRW6Vn0dmndyWJGdQa46bH2/2/PVfleBGUWuBd5/HVkIvw2UslgBwUZdtV78bJaoCNBmYI5+bcTJ4A==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-arm64-msvc/-/rollup-win32-arm64-msvc-5.0.2.tgz",
+      "integrity": "sha512-f90fI7laZPpshuFdRJo6vFWTIfQ8Uy05s2Bne+YESiUaliC5sIblGxcljJo1lMQwdtSeGPYF5g2kzKVqZrqABw==",
       "cpu": [
         "arm64"
       ],
@@ -1844,9 +1847,9 @@
       ]
     },
     "node_modules/@rollup/rollup-win32-ia32-msvc": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-ia32-msvc/-/rollup-win32-ia32-msvc-4.68.7.tgz",
-      "integrity": "sha512-SpYx5X9+2JOF3hXe1cRaiFn562h4AMJhfgxkyHyiuh9dJ7PanPm7FTp8GJReSbS9N+TfjRiBbKacVk1g35kKxg==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-ia32-msvc/-/rollup-win32-ia32-msvc-5.0.2.tgz",
+      "integrity": "sha512-+UCybO9pj4+DCcffRyOXKLYQJRyFoBZTAhXPQ3gB3fBKW1t8bTM6h3EyhJPjlvDeW8N473YUI0iGXoBelDl5ng==",
       "cpu": [
         "ia32"
       ],
@@ -1858,9 +1861,9 @@
       ]
     },
     "node_modules/@rollup/rollup-win32-x64-gnu": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-x64-gnu/-/rollup-win32-x64-gnu-4.68.7.tgz",
-      "integrity": "sha512-0ncKtQ55fqElV9Sk4cZ/4tiXVGlWxaH5PvDOlx1Sx8GuHIpSWgYrTcyrO51JnVFfy7LvAJiffkEg63ZHKwTMag==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-x64-gnu/-/rollup-win32-x64-gnu-5.0.2.tgz",
+      "integrity": "sha512-OleKH2vNmPtozxFtQGPepom9pEnp9pkbEbjI0q3PIhXHiOBYiU+EBBAJfacJLIXo/Y4BOU3X7rVTCPTqgr1IOQ==",
       "cpu": [
         "x64"
       ],
@@ -1872,9 +1875,9 @@
       ]
     },
     "node_modules/@rollup/rollup-win32-x64-msvc": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-x64-msvc/-/rollup-win32-x64-msvc-4.68.7.tgz",
-      "integrity": "sha512-XY9DYHO5UxxVR8G6AErXDlccQmDpvGTLgKHFpvkgsyjwG/PrQuInRjQQfpEzBRuT+bhBtwfS8yDe9sPhVcq/9A==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/@rollup/rollup-win32-x64-msvc/-/rollup-win32-x64-msvc-5.0.2.tgz",
+      "integrity": "sha512-ys50K4VyCAgsl7wfAJY7Br/LDuo12KNZUsXcoIBISdeRBaiOddBKukW3EP26t2gB5Dws0NtBBvXTlvESY7nstw==",
       "cpu": [
         "x64"
       ],
@@ -1938,9 +1941,9 @@
       }
     },
     "node_modules/@swc/core": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core/-/core-1.16.22.tgz",
-      "integrity": "sha512-kFqhtSmmNSZqJXIK0l9rF+oNg2efaZoeNbN/4qwbNTWfMRKApc6n7rKx827bw8K+4kmu7iH0LZ144QJTQzulHw==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core/-/core-1.16.32.tgz",
+      "integrity": "sha512-9Uv5eN+g/uyEm6wTfjUoXy4a52eXzrNmPPIxxYtw4/HykOj1muMrL9J786NTbIsoJtwrgUklC0HyI1hGF/OOyQ==",
       "hasInstallScript": true,
       "license": "Apache-2.0",
       "dependencies": {
@@ -1955,18 +1958,18 @@
         "url": "https://opencollective.com/swc"
       },
       "optionalDependencies": {
-        "@swc/core-darwin-arm64": "1.16.22",
-        "@swc/core-darwin-x64": "1.16.22",
-        "@swc/core-linux-arm-gnueabihf": "1.16.22",
-        "@swc/core-linux-arm64-gnu": "1.16.22",
-        "@swc/core-linux-arm64-musl": "1.16.22",
-        "@swc/core-linux-ppc64-gnu": "1.16.22",
-        "@swc/core-linux-s390x-gnu": "1.16.22",
-        "@swc/core-linux-x64-gnu": "1.16.22",
-        "@swc/core-linux-x64-musl": "1.16.22",
-        "@swc/core-win32-arm64-msvc": "1.16.22",
-        "@swc/core-win32-ia32-msvc": "1.16.22",
-        "@swc/core-win32-x64-msvc": "1.16.22"
+        "@swc/core-darwin-arm64": "1.16.32",
+        "@swc/core-darwin-x64": "1.16.32",
+        "@swc/core-linux-arm-gnueabihf": "1.16.32",
+        "@swc/core-linux-arm64-gnu": "1.16.32",
+        "@swc/core-linux-arm64-musl": "1.16.32",
+        "@swc/core-linux-ppc64-gnu": "1.16.32",
+        "@swc/core-linux-s390x-gnu": "1.16.32",
+        "@swc/core-linux-x64-gnu": "1.16.32",
+        "@swc/core-linux-x64-musl": "1.16.32",
+        "@swc/core-win32-arm64-msvc": "1.16.32",
+        "@swc/core-win32-ia32-msvc": "1.16.32",
+        "@swc/core-win32-x64-msvc": "1.16.32"
       },
       "peerDependencies": {
         "@swc/helpers": ">=0.5.17"
@@ -1978,9 +1981,9 @@
       }
     },
     "node_modules/@swc/core-darwin-arm64": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-darwin-arm64/-/core-darwin-arm64-1.16.22.tgz",
-      "integrity": "sha512-PddkOjOK3MK01AVOvqG309iAJ0hn5vK37ug9g5Zt5e2aWF3IhVLdDLjMePXts1zi8yc4ild2h9FYCkVYb5+Qcw==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-darwin-arm64/-/core-darwin-arm64-1.16.32.tgz",
+      "integrity": "sha512-9KXC4ynhUASF2ZNGiALlGm52bcpSc/Fi9AVBdCDE75gHkxnE2n7pJkzLJ9MQb7AX3tNhobUtirfw93/lQOQtYA==",
       "cpu": [
         "arm64"
       ],
@@ -1994,9 +1997,9 @@
       }
     },
     "node_modules/@swc/core-darwin-x64": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-darwin-x64/-/core-darwin-x64-1.16.22.tgz",
-      "integrity": "sha512-Zzia5cuIQFLTfZyf5mC1JvRMPW1VlxbvkZ0qNESoD4okE6T6Us2ZNVZ5XMVELqkYNw9eL2GeuMJgDIHBdYo7Gg==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-darwin-x64/-/core-darwin-x64-1.16.32.tgz",
+      "integrity": "sha512-6VfUZ73LZpih0ZhmOXeJ2tK4DPqkbzOI/beOY7s2r3btbwuWF21+186jrsg5X/CPKCWpzH0DGKUOLQwZX4Ec3w==",
       "cpu": [
         "x64"
       ],
@@ -2010,9 +2013,9 @@
       }
     },
     "node_modules/@swc/core-linux-arm-gnueabihf": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm-gnueabihf/-/core-linux-arm-gnueabihf-1.16.22.tgz",
-      "integrity": "sha512-GI6VICiuYc7mb61XenLtiEGoOXTXDdUda8w0bu29Mh3Z6rhuTkAiBAdDFpdww2QNV0iACY5ylUSL127I6Nx8yQ==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm-gnueabihf/-/core-linux-arm-gnueabihf-1.16.32.tgz",
+      "integrity": "sha512-jbq0yBTS0LI34VHdJgjl71/AvR8H5ge5AnDBZnR1Bs4U9MH+e8wwdnJK7oGiURaTa5yw75q6NUuNBJfNN8bWlQ==",
       "cpu": [
         "arm"
       ],
@@ -2026,9 +2029,9 @@
       }
     },
     "node_modules/@swc/core-linux-arm64-gnu": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-gnu/-/core-linux-arm64-gnu-1.16.22.tgz",
-      "integrity": "sha512-Ic+qrMmV78QdlG9irJuc/37xSqY7+5ZFhg4kaYbF82UQkaEfWgqGSUbU75Y4To21eaBB07c05kbXmTWTrvPURA==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-gnu/-/core-linux-arm64-gnu-1.16.32.tgz",
+      "integrity": "sha512-cNOxIINqjw1alRGiWOXZr9RKXOGJWuqI3z+lsDXGujyb+rA7uyN3/y1rQnymTXiJg0Vnn7nHlmqLWaaBG8psFA==",
       "cpu": [
         "arm64"
       ],
@@ -2045,9 +2048,9 @@
       }
     },
     "node_modules/@swc/core-linux-arm64-musl": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-musl/-/core-linux-arm64-musl-1.16.22.tgz",
-      "integrity": "sha512-ophleEwlj0SqkzYPDJ7xMPK0+MnWfc4+u9GzDYLLFG1TkIJuwj0rHNWto4MmKo00TylHFwGx9+5bLs/+YZ00IQ==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-musl/-/core-linux-arm64-musl-1.16.32.tgz",
+      "integrity": "sha512-R6rKySbblW1WO7LLlTFrMloCoS6A0OULhWMYBJO828vxN8wNp8cO5zp/fWLhfmqXp3dWN6WNn59XIo4vDW2ZiQ==",
       "cpu": [
         "arm64"
       ],
@@ -2064,9 +2067,9 @@
       }
     },
     "node_modules/@swc/core-linux-ppc64-gnu": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-linux-ppc64-gnu/-/core-linux-ppc64-gnu-1.16.22.tgz",
-      "integrity": "sha512-/4kR7SafFsVqY8N4HSepTs4Ni9YA0OY6n/SVBk/V15PhDiw97stG9SVqvgc8EzC+3XOe4pTmwlvFLWzNYfuNWg==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-linux-ppc64-gnu/-/core-linux-ppc64-gnu-1.16.32.tgz",
+      "integrity": "sha512-jb4lVb550nc2UJNF8m9IY5I7jXEywcz29gkd8Q9Y6njOCBM2YuHmO0iT8L6Y6tgJU9IDDOrJVLZI7r/40VZJAA==",
       "cpu": [
         "ppc64"
       ],
@@ -2083,9 +2086,9 @@
       }
     },
     "node_modules/@swc/core-linux-s390x-gnu": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-linux-s390x-gnu/-/core-linux-s390x-gnu-1.16.22.tgz",
-      "integrity": "sha512-b3GQqKmHBHUFQby1sh/QLtNQMMXTSBUhnmXcJ5qSrWbkYnhljIW3Y+30eMrrxCfy7HXLLDug1sjlhJDhf3tPhA==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-linux-s390x-gnu/-/core-linux-s390x-gnu-1.16.32.tgz",
+      "integrity": "sha512-2QRP2x6pvj5vsuPKbUJSAr3q5dK5KyZRijktqPsRBvyeQ0Cs+1hpZV5HKujE8v/4arjusUaSv3IKJkGjj0SS1A==",
       "cpu": [
         "s390x"
       ],
@@ -2102,9 +2105,9 @@
       }
     },
     "node_modules/@swc/core-linux-x64-gnu": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-gnu/-/core-linux-x64-gnu-1.16.22.tgz",
-      "integrity": "sha512-u9hdfNEI3oI/dTRJ+In8G32EgfFpZDvMoI5elIERl6/XfaIzE9gpv4WomhKblAXA1+EYyLfDCS1EFFKQlBXTQQ==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-gnu/-/core-linux-x64-gnu-1.16.32.tgz",
+      "integrity": "sha512-phAKjJ/nII379zPLQA1fDSga/X6XmzdmRGijDquVyQSxA8l59Q28T8gT16TSWrubv1MycybN66tJ8llNBQQyMg==",
       "cpu": [
         "x64"
       ],
@@ -2121,9 +2124,9 @@
       }
     },
     "node_modules/@swc/core-linux-x64-musl": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-musl/-/core-linux-x64-musl-1.16.22.tgz",
-      "integrity": "sha512-C3YVRL717kKSSU8n6HaC7sesFSGnHjRuHN3609Wl4epPYVDDutzD6aj7CMcx9cg3WWJ/oE8woDZ8qrCfzmxvnw==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-musl/-/core-linux-x64-musl-1.16.32.tgz",
+      "integrity": "sha512-VOJRYrH5oJ6wJb+KPaHUvrAfhCxVTMnylcgZJdANiHmrsh7aEHYA8vp0mFrzkrwV2MB1qmsgl/pofTjyc6AqUA==",
       "cpu": [
         "x64"
       ],
@@ -2140,9 +2143,9 @@
       }
     },
     "node_modules/@swc/core-win32-arm64-msvc": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-win32-arm64-msvc/-/core-win32-arm64-msvc-1.16.22.tgz",
-      "integrity": "sha512-+MpNuE45LMFo+6RF8vMUqZPmaOfRQIuzCUHJ+jSXwEhiR5KHeZiQ9MaJglZRDeMuML67voCiFLrxqYTqGCbcCQ==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-win32-arm64-msvc/-/core-win32-arm64-msvc-1.16.32.tgz",
+      "integrity": "sha512-2Y2Y5Id0GrJTch/BywfrHMwDkXFaXEav4+EqyYRjHdO92xrCGGTO7kE8oRFIgshvMFtGNidUKJ7OTGDRHL1LTg==",
       "cpu": [
         "arm64"
       ],
@@ -2156,9 +2159,9 @@
       }
     },
     "node_modules/@swc/core-win32-ia32-msvc": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-win32-ia32-msvc/-/core-win32-ia32-msvc-1.16.22.tgz",
-      "integrity": "sha512-z1p/CMDSRqvsE5Gs7axHVl6p+2zjoQTYuGcZ/q+3PMjAxx2bo/+lkpG9ot+725e6lj9os3WwYQrncmOWKVDrEQ==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-win32-ia32-msvc/-/core-win32-ia32-msvc-1.16.32.tgz",
+      "integrity": "sha512-2IN98hhLetfvZ89RPH4d00s3tLaHX0K4JNuHbNTqUkq+CSfcEp9jAv3mdta9NEc8LLGWvvrPICqw3u2D2/1gRA==",
       "cpu": [
         "ia32"
       ],
@@ -2172,9 +2175,9 @@
       }
     },
     "node_modules/@swc/core-win32-x64-msvc": {
-      "version": "1.16.22",
-      "resolved": "https://registry.npmjs.org/@swc/core-win32-x64-msvc/-/core-win32-x64-msvc-1.16.22.tgz",
-      "integrity": "sha512-IyBPJn/SpXsh7i5ZLfQUPJ+R+fuELPI7Sz51igmYMTv2wdnDn/tqnIlAUwQe6AgnclbuJdbOb6crUbyN/zwMzw==",
+      "version": "1.16.32",
+      "resolved": "https://registry.npmjs.org/@swc/core-win32-x64-msvc/-/core-win32-x64-msvc-1.16.32.tgz",
+      "integrity": "sha512-H0oILS87w3DRoLkY4GoqnFtzH8HccorohYQWIl3+fhX1KD6cnzlPxetrmvev5aQuMrNjDo/SjybZ1NJTqIRIjQ==",
       "cpu": [
         "x64"
       ],
@@ -2256,9 +2259,9 @@
       }
     },
     "node_modules/@types/react": {
-      "version": "19.3.3",
-      "resolved": "https://registry.npmjs.org/@types/react/-/react-19.3.3.tgz",
-      "integrity": "sha512-K8uWpJc4teiuOPdiP1umjeA9rGMgVPiXuoL66fcS1QlwBT1WMqY8PORmub9FadopIs+RCW6siYEs7Lpq+vDlog==",
+      "version": "19.3.4",
+      "resolved": "https://registry.npmjs.org/@types/react/-/react-19.3.4.tgz",
+      "integrity": "sha512-T+yZThgNTZ3fbdj82vUZZMO8JtHd6YiHXHhd65LkIyi8wrWmc3rMXgQsFM0M7AqNqkr+A0Yvvg9+Do6MlK5GbA==",
       "devOptional": true,
       "license": "MIT",
       "dependencies": {
@@ -2276,16 +2279,16 @@
       }
     },
     "node_modules/@typescript-eslint/parser": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.73.0.tgz",
-      "integrity": "sha512-AuL45bVcmssHfZ3Di3cs9Q0l4gBm4ZFVrJOQEE7VpqW+PVgQaEwSwazz4TVIiFabXkk6U51EprYDwqw+HR8ePw==",
+      "version": "8.76.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.76.0.tgz",
+      "integrity": "sha512-3eGOjslPhz/9Z+UMVI7G/4zPc1PseTX6OufRtD9kdEOyTLNgisAAMFs/3AdMUHzigs+Cdnqz74CsOKJcSouk6g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/scope-manager": "8.73.0",
-        "@typescript-eslint/types": "8.73.0",
-        "@typescript-eslint/typescript-estree": "8.73.0",
-        "@typescript-eslint/visitor-keys": "8.73.0",
+        "@typescript-eslint/scope-manager": "8.76.0",
+        "@typescript-eslint/types": "8.76.0",
+        "@typescript-eslint/typescript-estree": "8.76.0",
+        "@typescript-eslint/visitor-keys": "8.76.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -2301,14 +2304,14 @@
       }
     },
     "node_modules/@typescript-eslint/project-service": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.73.0.tgz",
-      "integrity": "sha512-/pEf8Rc4Mjk+qJnY0uO1+Gadeal8uv50xpuic+srG2vIVatA0XxvWMUeMtFvs6OCHqftiQ7/+qH4aehG5stzIA==",
+      "version": "8.76.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.76.0.tgz",
+      "integrity": "sha512-2gboj5OdZnSy8fa18oda9Tq1Ci12bkES1zKI1CGS3a2jHWaFQblglQdH6jbupOp7edEcEhrEG4Z03NaX4zEVpg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.73.0",
-        "@typescript-eslint/types": "^8.73.0",
+        "@typescript-eslint/tsconfig-utils": "^8.76.0",
+        "@typescript-eslint/types": "^8.76.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -2323,14 +2326,14 @@
       }
     },
     "node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.73.0.tgz",
-      "integrity": "sha512-/TjD738Iq2rzj5z0ixVOi+TsvgjAzZPLPaH1yWdDBytR/HTR5gMpyYWZeCe5WTQZLwk3ho8AV7U3muoQCRtXBQ==",
+      "version": "8.76.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.76.0.tgz",
+      "integrity": "sha512-KVbsme1Zf4klZYq/1gzE3J2jtE/k34FrFv/Fx7il62SkIaL+d+nMOKDK8fe4wuaDpcAFMWsV5lZQeCdpV6AKfA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.73.0",
-        "@typescript-eslint/visitor-keys": "8.73.0"
+        "@typescript-eslint/types": "8.76.0",
+        "@typescript-eslint/visitor-keys": "8.76.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -2341,9 +2344,9 @@
       }
     },
     "node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.73.0.tgz",
-      "integrity": "sha512-lmtCFOfYaJfpqZywGuXi4FpNtE+NQ+YLe3T0K9rtEDcW8ZuGWvfI++pj8r05sYMI8vWT2CYK4rWyedmD6Rp4og==",
+      "version": "8.76.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.76.0.tgz",
+      "integrity": "sha512-YMfqFYyL+K7X+yE2n+NTgDbctdSfZUF4WkAb0KUFskdY59JSxLWfes7H891oRsDnUbG2RJR3IOy/krOlUsvr4A==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2358,15 +2361,15 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-8.75.0.tgz",
-      "integrity": "sha512-Btuk2h4MGSPwgwssHV7NNwhZMobMD6X37SMsIazKc83g4jDqocXsAlCaR0HZP/ro/pxsleEqpIUujWu7qZRnyQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-8.77.0.tgz",
+      "integrity": "sha512-tV7kDChuxjWu9DNege/2NLrr4KJyM3jm96QeOz+HVCnTxelpEDyGVezvUNMkfMM57Q6rHEIa07JxImQb2b6WNA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/typescript-estree": "8.75.0",
-        "@typescript-eslint/utils": "8.75.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/typescript-estree": "8.77.0",
+        "@typescript-eslint/utils": "8.77.0",
         "debug": "^4.4.3",
         "ts-api-utils": "^2.5.0"
       },
@@ -2383,14 +2386,14 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/project-service": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.75.0.tgz",
-      "integrity": "sha512-3D9zcinMobQCS9X/hdSJORXEgdzG57172peZak1I3bJiHQaZqBFyhDWdf+oUUcnOtytrL/vCZGUqGF40QsfEIQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.77.0.tgz",
+      "integrity": "sha512-l12aAWXIt75NneURk/9B/QhN95eV+5Vq8uRxFIAZeaJwMZEDyMrdZCWb5ahXLigU5h4LBX6r9F2mcee45rXKnQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.75.0",
-        "@typescript-eslint/types": "^8.75.0",
+        "@typescript-eslint/tsconfig-utils": "^8.77.0",
+        "@typescript-eslint/types": "^8.77.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -2405,9 +2408,9 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.75.0.tgz",
-      "integrity": "sha512-e5qNxB9FM2WS11K68FG6wG8IOqu7chP+UF8a9iRE3qqUCn3xyJfTYtwV9UGkkjeYnIfRRhEKgAKLUuEJw/Wb5A==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.77.0.tgz",
+      "integrity": "sha512-0L+RQvK6DSK4OMfYilcVVbUEbNQfbNv5CNYROO/iTOZ3P2+KFP+D7aPQQIwhUovrNFQGxp4i7ZAEk7A5mmtONg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2422,9 +2425,9 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/types": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.75.0.tgz",
-      "integrity": "sha512-bDZr54iF5Mv8+sgb4bMmR/mnEDW2MC8Ge0ZtCTWyHNOtNgYWrV4QzJsw6/pTXmpduX6TSKKExuX/ylh4rFIePg==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.77.0.tgz",
+      "integrity": "sha512-NHEz9nEsuZ/r0TdZsix3DesI3E6RYtkg/AjvomHxMQxh0/UCmLf9Ie2SJ08gxosqbygj/GHlMl//cnaIjxb8aA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2436,16 +2439,16 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.75.0.tgz",
-      "integrity": "sha512-/YV664D7yeU8cQDrEFZTBJQYJVHcCBS1KF5SvpxBdrLlSxC1Y/UYFZ63sg5EvsKa4ttmyVtWJ6esDn0oiShwiw==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.77.0.tgz",
+      "integrity": "sha512-vzGgZBLFLQjFSP57Zb+HD1KG+xvS6XnJWJDl7EwYFuD2onhBNOLg5cXGls/MJUedEIy/+iO8OhCijFzA1TDSFw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.75.0",
-        "@typescript-eslint/tsconfig-utils": "8.75.0",
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/visitor-keys": "8.75.0",
+        "@typescript-eslint/project-service": "8.77.0",
+        "@typescript-eslint/tsconfig-utils": "8.77.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -2461,22 +2464,26 @@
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
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.75.0.tgz",
-      "integrity": "sha512-uuz/zMKujKQzgU4k5ehS/H85l1tWgRq6W4Lk2YsQqPeNwM4YuiP1ri/jlhow3UZvGOdbVuphzKLojMml5YTEJQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.77.0.tgz",
+      "integrity": "sha512-e9PamQeZQ8a69fJwJ4jX18GIGFUgnax2uKBVWJlXznN7wJI8crevWDo3hKIDE5Yw9MAwlb7ICG/uV3DAq4EfsQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/types": "8.77.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -2488,9 +2495,9 @@
       }
     },
     "node_modules/@typescript-eslint/types": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.73.0.tgz",
-      "integrity": "sha512-O/1ytYzflF16QDKXx4/qOXg1IuZp+n7hr9t+S0nv7N/2Tl8rJiNCshztV1gcSUvHbPtoX3+zmNbtSAyVbzxVfw==",
+      "version": "8.76.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.76.0.tgz",
+      "integrity": "sha512-24hyaXm6fNuSu0vsfyRuhVRqh0EVlKEu0cSswcC2+j/1TwZgEkiP7ubE+u9D4NRO0HyUpdC/I6K+BrFfG4VU+g==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2502,16 +2509,16 @@
       }
     },
     "node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.73.0.tgz",
-      "integrity": "sha512-InjlBkSdWceIwIBWSwS3ENUp+i0O02PGX3Zv2wnihWJC1WDVGvG7mTHuf8b57uAaITj94d6tRPDH+sUEtXdRQQ==",
+      "version": "8.76.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.76.0.tgz",
+      "integrity": "sha512-EMNEt7arO9LBf2STCerEOuEmw8MPdIt3LDBAbvPM3w4vSrJomCto6p2kZ4QGUvPH8dEV86FyHLeZ5hEJ3Yoj7g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.73.0",
-        "@typescript-eslint/tsconfig-utils": "8.73.0",
-        "@typescript-eslint/types": "8.73.0",
-        "@typescript-eslint/visitor-keys": "8.73.0",
+        "@typescript-eslint/project-service": "8.76.0",
+        "@typescript-eslint/tsconfig-utils": "8.76.0",
+        "@typescript-eslint/types": "8.76.0",
+        "@typescript-eslint/visitor-keys": "8.76.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -2527,25 +2534,29 @@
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
     "node_modules/@typescript-eslint/utils": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.75.0.tgz",
-      "integrity": "sha512-VEYPv7w9qaqhXWmrueSMdKvlMUyPKYzXuIaJNQsns/l/fcS/2mZ3RmL1RyW9fnO3Q+odgu7SF/Qv1idQigaAlQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.77.0.tgz",
+      "integrity": "sha512-KYzsvQe0SpAbLwxQr4QgCNhOl6Vq3HvcqS73GUsZbSWS2Q+XnyQkKB3PffGvMmwZabUfGBp7BVz7xSad077IOA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.9.1",
-        "@typescript-eslint/scope-manager": "8.75.0",
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/typescript-estree": "8.75.0"
+        "@typescript-eslint/scope-manager": "8.77.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/typescript-estree": "8.77.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -2560,14 +2571,14 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/project-service": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.75.0.tgz",
-      "integrity": "sha512-3D9zcinMobQCS9X/hdSJORXEgdzG57172peZak1I3bJiHQaZqBFyhDWdf+oUUcnOtytrL/vCZGUqGF40QsfEIQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.77.0.tgz",
+      "integrity": "sha512-l12aAWXIt75NneURk/9B/QhN95eV+5Vq8uRxFIAZeaJwMZEDyMrdZCWb5ahXLigU5h4LBX6r9F2mcee45rXKnQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.75.0",
-        "@typescript-eslint/types": "^8.75.0",
+        "@typescript-eslint/tsconfig-utils": "^8.77.0",
+        "@typescript-eslint/types": "^8.77.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -2582,14 +2593,14 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.75.0.tgz",
-      "integrity": "sha512-c3F79eSLeoPUA1fHaazW9yaGGWms685tI776J97YYaQhcf+k5FggeOeQdc8TAkXixsSOMSbwFkCzCG21Dc/xeg==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.77.0.tgz",
+      "integrity": "sha512-XwAZH/uDu+mmfxj+8RQQPVJhAKi+sXVMB2Q2GmfhlpdBgi1EgyZikbT2UpqhUBsWryOxY36euvrTygKb/hiPpg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/visitor-keys": "8.75.0"
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -2600,9 +2611,9 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.75.0.tgz",
-      "integrity": "sha512-e5qNxB9FM2WS11K68FG6wG8IOqu7chP+UF8a9iRE3qqUCn3xyJfTYtwV9UGkkjeYnIfRRhEKgAKLUuEJw/Wb5A==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.77.0.tgz",
+      "integrity": "sha512-0L+RQvK6DSK4OMfYilcVVbUEbNQfbNv5CNYROO/iTOZ3P2+KFP+D7aPQQIwhUovrNFQGxp4i7ZAEk7A5mmtONg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2617,9 +2628,9 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/types": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.75.0.tgz",
-      "integrity": "sha512-bDZr54iF5Mv8+sgb4bMmR/mnEDW2MC8Ge0ZtCTWyHNOtNgYWrV4QzJsw6/pTXmpduX6TSKKExuX/ylh4rFIePg==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.77.0.tgz",
+      "integrity": "sha512-NHEz9nEsuZ/r0TdZsix3DesI3E6RYtkg/AjvomHxMQxh0/UCmLf9Ie2SJ08gxosqbygj/GHlMl//cnaIjxb8aA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2631,16 +2642,16 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.75.0.tgz",
-      "integrity": "sha512-/YV664D7yeU8cQDrEFZTBJQYJVHcCBS1KF5SvpxBdrLlSxC1Y/UYFZ63sg5EvsKa4ttmyVtWJ6esDn0oiShwiw==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.77.0.tgz",
+      "integrity": "sha512-vzGgZBLFLQjFSP57Zb+HD1KG+xvS6XnJWJDl7EwYFuD2onhBNOLg5cXGls/MJUedEIy/+iO8OhCijFzA1TDSFw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.75.0",
-        "@typescript-eslint/tsconfig-utils": "8.75.0",
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/visitor-keys": "8.75.0",
+        "@typescript-eslint/project-service": "8.77.0",
+        "@typescript-eslint/tsconfig-utils": "8.77.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -2656,22 +2667,26 @@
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
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.75.0.tgz",
-      "integrity": "sha512-uuz/zMKujKQzgU4k5ehS/H85l1tWgRq6W4Lk2YsQqPeNwM4YuiP1ri/jlhow3UZvGOdbVuphzKLojMml5YTEJQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.77.0.tgz",
+      "integrity": "sha512-e9PamQeZQ8a69fJwJ4jX18GIGFUgnax2uKBVWJlXznN7wJI8crevWDo3hKIDE5Yw9MAwlb7ICG/uV3DAq4EfsQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/types": "8.77.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -2683,13 +2698,13 @@
       }
     },
     "node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.73.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.73.0.tgz",
-      "integrity": "sha512-k4lsFVpRZICbltkIEEH4hZRkwXkqDF1GHBpClKQOHQY+RkoZAAuyc1ci3I6p+CB6v3U4jaHIUshc4RzzQXZWLg==",
+      "version": "8.76.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.76.0.tgz",
+      "integrity": "sha512-6UpwGN+GRJHab+ultfBzfKzUMZL4yaRAWvcpZt/l8ZavFItPL25s+c+NmhkodlvngWmvVcrWMG6/g+aRClQmjg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.73.0",
+        "@typescript-eslint/types": "8.76.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -3025,16 +3040,16 @@
       ]
     },
     "node_modules/@vitest/coverage-v8": {
-      "version": "5.1.1",
-      "resolved": "https://registry.npmjs.org/@vitest/coverage-v8/-/coverage-v8-5.1.1.tgz",
-      "integrity": "sha512-xL4NkbVx/UqqDHaXSOyvB8qsSoLQ+dVNGR9H2Bh/4ggQtmaPFNPUC9gZQwKZePLOQ6WDcgwXVnPulFW9eCHt0w==",
+      "version": "5.1.2",
+      "resolved": "https://registry.npmjs.org/@vitest/coverage-v8/-/coverage-v8-5.1.2.tgz",
+      "integrity": "sha512-VG0JLv0T4kr1fR6QAfe8PTou+Frc4t0u4j+oKgDH3djJpFawzBfGyX14/z56NXoCTNem3OEphzCJhc4DkE62xQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@bcoe/v8-coverage": "^1.0.2",
-        "@vitest/istanbul-lib-coverage": "^2.1.0",
-        "@vitest/istanbul-lib-report": "^2.1.0",
-        "ast-v8-to-istanbul": "^1.0.7",
+        "@vitest/istanbul-lib-coverage": "^2.1.1",
+        "@vitest/istanbul-lib-report": "^2.1.1",
+        "ast-v8-to-istanbul": "^1.0.8",
         "magicast": "^0.5.5",
         "obug": "^3.0.0",
         "std-env": "^4.3.0",
@@ -3044,8 +3059,8 @@
         "url": "https://opencollective.com/vitest"
       },
       "peerDependencies": {
-        "@vitest/browser": "5.1.1",
-        "vitest": "5.1.1"
+        "@vitest/browser": "5.1.2",
+        "vitest": "5.1.2"
       },
       "peerDependenciesMeta": {
         "@vitest/browser": {
@@ -3054,9 +3069,9 @@
       }
     },
     "node_modules/@vitest/istanbul-lib-coverage": {
-      "version": "2.1.2",
-      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-coverage/-/istanbul-lib-coverage-2.1.2.tgz",
-      "integrity": "sha512-mxwk2fF80a6eqWCR2U7BCuK3WRWtssgPqJewEwmWlwbxpkz5axOSENmflPRsjOdCXc1cr2Gpam1reM3zlyuLzg==",
+      "version": "2.2.0",
+      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-coverage/-/istanbul-lib-coverage-2.2.0.tgz",
+      "integrity": "sha512-EE9K4fKe9DNzEqtQfjZQrWssv8PbZvOPY4lPjmG9aBPiUfcqBzUTqvy1/hqX65x/cCa5o39tAHRw7BDfiWZz4w==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -3064,27 +3079,27 @@
       }
     },
     "node_modules/@vitest/istanbul-lib-report": {
-      "version": "2.1.2",
-      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-report/-/istanbul-lib-report-2.1.2.tgz",
-      "integrity": "sha512-LWCs6aDsaJIt9rK6p6dDVw2ajIpV2GOmZB/qoyDy8HlDe4xGdwg9wINzuU+NFnPrfy1shiyXI7pnQtWqpg2wAw==",
+      "version": "2.2.0",
+      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-report/-/istanbul-lib-report-2.2.0.tgz",
+      "integrity": "sha512-NwsIDdBMdORDIaX8BXuc+k5aiPg54QKth1Wahsify29rggY1okDdHgAATw64LuzEFcDIBf74uQx1yB1xDeVbTQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@vitest/istanbul-lib-coverage": "2.1.2"
+        "@vitest/istanbul-lib-coverage": "2.2.0"
       },
       "engines": {
         "node": ">=22"
       }
     },
     "node_modules/@vitest/mocker": {
-      "version": "5.1.1",
-      "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.1.1.tgz",
-      "integrity": "sha512-b2OgTB4+3ImWIVafXKazJXwLKwQxUNnix6b3xUvUTMh7RyXlrtzoxfZr8aEz9zkHOMAS4K5lu3TvFWoiVeVTQg==",
+      "version": "5.1.2",
+      "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.1.2.tgz",
+      "integrity": "sha512-UGc97wUIy0Ji2+9GxzHEJiOhiwkaukgE7VYcUNnjpX3sWnwQ8XogmNXX4WyOukxYgKb8Nh2XFa7KId0ZjpmVhQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@jridgewell/trace-mapping": "0.3.31",
-        "@vitest/spy": "5.1.1",
+        "@vitest/spy": "5.1.2",
         "estree-walker": "^3.0.3",
         "magic-string": "^1.4.5"
       },
@@ -3115,9 +3130,9 @@
       }
     },
     "node_modules/@vitest/spy": {
-      "version": "5.1.1",
-      "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.1.1.tgz",
-      "integrity": "sha512-6K8C6alQG1/Yc8/ZI22iJS7JEsxPdVzqtqDq+/xM4Z0mGVykemMVjLhqMy/q6/IHYG3kKD8hKSwRen/ZdyI9vQ==",
+      "version": "5.1.2",
+      "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.1.2.tgz",
+      "integrity": "sha512-PQl0/3+p9GaY71+MHywN6oyHfLhVDD5kcbm7oNRldA2F0ExMU3S8RQdnpteJ9gFAdK5P6KCgE6LqCpUgy57KzA==",
       "dev": true,
       "license": "MIT",
       "funding": {
@@ -3165,9 +3180,9 @@
       }
     },
     "node_modules/argparse": {
-      "version": "3.0.4",
-      "resolved": "https://registry.npmjs.org/argparse/-/argparse-3.0.4.tgz",
-      "integrity": "sha512-fwWK3Zq22l4XJJjx5mcBHGikIk+hJqO+32dPm0Jur7+rtG5x1scOjSfdT9ZKeWHPpsya/l0HHK4tDImBkTrtvA==",
+      "version": "3.0.5",
+      "resolved": "https://registry.npmjs.org/argparse/-/argparse-3.0.5.tgz",
+      "integrity": "sha512-U1dXhyJkpza1NJXMyVfCTWtELao3TFxb8BW060AdsHFNCOtfRxPCCB9vQTthvAJJv7WdSX1wFBc6r4/y/zeiyw==",
       "dev": true,
       "funding": [
         {
@@ -3223,9 +3238,9 @@
       }
     },
     "node_modules/brace-expansion": {
-      "version": "5.1.4",
-      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.4.tgz",
-      "integrity": "sha512-67xbBmHsLUybwUsV3GakzDq/IcaE7bdwqj3BVasf47RkxthHS8jWUTDVydoODGiIUJbsgqDlII9SAIA83YlfHQ==",
+      "version": "5.1.6",
+      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.6.tgz",
+      "integrity": "sha512-5lEFQ+l0ycwynRkc7f9Cny32Pe2tmBvE2G7qtlXR+bFo270j9N0v5pUDuJQDzbzFPwVjEEijs70FMeAnv4bsSw==",
       "license": "MIT",
       "dependencies": {
         "balanced-match": "^4.0.2"
@@ -3242,17 +3257,17 @@
       "license": "MIT"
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
     "node_modules/chai": {
@@ -3266,12 +3281,12 @@
       }
     },
     "node_modules/chokidar": {
-      "version": "5.0.0",
-      "resolved": "https://registry.npmjs.org/chokidar/-/chokidar-5.0.0.tgz",
-      "integrity": "sha512-TQMmc3w+5AxjpL8iIiwebF73dRDF4fBIieAqGn9RGCWaEVwQ6Fb2cGe31Yns0RRIzii5goJ1Y7xbMwo1TxMplw==",
+      "version": "6.0.1",
+      "resolved": "https://registry.npmjs.org/chokidar/-/chokidar-6.0.1.tgz",
+      "integrity": "sha512-DdCUGv60+pqzfkIoaZhg1n+tbyRB7BpSoBgcTX0d+rIVjrOqOC0VjBjkqMN207DzuCyzSpKOS4rqNCTS7VMCpA==",
       "license": "MIT",
       "dependencies": {
-        "readdirp": "^5.0.0"
+        "readdirp": "^5.1.1"
       },
       "engines": {
         "node": ">= 20.19.0"
@@ -3374,9 +3389,9 @@
       }
     },
     "node_modules/enhanced-resolve": {
-      "version": "5.27.2",
-      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.2.tgz",
-      "integrity": "sha512-Cpp3nuaI7ZdgEsvVP6zzk08uxrfGTSUnDwijv6PZfe8qHjcUYv5X9bJF71WTt5HwOeaeVandf9zACK4jcWroNw==",
+      "version": "5.27.3",
+      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.3.tgz",
+      "integrity": "sha512-2NjfiEb9rnQdwYRribMsOKy+XV7pCs4tMw3Irqmdfw6re4dHxGdTkrbdXH54kdkOy2SOPN191ORPDpWN4K9zQQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -3398,9 +3413,9 @@
       }
     },
     "node_modules/es-module-lexer": {
-      "version": "3.0.5",
-      "resolved": "https://registry.npmjs.org/es-module-lexer/-/es-module-lexer-3.0.5.tgz",
-      "integrity": "sha512-RNq2lKJw53c7z9QRHeiKeA6Ez0oikOqiBGdmxQhKDxEiOX1g5QJR4IoFVwicn8uCZcRWNrXC3NZaJihgK7aEbg==",
+      "version": "3.0.6",
+      "resolved": "https://registry.npmjs.org/es-module-lexer/-/es-module-lexer-3.0.6.tgz",
+      "integrity": "sha512-dxejjGGOnn4W1HOwgTTXHJS6aFcjtxe78wgC5RqzukY/OtlU7xkXmWN0EwNfYvMO1obVaWVrghLsyqm8ego/qw==",
       "dev": true,
       "license": "MIT"
     },
@@ -3418,9 +3433,9 @@
       }
     },
     "node_modules/eslint": {
-      "version": "10.15.0",
-      "resolved": "https://registry.npmjs.org/eslint/-/eslint-10.15.0.tgz",
-      "integrity": "sha512-+5Wg4p+ze3sG1WErYgUO/3H1IQIfFBymVUA0Fo/XTeBOLS6UQIUekpSJ8sdRkn7O7wjh84b55w/roqavH2aScg==",
+      "version": "10.17.0",
+      "resolved": "https://registry.npmjs.org/eslint/-/eslint-10.17.0.tgz",
+      "integrity": "sha512-R1P81bAAOJ6qFbOHejCVcrTNSYJkXGLeCbl5Uv6nCUmJwZ5VhCMp/69aFerVxFLe2hfD14vudMFsI9JeLmoMgQ==",
       "dev": true,
       "license": "MIT",
       "workspaces": [
@@ -3429,7 +3444,7 @@
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.8.0",
         "@eslint-community/regexpp": "^4.12.2",
-        "@eslint/config-array": "^0.23.6",
+        "@eslint/config-array": "^0.23.7",
         "@eslint/config-helpers": "^0.7.0",
         "@eslint/core": "^1.2.1",
         "@eslint/plugin-kit": "^0.7.3",
@@ -3441,7 +3456,7 @@
         "cross-spawn": "^7.0.6",
         "debug": "^4.3.2",
         "escape-string-regexp": "^4.0.0",
-        "eslint-scope": "^9.1.2",
+        "eslint-scope": "^9.1.3",
         "eslint-visitor-keys": "^5.0.1",
         "espree": "^11.2.0",
         "esquery": "^1.7.0",
@@ -3579,23 +3594,22 @@
       }
     },
     "node_modules/eslint-plugin-import-x": {
-      "version": "4.18.1",
-      "resolved": "https://registry.npmjs.org/eslint-plugin-import-x/-/eslint-plugin-import-x-4.18.1.tgz",
-      "integrity": "sha512-D1h++38NS2Z40zf8jbd2OHqDrnIFRKpdp8sL0jP4xSDGZj6MNwEQua8F+r3tOWjcHrsWuhHOJ7wASWioJ31tfg==",
+      "version": "4.20.3",
+      "resolved": "https://registry.npmjs.org/eslint-plugin-import-x/-/eslint-plugin-import-x-4.20.3.tgz",
+      "integrity": "sha512-dxbjBU0dCHzJSFn6x5kaABeJNwuSACgu6P6kVLZSRPuIufHukNKFrxTJQjShvWMEWp3sYoeIkUV0KjzeOuwePg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "^8.56.0",
         "cjs-module-lexer": "^2.2.1",
         "comment-parser": "^1.4.1",
         "debug": "^4.4.1",
         "es-module-lexer": "^3.0.3",
-        "eslint-import-context": "^0.1.9",
+        "eslint-import-context": "^0.1.9 || ^0.2.2",
         "is-glob": "^4.0.3",
-        "minimatch": "^9.0.3 || ^10.1.2 || ^11.0.1",
+        "minimatch": "^9.0.9 || ^10.2.6 || ^11.0.12",
         "semver": "^7.7.2",
         "stable-hash-x": "^0.2.0",
-        "unrs-resolver": "^1.9.2"
+        "unrs-resolver": "^1.13.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -3604,11 +3618,15 @@
         "url": "https://opencollective.com/eslint-plugin-import-x"
       },
       "peerDependencies": {
+        "@typescript-eslint/parser": "*",
         "@typescript-eslint/utils": "^8.56.0",
         "eslint": "^8.57.0 || ^9.0.0 || ^10.0.0",
         "eslint-import-resolver-node": "*"
       },
       "peerDependenciesMeta": {
+        "@typescript-eslint/parser": {
+          "optional": true
+        },
         "@typescript-eslint/utils": {
           "optional": true
         },
@@ -3617,31 +3635,6 @@
         }
       }
     },
-    "node_modules/eslint-plugin-import-x/node_modules/eslint-import-context": {
-      "version": "0.1.9",
-      "resolved": "https://registry.npmjs.org/eslint-import-context/-/eslint-import-context-0.1.9.tgz",
-      "integrity": "sha512-K9Hb+yRaGAGUbwjhFNHvSmmkZs9+zbuoe3kFQ4V1wYjrepUFYM2dZAfNtjbbj3qsPfUfsA68Bx/ICWQMi+C8Eg==",
-      "dev": true,
-      "license": "MIT",
-      "dependencies": {
-        "get-tsconfig": "^4.10.1",
-        "stable-hash-x": "^0.2.0"
-      },
-      "engines": {
-        "node": "^12.20.0 || ^14.18.0 || >=16.0.0"
-      },
-      "funding": {
-        "url": "https://opencollective.com/eslint-import-context"
-      },
-      "peerDependencies": {
-        "unrs-resolver": "^1.0.0"
-      },
-      "peerDependenciesMeta": {
-        "unrs-resolver": {
-          "optional": true
-        }
-      }
-    },
     "node_modules/eslint-plugin-n": {
       "version": "18.6.0",
       "resolved": "https://registry.npmjs.org/eslint-plugin-n/-/eslint-plugin-n-18.6.0.tgz",
@@ -3873,13 +3866,13 @@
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
     "node_modules/find-up": {
@@ -3900,15 +3893,15 @@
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
@@ -3929,6 +3922,7 @@
       "os": [
         "darwin"
       ],
+      "peer": true,
       "engines": {
         "node": "^8.16.0 || ^10.6.0 || >=11.0.0"
       }
@@ -3944,9 +3938,9 @@
       }
     },
     "node_modules/get-tsconfig": {
-      "version": "4.14.7",
-      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.7.tgz",
-      "integrity": "sha512-uT5DTS9DxGH3MRSl+tqgUAeHHOG9eiJQQS6U3fWoP3W2o3qeo8EZTGXVy97+/0RGZTykasxCr2coaVs/vGsujA==",
+      "version": "4.14.8",
+      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.8.tgz",
+      "integrity": "sha512-aqQA2jGYL4N1yJe7hVWK/XqClvOfnRf5xfUU/cvML3TSVv57LBHrpJmFjnH/6WjNYY8K94nwD51VdtpSmIAfLg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -3957,17 +3951,16 @@
       }
     },
     "node_modules/glob": {
-      "version": "14.0.6",
-      "resolved": "https://registry.npmjs.org/glob/-/glob-14.0.6.tgz",
-      "integrity": "sha512-OwXjVP2svY5EyLY75Vek96C8qK43gqrt4xsZ+qSILdnaEiJPXkd62mcfUSNx/TQErQRdu5uM5kF67sfONragKw==",
+      "version": "15.0.10",
+      "resolved": "https://registry.npmjs.org/glob/-/glob-15.0.10.tgz",
+      "integrity": "sha512-hl78sqljbrc9wePN2ymY7j+5MHz9cke4ts6N8mz319Iviiky46bDXhtP1mInQgxegnnF87aINzYCv+JKpPxA2Q==",
       "license": "BlueOak-1.0.0",
       "dependencies": {
-        "minimatch": "^11.0.5",
-        "minipass": "^7.1.3",
-        "path-scurry": "^3.0.0"
+        "minimatch": "^11.0.22",
+        "path-scurry": "^4.1.5"
       },
       "engines": {
-        "node": "18 || 20 || >=22"
+        "node": "20 || >=22"
       },
       "funding": {
         "url": "https://github.com/sponsors/isaacs"
@@ -4004,9 +3997,9 @@
       }
     },
     "node_modules/globals": {
-      "version": "17.15.0",
-      "resolved": "https://registry.npmjs.org/globals/-/globals-17.15.0.tgz",
-      "integrity": "sha512-OyBOdPnzu9B2lFpums9/4wcyNHx4haAxY2X5PgO9LqCvXJgKYMMr/1y4TU7om/vTy4eYqRsVes1ZTJEJYKap8Q==",
+      "version": "17.15.1",
+      "resolved": "https://registry.npmjs.org/globals/-/globals-17.15.1.tgz",
+      "integrity": "sha512-F38EYmQkyFjZRJYF47oJBW7OrGX7bwqDeMJVty5FjcsaP7yxt32w+cx+4unNrLBwfkGTiyDu1S+cHj+/ZL+7gQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -4031,16 +4024,16 @@
       "license": "BlueOak-1.0.0"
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
     "node_modules/hasown": {
@@ -4057,11 +4050,14 @@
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
     "node_modules/html-parse-stringify": {
       "version": "4.0.1",
@@ -4083,27 +4079,16 @@
       }
     },
     "node_modules/i18next": {
-      "version": "27.2.12",
-      "resolved": "https://registry.npmjs.org/i18next/-/i18next-27.2.12.tgz",
-      "integrity": "sha512-4jpNA4vesbGXIvhT4Y6DjdjhrqLFGIzFdFbg5KiOtkFk33dHRcllrfb5bJHLSK2ZSOFIhfqAYZtBZJ2MaEQrnw==",
-      "funding": [
-        {
-          "type": "individual",
-          "url": "https://www.locize.com/i18next"
-        },
-        {
-          "type": "individual",
-          "url": "https://www.i18next.com/how-to/faq#i18next-is-awesome.-how-can-i-support-the-project"
-        },
-        {
-          "type": "individual",
-          "url": "https://www.locize.com"
-        }
-      ],
+      "version": "27.2.16",
+      "resolved": "https://registry.npmjs.org/i18next/-/i18next-27.2.16.tgz",
+      "integrity": "sha512-eSnnyDZknNWxoqasLCZxf6VsDFwIjLKgLExelNWn74t6rR/EgSE1IJB+KulmXCp2x9AGjGhCBEGUXVfg2HkJYw==",
       "license": "MIT",
       "engines": {
         "node": ">=22"
       },
+      "funding": {
+        "url": "https://www.locize.com/i18next"
+      },
       "peerDependencies": {
         "typescript": "^5 || ^6 || ^7"
       },
@@ -4128,6 +4113,21 @@
         "i18next-resources-for-ts": "bin/i18next-resources-for-ts.js"
       }
     },
+    "node_modules/i18next-resources-for-ts/node_modules/chokidar": {
+      "version": "5.0.0",
+      "resolved": "https://registry.npmjs.org/chokidar/-/chokidar-5.0.0.tgz",
+      "integrity": "sha512-TQMmc3w+5AxjpL8iIiwebF73dRDF4fBIieAqGn9RGCWaEVwQ6Fb2cGe31Yns0RRIzii5goJ1Y7xbMwo1TxMplw==",
+      "license": "MIT",
+      "dependencies": {
+        "readdirp": "^5.0.0"
+      },
+      "engines": {
+        "node": ">= 20.19.0"
+      },
+      "funding": {
+        "url": "https://paulmillr.com/funding/"
+      }
+    },
     "node_modules/ignore": {
       "version": "5.3.2",
       "resolved": "https://registry.npmjs.org/ignore/-/ignore-5.3.2.tgz",
@@ -4159,9 +4159,9 @@
       }
     },
     "node_modules/is-core-module": {
-      "version": "2.18.0",
-      "resolved": "https://registry.npmjs.org/is-core-module/-/is-core-module-2.18.0.tgz",
-      "integrity": "sha512-qyax9fgaKOEC4qK8WZn7Q4IcoZC9RC1O1fFxRcRTq/oMMkWT/uXpqpXa12kzWR409zAt1drYN9N9BO26UmBCmw==",
+      "version": "2.19.0",
+      "resolved": "https://registry.npmjs.org/is-core-module/-/is-core-module-2.19.0.tgz",
+      "integrity": "sha512-9RFA8t3DI4yJRmG7MC+rbUmT7pRwW+YdIUdHqSmXgsjNdFNRqqWmlZm8iVxqL6SvuGXFK+MUhGZVPa68KUbZHw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -4214,16 +4214,16 @@
       }
     },
     "node_modules/js-tokens": {
-      "version": "10.0.2",
-      "resolved": "https://registry.npmjs.org/js-tokens/-/js-tokens-10.0.2.tgz",
-      "integrity": "sha512-DXL98F5NsFBwDz7kcb4UUlrg9ePDgBCPjK4inUYi5gahxsTrKNW8Oh6F3WAuh7hntbP41EL/DkUYccRsDfLQLQ==",
+      "version": "10.0.3",
+      "resolved": "https://registry.npmjs.org/js-tokens/-/js-tokens-10.0.3.tgz",
+      "integrity": "sha512-hnxC4JqFGFv1VxK/R5b7j+0IrrwQlaGkMk/QDe6Ft3J58/5EPrsIMuvjwoxGwtemG98IKH0XtgE1nBOxfImggA==",
       "dev": true,
       "license": "MIT"
     },
     "node_modules/js-yaml": {
-      "version": "5.6.0",
-      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-5.6.0.tgz",
-      "integrity": "sha512-fF1WnlbTX3gxmLf3gjj8qXnXFVMA1E7UcYQeUhI+FwyvAVE5kxaGqJWBIqBVyyxItIGfo3wU3xRzBJxR6iSG1g==",
+      "version": "5.6.1",
+      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-5.6.1.tgz",
+      "integrity": "sha512-4JvNA7WykflevZVCbqF7eXF6rlAf6MJnjaHtglP4ZL5IILblKtqDvlrQPoGZ9UayRXn+C8SRMCMj7YV7YJlPrw==",
       "dev": true,
       "funding": [
         {
@@ -4598,19 +4598,10 @@
         "url": "https://github.com/sponsors/sindresorhus"
       }
     },
-    "node_modules/lru-cache": {
-      "version": "11.6.0",
-      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.6.0.tgz",
-      "integrity": "sha512-YkzBl7mf6lJnQyG73hQg/cP4ScPVne3glI5MWlBRdHawpugolNHSQE6hQQ98JhSLldiMpC0JC38DUgZsKqXrDQ==",
-      "license": "BlueOak-1.0.0",
-      "engines": {
-        "node": "20 || >=22"
-      }
-    },
     "node_modules/magic-string": {
-      "version": "1.4.5",
-      "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.5.tgz",
-      "integrity": "sha512-oLLC2+YvQUfAa+vxoufE/yc1icb87M9iXIRqAoR/2EhE/8cb3SF/+Gi0c2By1B+5Vz2e2vQtUvHiu1+63Znh+w==",
+      "version": "1.5.3",
+      "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.5.3.tgz",
+      "integrity": "sha512-0sEF9Kk18C0lziFk/Dkn8b3q4pCSNp19gNJeWY1FfjMFAjIgq/PgGCq9qzwoTRSVNRkR+lNG0lM7wnsncgmB1w==",
       "license": "MIT",
       "dependencies": {
         "@jridgewell/sourcemap-codec": "^1.6.0"
@@ -4665,13 +4656,13 @@
       }
     },
     "node_modules/minimatch": {
-      "version": "11.0.9",
-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
-      "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
+      "version": "11.0.22",
+      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.22.tgz",
+      "integrity": "sha512-1/hfIjxy9W/DwrhEJSixQiEok82IMlLFK8Wsov3AkQrDz4nYD2jkRhSApxw0enJAodDGUf6Z14aS0IFj5f9SxA==",
       "license": "BlueOak-1.0.0",
       "dependencies": {
-        "@isaacs/nonrecursive-glob-match": "^1.1.0",
-        "brace-expansion": "^5.0.12"
+        "@isaacs/nonrecursive-glob-match": "^1.1.10",
+        "brace-expansion": "^5.1.6"
       },
       "engines": {
         "node": "20 || >=22"
@@ -4680,15 +4671,6 @@
         "url": "https://github.com/sponsors/isaacs"
       }
     },
-    "node_modules/minipass": {
-      "version": "7.1.3",
-      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.3.tgz",
-      "integrity": "sha512-tEBHqDnIoM/1rXME1zgka9g6Q2lcoCkxHLuc7ODJ5BxbP5d4c2Z5cGgtXAku59200Cx7diuHTOYfSBD8n6mm8A==",
-      "license": "BlueOak-1.0.0",
-      "engines": {
-        "node": ">=16 || 14 >=14.17"
-      }
-    },
     "node_modules/ms": {
       "version": "2.1.3",
       "resolved": "https://registry.npmjs.org/ms/-/ms-2.1.3.tgz",
@@ -4697,12 +4679,12 @@
       "license": "MIT"
     },
     "node_modules/mute-stream": {
-      "version": "3.0.0",
-      "resolved": "https://registry.npmjs.org/mute-stream/-/mute-stream-3.0.0.tgz",
-      "integrity": "sha512-dkEJPVvun4FryqBmZ5KhDo0K9iDXAwn08tMLDinNdRBNPcYEDiWYysLcc6k3mjTMlbP9KyylvRpd4wFtwrT9rw==",
+      "version": "4.0.0",
+      "resolved": "https://registry.npmjs.org/mute-stream/-/mute-stream-4.0.0.tgz",
+      "integrity": "sha512-gSrprq0fJ3EiOErzjdIZrjysVVmJ4uu1QWfCDss5LypA5OXvrMje5Ym5z6V6RLyJ2eF87lasX7t6a0AnFvZblg==",
       "license": "ISC",
       "engines": {
-        "node": "^20.17.0 || >=22.9.0"
+        "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
       }
     },
     "node_modules/nano-spawn": {
@@ -4976,16 +4958,12 @@
       "license": "MIT"
     },
     "node_modules/path-scurry": {
-      "version": "3.0.3",
-      "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-3.0.3.tgz",
-      "integrity": "sha512-Ie3c3F+7WJOUCr0r8V8uEunY5Sj4PGFDoBZvFw7JmHJs/+H5GZK+GsIM8tHMcZy7c27Zj+U1NOcVzqlC7tBJpg==",
+      "version": "4.1.5",
+      "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-4.1.5.tgz",
+      "integrity": "sha512-yVN2n74Tx+DidAeKDI3u4qjpzNdlbCKQOYZD9pXJ1AD2FiT/ND3t6Mgvh+bMob/wmJMvY3W2dxHHA39EYmx0NA==",
       "license": "BlueOak-1.0.0",
-      "dependencies": {
-        "lru-cache": "^11.0.0",
-        "minipass": "^7.1.2"
-      },
       "engines": {
-        "node": "18 || 20 || >=22"
+        "node": "20 || >=22"
       },
       "funding": {
         "url": "https://github.com/sponsors/isaacs"
@@ -5074,25 +5052,18 @@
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
     "node_modules/react": {
       "version": "19.3.1",
       "resolved": "https://registry.npmjs.org/react/-/react-19.3.1.tgz",
@@ -5103,9 +5074,9 @@
       }
     },
     "node_modules/react-i18next": {
-      "version": "18.0.3",
-      "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-18.0.3.tgz",
-      "integrity": "sha512-S84rtVuaKuiRtoCOspbGEaDlFjka+KvK/A5YCOr4LQ41XF3iJOrJ5rqQTD/jJHFVUf6X1i4ZMN5PGGgpz8NN6g==",
+      "version": "18.0.4",
+      "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-18.0.4.tgz",
+      "integrity": "sha512-RxdUjIJJXFtPy1V431Nq3C8kyZ00X19QUDMrKio8BvsvzNS+D6AyIe2RdY3QVABf9r56yacqz5rTZq9uxW+dXw==",
       "license": "MIT",
       "dependencies": {
         "html-parse-stringify": "^4.0.1"
@@ -5174,14 +5145,14 @@
       }
     },
     "node_modules/rolldown": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.4.0.tgz",
-      "integrity": "sha512-Ta8smLdthVphb6Zmlyv4YisqDiIYDEbBq1YredOKKeZ2BiA20iQNdXH2Ox6k8y0g+sqH3JOu46rvnaU2MmO8nQ==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.6.0.tgz",
+      "integrity": "sha512-H0C5vEUKNnSf+RE2ZAx4VHMOX8taWVXwTaQTXVvluKxJyew/IBeyK+WzAIobk4CkV7RGkxb43SVnggpsk4O3MQ==",
       "dev": true,
       "license": "MIT",
       "peer": true,
       "dependencies": {
-        "@oxc-project/types": "=0.161.0",
+        "@oxc-project/types": "=0.164.0",
         "@rolldown/pluginutils": "^1.0.0"
       },
       "bin": {
@@ -5191,68 +5162,64 @@
         "node": "^20.19.0 || >=22.12.0"
       },
       "optionalDependencies": {
-        "@rolldown/binding-android-arm-eabi": "1.4.0",
-        "@rolldown/binding-android-arm64": "1.4.0",
-        "@rolldown/binding-darwin-arm64": "1.4.0",
-        "@rolldown/binding-darwin-x64": "1.4.0",
-        "@rolldown/binding-freebsd-x64": "1.4.0",
-        "@rolldown/binding-linux-arm-gnueabihf": "1.4.0",
-        "@rolldown/binding-linux-arm64-gnu": "1.4.0",
-        "@rolldown/binding-linux-arm64-musl": "1.4.0",
-        "@rolldown/binding-linux-ppc64-gnu": "1.4.0",
-        "@rolldown/binding-linux-s390x-gnu": "1.4.0",
-        "@rolldown/binding-linux-x64-gnu": "1.4.0",
-        "@rolldown/binding-linux-x64-musl": "1.4.0",
-        "@rolldown/binding-openharmony-arm64": "1.4.0",
-        "@rolldown/binding-wasm32-wasi": "1.4.0",
-        "@rolldown/binding-win32-arm64-msvc": "1.4.0",
-        "@rolldown/binding-win32-x64-msvc": "1.4.0"
+        "@rolldown/binding-android-arm-eabi": "1.6.0",
+        "@rolldown/binding-android-arm64": "1.6.0",
+        "@rolldown/binding-darwin-arm64": "1.6.0",
+        "@rolldown/binding-darwin-x64": "1.6.0",
+        "@rolldown/binding-freebsd-x64": "1.6.0",
+        "@rolldown/binding-linux-arm-gnueabihf": "1.6.0",
+        "@rolldown/binding-linux-arm64-gnu": "1.6.0",
+        "@rolldown/binding-linux-arm64-musl": "1.6.0",
+        "@rolldown/binding-linux-ppc64-gnu": "1.6.0",
+        "@rolldown/binding-linux-s390x-gnu": "1.6.0",
+        "@rolldown/binding-linux-x64-gnu": "1.6.0",
+        "@rolldown/binding-linux-x64-musl": "1.6.0",
+        "@rolldown/binding-openharmony-arm64": "1.6.0",
+        "@rolldown/binding-wasm32-wasi": "1.6.0",
+        "@rolldown/binding-win32-arm64-msvc": "1.6.0",
+        "@rolldown/binding-win32-x64-msvc": "1.6.0"
       }
     },
     "node_modules/rollup": {
-      "version": "4.68.7",
-      "resolved": "https://registry.npmjs.org/rollup/-/rollup-4.68.7.tgz",
-      "integrity": "sha512-CxhzUIc+ocxPAWxHuff+PAluoW1otD6dHqqPK2h2Q38WA1VYk+3gizX6NEg5t2a8yNGQaiHM1R7V+qdwWuvp5Q==",
+      "version": "5.0.2",
+      "resolved": "https://registry.npmjs.org/rollup/-/rollup-5.0.2.tgz",
+      "integrity": "sha512-n1zwakLed9Cpk/Kh0htFczn95oUzbASrC35QwnJ/EANTIdOGWgpLneypCg2REpxnxmOhTkLNc/+NwlOfexcvVw==",
       "dev": true,
       "license": "MIT",
-      "dependencies": {
-        "@types/estree": "^1.0.10"
-      },
       "bin": {
         "rollup": "dist/bin/rollup"
       },
       "engines": {
-        "node": ">=18.0.0",
-        "npm": ">=8.0.0"
+        "node": ">=22.22.0",
+        "npm": ">=10.9.3"
       },
       "optionalDependencies": {
-        "@rollup/rollup-android-arm-eabi": "4.68.7",
-        "@rollup/rollup-android-arm64": "4.68.7",
-        "@rollup/rollup-android-x64": "4.68.7",
-        "@rollup/rollup-darwin-arm64": "4.68.7",
-        "@rollup/rollup-darwin-x64": "4.68.7",
-        "@rollup/rollup-freebsd-arm64": "4.68.7",
-        "@rollup/rollup-freebsd-x64": "4.68.7",
-        "@rollup/rollup-linux-arm-gnueabihf": "4.68.7",
-        "@rollup/rollup-linux-arm-musleabihf": "4.68.7",
-        "@rollup/rollup-linux-arm64-gnu": "4.68.7",
-        "@rollup/rollup-linux-arm64-musl": "4.68.7",
-        "@rollup/rollup-linux-loong64-gnu": "4.68.7",
-        "@rollup/rollup-linux-loong64-musl": "4.68.7",
-        "@rollup/rollup-linux-ppc64-gnu": "4.68.7",
-        "@rollup/rollup-linux-ppc64-musl": "4.68.7",
-        "@rollup/rollup-linux-riscv64-gnu": "4.68.7",
-        "@rollup/rollup-linux-riscv64-musl": "4.68.7",
-        "@rollup/rollup-linux-s390x-gnu": "4.68.7",
-        "@rollup/rollup-linux-x64-gnu": "4.68.7",
-        "@rollup/rollup-linux-x64-musl": "4.68.7",
-        "@rollup/rollup-openbsd-x64": "4.68.7",
-        "@rollup/rollup-openharmony-arm64": "4.68.7",
-        "@rollup/rollup-win32-arm64-msvc": "4.68.7",
-        "@rollup/rollup-win32-ia32-msvc": "4.68.7",
-        "@rollup/rollup-win32-x64-gnu": "4.68.7",
-        "@rollup/rollup-win32-x64-msvc": "4.68.7",
-        "fsevents": "~2.3.2"
+        "@rollup/rollup-android-arm-eabi": "5.0.2",
+        "@rollup/rollup-android-arm64": "5.0.2",
+        "@rollup/rollup-android-x64": "5.0.2",
+        "@rollup/rollup-darwin-arm64": "5.0.2",
+        "@rollup/rollup-darwin-x64": "5.0.2",
+        "@rollup/rollup-freebsd-arm64": "5.0.2",
+        "@rollup/rollup-freebsd-x64": "5.0.2",
+        "@rollup/rollup-linux-arm-gnueabihf": "5.0.2",
+        "@rollup/rollup-linux-arm-musleabihf": "5.0.2",
+        "@rollup/rollup-linux-arm64-gnu": "5.0.2",
+        "@rollup/rollup-linux-arm64-musl": "5.0.2",
+        "@rollup/rollup-linux-loong64-gnu": "5.0.2",
+        "@rollup/rollup-linux-loong64-musl": "5.0.2",
+        "@rollup/rollup-linux-ppc64-gnu": "5.0.2",
+        "@rollup/rollup-linux-ppc64-musl": "5.0.2",
+        "@rollup/rollup-linux-riscv64-gnu": "5.0.2",
+        "@rollup/rollup-linux-riscv64-musl": "5.0.2",
+        "@rollup/rollup-linux-s390x-gnu": "5.0.2",
+        "@rollup/rollup-linux-x64-gnu": "5.0.2",
+        "@rollup/rollup-linux-x64-musl": "5.0.2",
+        "@rollup/rollup-openbsd-x64": "5.0.2",
+        "@rollup/rollup-openharmony-arm64": "5.0.2",
+        "@rollup/rollup-win32-arm64-msvc": "5.0.2",
+        "@rollup/rollup-win32-ia32-msvc": "5.0.2",
+        "@rollup/rollup-win32-x64-gnu": "5.0.2",
+        "@rollup/rollup-win32-x64-msvc": "5.0.2"
       }
     },
     "node_modules/rxjs": {
@@ -5279,9 +5246,9 @@
       }
     },
     "node_modules/serialize-javascript": {
-      "version": "7.1.5",
-      "resolved": "https://registry.npmjs.org/serialize-javascript/-/serialize-javascript-7.1.5.tgz",
-      "integrity": "sha512-8YxzXvpSvNitephSjF3hUd6xaNJJx8IPXFldxorGn38OqGkRzzSjtzoa2R5BD54jZrZ7kIb3df+oeOzWXEQ+bw==",
+      "version": "7.1.6",
+      "resolved": "https://registry.npmjs.org/serialize-javascript/-/serialize-javascript-7.1.6.tgz",
+      "integrity": "sha512-ig+UqQwIFgDLXrhdgJBMEvLQ7SwEDlIy7gOdt/7hhqzivcYAbh/VuAtImD0RjEr5UMO2/elTYnurrdMvZOWhRA==",
       "dev": true,
       "license": "BSD-3-Clause",
       "engines": {
@@ -5452,9 +5419,9 @@
       }
     },
     "node_modules/tinybench": {
-      "version": "6.2.5",
-      "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-6.2.5.tgz",
-      "integrity": "sha512-b/8GRMdnY4cqkfCLyaFpTGIv1qwfi3oT0mWaepwT++6Z/ZrYehNfZZ2JDKVLKGhNoEkS3IIB1ELtCT0XS5DtOA==",
+      "version": "6.2.6",
+      "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-6.2.6.tgz",
+      "integrity": "sha512-0VTuwLCnhglnPcrN1N4QAE2OIjYP25YJy6/o5YEYG6I9vrJ+z60WX4tLgozOyxo4M5P0XwLO/SnwPfH+mlR/Yg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5462,9 +5429,9 @@
       }
     },
     "node_modules/tinyexec": {
-      "version": "1.5.1",
-      "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.5.1.tgz",
-      "integrity": "sha512-ncVVchJeBcLMSNzA59tp8kx2Z6KYoQxMexzwWxBAA5NctPBN2iJxAlfRAgIGAnnTCevY3MPO0MA2aPE070LYfw==",
+      "version": "1.6.0",
+      "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.6.0.tgz",
+      "integrity": "sha512-0NVlXz0MHQ2c6UkCEgasj3w0M8hMj3KBF1Gy35yH0yJtOowfcoRj3pei9jZYJz5a4Z4MMLL/S7/5d2Tg0fX4Cw==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5563,16 +5530,16 @@
       }
     },
     "node_modules/typescript-eslint": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/typescript-eslint/-/typescript-eslint-8.75.0.tgz",
-      "integrity": "sha512-78XFXqlBBqxVTIeaGGx4bRah1MR7c+QOofHwMYbb7stqu81k1ZN05e9/jF6LocJO79iYbh8omJieVyybXbYmzQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/typescript-eslint/-/typescript-eslint-8.77.0.tgz",
+      "integrity": "sha512-OgpdWVYhYBTY3CTyfe6Wluttp/IMRrwh3SYrn8LUVhBxOfIK/1Jcdu000NXJnEhamyzYF8qCu20VOhXAiEXhng==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/eslint-plugin": "8.75.0",
-        "@typescript-eslint/parser": "8.75.0",
-        "@typescript-eslint/typescript-estree": "8.75.0",
-        "@typescript-eslint/utils": "8.75.0"
+        "@typescript-eslint/eslint-plugin": "8.77.0",
+        "@typescript-eslint/parser": "8.77.0",
+        "@typescript-eslint/typescript-estree": "8.77.0",
+        "@typescript-eslint/utils": "8.77.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -5587,17 +5554,17 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/eslint-plugin": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-8.75.0.tgz",
-      "integrity": "sha512-v5P+L8ewNJEfnuJ7wxiSeBGsMc+iExY2nqAk5Yc57VPWBtZTh6PpNvnUlZ+KqqeWGPKjOe6S+aHkZVePCzrA/Q==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-8.77.0.tgz",
+      "integrity": "sha512-qmuBlHsAtV301V38eoukXa5A61kTrAk3RCl0CDdoHryCo3z0Sq0+o8KqtYoLFSX5BtSYprI8BabtDa9CYXjyLA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@eslint-community/regexpp": "^4.12.2",
-        "@typescript-eslint/scope-manager": "8.75.0",
-        "@typescript-eslint/type-utils": "8.75.0",
-        "@typescript-eslint/utils": "8.75.0",
-        "@typescript-eslint/visitor-keys": "8.75.0",
+        "@typescript-eslint/scope-manager": "8.77.0",
+        "@typescript-eslint/type-utils": "8.77.0",
+        "@typescript-eslint/utils": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0",
         "ignore": "^7.0.5",
         "natural-compare": "^1.4.0",
         "ts-api-utils": "^2.5.0"
@@ -5610,22 +5577,22 @@
         "url": "https://opencollective.com/typescript-eslint"
       },
       "peerDependencies": {
-        "@typescript-eslint/parser": "^8.75.0",
+        "@typescript-eslint/parser": "^8.77.0",
         "eslint": "^8.57.0 || ^9.0.0 || ^10.0.0",
         "typescript": ">=4.8.4 <6.1.0"
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/parser": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.75.0.tgz",
-      "integrity": "sha512-mhMAw99nJSrdPR+UWSy7UDvBGpfMGE9hPujCEY1vmYKj4QHos5numYOkRn+5qRmHyKX5LVjBtHVNZZNU+rmHJQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.77.0.tgz",
+      "integrity": "sha512-9M/kEOFLgqgTYZTymcJHmv/lt7+sF5dcvgr31AJkuM3aEPVpEzm7QFa+FnzbdhEAk6ZFWbMCClMwWKVUKTuKjQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/scope-manager": "8.75.0",
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/typescript-estree": "8.75.0",
-        "@typescript-eslint/visitor-keys": "8.75.0",
+        "@typescript-eslint/scope-manager": "8.77.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/typescript-estree": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -5641,14 +5608,14 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/project-service": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.75.0.tgz",
-      "integrity": "sha512-3D9zcinMobQCS9X/hdSJORXEgdzG57172peZak1I3bJiHQaZqBFyhDWdf+oUUcnOtytrL/vCZGUqGF40QsfEIQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.77.0.tgz",
+      "integrity": "sha512-l12aAWXIt75NneURk/9B/QhN95eV+5Vq8uRxFIAZeaJwMZEDyMrdZCWb5ahXLigU5h4LBX6r9F2mcee45rXKnQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.75.0",
-        "@typescript-eslint/types": "^8.75.0",
+        "@typescript-eslint/tsconfig-utils": "^8.77.0",
+        "@typescript-eslint/types": "^8.77.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -5663,14 +5630,14 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.75.0.tgz",
-      "integrity": "sha512-c3F79eSLeoPUA1fHaazW9yaGGWms685tI776J97YYaQhcf+k5FggeOeQdc8TAkXixsSOMSbwFkCzCG21Dc/xeg==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.77.0.tgz",
+      "integrity": "sha512-XwAZH/uDu+mmfxj+8RQQPVJhAKi+sXVMB2Q2GmfhlpdBgi1EgyZikbT2UpqhUBsWryOxY36euvrTygKb/hiPpg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/visitor-keys": "8.75.0"
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -5681,9 +5648,9 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.75.0.tgz",
-      "integrity": "sha512-e5qNxB9FM2WS11K68FG6wG8IOqu7chP+UF8a9iRE3qqUCn3xyJfTYtwV9UGkkjeYnIfRRhEKgAKLUuEJw/Wb5A==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.77.0.tgz",
+      "integrity": "sha512-0L+RQvK6DSK4OMfYilcVVbUEbNQfbNv5CNYROO/iTOZ3P2+KFP+D7aPQQIwhUovrNFQGxp4i7ZAEk7A5mmtONg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5698,9 +5665,9 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/types": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.75.0.tgz",
-      "integrity": "sha512-bDZr54iF5Mv8+sgb4bMmR/mnEDW2MC8Ge0ZtCTWyHNOtNgYWrV4QzJsw6/pTXmpduX6TSKKExuX/ylh4rFIePg==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.77.0.tgz",
+      "integrity": "sha512-NHEz9nEsuZ/r0TdZsix3DesI3E6RYtkg/AjvomHxMQxh0/UCmLf9Ie2SJ08gxosqbygj/GHlMl//cnaIjxb8aA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5712,16 +5679,16 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.75.0.tgz",
-      "integrity": "sha512-/YV664D7yeU8cQDrEFZTBJQYJVHcCBS1KF5SvpxBdrLlSxC1Y/UYFZ63sg5EvsKa4ttmyVtWJ6esDn0oiShwiw==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.77.0.tgz",
+      "integrity": "sha512-vzGgZBLFLQjFSP57Zb+HD1KG+xvS6XnJWJDl7EwYFuD2onhBNOLg5cXGls/MJUedEIy/+iO8OhCijFzA1TDSFw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.75.0",
-        "@typescript-eslint/tsconfig-utils": "8.75.0",
-        "@typescript-eslint/types": "8.75.0",
-        "@typescript-eslint/visitor-keys": "8.75.0",
+        "@typescript-eslint/project-service": "8.77.0",
+        "@typescript-eslint/tsconfig-utils": "8.77.0",
+        "@typescript-eslint/types": "8.77.0",
+        "@typescript-eslint/visitor-keys": "8.77.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -5737,22 +5704,26 @@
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
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.75.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.75.0.tgz",
-      "integrity": "sha512-uuz/zMKujKQzgU4k5ehS/H85l1tWgRq6W4Lk2YsQqPeNwM4YuiP1ri/jlhow3UZvGOdbVuphzKLojMml5YTEJQ==",
+      "version": "8.77.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.77.0.tgz",
+      "integrity": "sha512-e9PamQeZQ8a69fJwJ4jX18GIGFUgnax2uKBVWJlXznN7wJI8crevWDo3hKIDE5Yw9MAwlb7ICG/uV3DAq4EfsQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/types": "8.77.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -5764,9 +5735,9 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/ignore": {
-      "version": "7.0.17",
-      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.17.tgz",
-      "integrity": "sha512-0c3zcBRlWmcKhcIQWckzkYncJRv5HHB8O32wO/FcWL8DDXWDJgiEF6SX9ThbTv5h/eZ+xJK+VvDjjQ+cQJhp3Q==",
+      "version": "7.0.18",
+      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.18.tgz",
+      "integrity": "sha512-bI/oTzsM5+A0ZoAToYlhqkGAsbmxf8P2umUxhZXW12h2OzBYmy5BqRITFzd7FIzbS7fK15X4t6JmyzXgzdel+g==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5794,14 +5765,14 @@
       }
     },
     "node_modules/unplugin": {
-      "version": "3.7.0",
-      "resolved": "https://registry.npmjs.org/unplugin/-/unplugin-3.7.0.tgz",
-      "integrity": "sha512-GrM2uq3DQo3hvLU2FjeYhooJ8BY9N6j1Fbzgx7Pta3VVJevsD3VP4dPjZkZOS0mLvN8w9zzr9OlP+31bSMyuLw==",
+      "version": "3.8.0",
+      "resolved": "https://registry.npmjs.org/unplugin/-/unplugin-3.8.0.tgz",
+      "integrity": "sha512-41GuRch/ihay31XndI1aSC1hvZm8a2JcqlWrC+YJjwIDSbnjALsSlii0uKJ9p0SIUjrlz1yZkZMaZ3dyiId3tg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@jridgewell/remapping": "^2.3.5",
-        "@rolldown/pluginutils": "^1.0.1",
+        "@rolldown/pluginutils": "^1.1.2",
         "picomatch": "^4.0.7",
         "webpack-virtual-modules": "^0.6.2"
       },
@@ -5918,17 +5889,17 @@
       }
     },
     "node_modules/vite": {
-      "version": "8.4.2",
-      "resolved": "https://registry.npmjs.org/vite/-/vite-8.4.2.tgz",
-      "integrity": "sha512-d4dCHvfwICKgIMhjM/z7jeDck0b8i/Wx+gXXKNPeJ/kWiwssd8b0euHVSV1AXPJfnT/WcTIaxsueWBemexUpzw==",
+      "version": "8.4.6",
+      "resolved": "https://registry.npmjs.org/vite/-/vite-8.4.6.tgz",
+      "integrity": "sha512-b1z0zEJbkB03Zew5iB1JBhEDjfukt/W8pSMyfe+nkXt6H5Etws8QMNrupnu2+sbvy8zwHmW7He47DrYXSgpdAw==",
       "dev": true,
       "license": "MIT",
       "peer": true,
       "dependencies": {
         "lightningcss": "^1.33.0",
         "picomatch": "^4.0.7",
-        "postcss": "^8.5.34",
-        "rolldown": "~1.4.0",
+        "postcss": "^8.5.35",
+        "rolldown": "~1.6.0",
         "tinyglobby": "^0.2.17"
       },
       "bin": {
@@ -5998,14 +5969,14 @@
       }
     },
     "node_modules/vitest": {
-      "version": "5.1.1",
-      "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.1.1.tgz",
-      "integrity": "sha512-trVmzUFOSraCZcI3uZIMD5FqBh4atFkC/XuJP/IU7qtyQay0FCs3Ia+0QiQ2JJwGyWG/xrcBoJNel2+O7kEZ0g==",
+      "version": "5.1.2",
+      "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.1.2.tgz",
+      "integrity": "sha512-VIa2wXV208WraXUbzH+dQUrGcFpPuaiRA8HlhXS8R6/sy9cynw6OMqGj8fmAlH1hot7huTCtWUE14+FdXU3eLw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@types/chai": "^5.2.2",
-        "@vitest/mocker": "5.1.1",
+        "@vitest/mocker": "5.1.2",
         "chai": "^6.3.0",
         "es-module-lexer": "^2.3.2",
         "expect-type": "^1.4.0",
@@ -6031,12 +6002,12 @@
         "@edge-runtime/vm": "*",
         "@opentelemetry/api": "^1.9.0",
         "@types/node": "^22.0.0 || >=24.0.0",
-        "@vitest/browser-playwright": "5.1.1",
-        "@vitest/browser-preview": "5.1.1",
+        "@vitest/browser-playwright": "5.1.2",
+        "@vitest/browser-preview": "5.1.2",
         "@vitest/browser-webdriverio": "^5.0.0-beta.5 || >=5.0.0",
-        "@vitest/coverage-istanbul": "5.1.1",
-        "@vitest/coverage-v8": "5.1.1",
-        "@vitest/ui": "5.1.1",
+        "@vitest/coverage-istanbul": "5.1.2",
+        "@vitest/coverage-v8": "5.1.2",
+        "@vitest/ui": "5.1.2",
         "happy-dom": "*",
         "jsdom": "*",
         "vite": "^6.4.0 || ^7.0.0 || ^8.0.0"
diff --git a/pkgs/by-name/i1/i18next-cli/package.nix b/pkgs/by-name/i1/i18next-cli/package.nix
index 7f486b3198da..9984f9831b40 100644
--- a/pkgs/by-name/i1/i18next-cli/package.nix
+++ b/pkgs/by-name/i1/i18next-cli/package.nix
@@ -6,13 +6,13 @@
 }:
 buildNpmPackage rec {
   pname = "i18next-cli";
-  version = "1.98.0";
+  version = "1.99.2";
 
   src = fetchFromGitHub {
     owner = "i18next";
     repo = "i18next-cli";
     tag = "v${version}";
-    hash = "sha256-ucLXZl7QoySXT4TIhiO/w6+kIIBRvKRN4n1RVK2wFyw=";
+    hash = "sha256-K9Dv/4gfH3yTESTIckb+we7zazr2sgn0ahsobZydmXo=";
   };
 
   # NOTE: Generating lock-file
@@ -21,7 +21,7 @@ buildNpmPackage rec {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-3JkqGx8WHuqrWXNQcIFw/upEmdXvo4Nm8H3ENAIbYGQ=";
+  npmDepsHash = "sha256-337nI5VJFK3Emlmwhe8r0D/viC4oPL6EarZKmhb3n7o=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--generate-lockfile" ];
