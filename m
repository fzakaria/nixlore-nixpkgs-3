From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dataform: 3.2.1 -> 3.4.0
Date: Fri, 01 Jan 2027 22:41:51 +0000
Message-ID: <610335.patch.91d77dd96db5@nixpkgs.nixlore.dev>
In-Reply-To: <610335@nixpkgs.nixlore.dev>
References: <610335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610335/commits/91d77dd96db5e8a73b92c29e5187e9c0e32870cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dataform/package-lock.json | 949 ++++++---------------
 pkgs/by-name/da/dataform/package.nix       |   6 +-
 2 files changed, 244 insertions(+), 711 deletions(-)

diff --git a/pkgs/by-name/da/dataform/package-lock.json b/pkgs/by-name/da/dataform/package-lock.json
index c368f72cafda..e2bbaeb58ada 100644
--- a/pkgs/by-name/da/dataform/package-lock.json
+++ b/pkgs/by-name/da/dataform/package-lock.json
@@ -1,52 +1,51 @@
 {
     "name": "@dataform/cli",
-    "version": "3.2.1",
+    "version": "3.4.0",
     "lockfileVersion": 3,
     "requires": true,
     "packages": {
         "": {
             "name": "@dataform/cli",
-            "version": "3.2.1",
+            "version": "3.4.0",
             "license": "Apache-2.0",
             "dependencies": {
                 "@google-cloud/bigquery": "^9.6.1",
                 "@google-cloud/dataplex": "^6.3.0",
                 "@google-cloud/lineage": "^3.2.0",
-                "chokidar": "^4.0.3",
-                "fs-extra": "^9.1.0",
-                "glob": "14.0.6",
+                "chokidar": "^6.0.0",
+                "fs-extra": "^11.4.1",
+                "glob": "^15.0.0",
                 "google-auth-library": "^11.3.4",
                 "google-sql-syntax-ts": "^1.0.3",
-                "ignore": "^7.0.14",
-                "js-beautify": "1.15.4",
-                "js-yaml": "^4.3.2",
-                "long": "^4.0.0",
+                "ignore": "^7.0.17",
+                "js-beautify": "^2.0.3",
+                "js-yaml": "^5.5.0",
+                "long": "^5.3.2",
                 "moo": "^0.5.3",
-                "object-sizeof": "^1.6.3",
+                "object-sizeof": "^3.0.1",
                 "parse-duration": "2.1.11",
-                "promise-pool-executor": "^1.1.1",
-                "protobufjs": "^7.6.6",
+                "promise-pool-executor": "^2.0.0",
+                "protobufjs": "^8.8.1",
                 "readline-sync": "^1.4.9",
                 "semver": "^7.8.6",
                 "tmp": "^0.2.7",
-                "typeid-js": "0.7.0",
-                "untildify": "^4.0.0",
-                "yargs": "^16.2.2"
+                "untildify": "^6.0.0",
+                "yargs": "^17.7.3"
             },
             "bin": {
                 "dataform": "bundle.js"
             },
             "engines": {
-                "node": ">=22.12.0"
+                "node": ">=24.15.0"
             }
         },
         "node_modules/@google-cloud/bigquery": {
-            "version": "9.7.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/bigquery/-/bigquery-9.7.0.tgz",
-            "integrity": "sha512-jkXeM6mB7GHLzvlgKMOxzsFbRGIGbla+RNbCwb5qX4ehUif8MrumhdS0djC9W6EAvug3/aySPXrfdRm3GjGaLA==",
+            "version": "9.7.2",
+            "resolved": "https://registry.npmjs.org/@google-cloud/bigquery/-/bigquery-9.7.2.tgz",
+            "integrity": "sha512-0GE/RKundSbOfEDwAt6/KgLBu61KXLPochJacdTndarVWRATva9YV6bIlJ3nL7Njx0jRiMn1Cnd/YpiFGa9nPg==",
             "license": "Apache-2.0",
             "dependencies": {
-                "@google-cloud/common": "^8.2.2",
+                "@google-cloud/common": "^8.3.0",
                 "@google-cloud/paginator": "^7.2.0",
                 "@google-cloud/precise-date": "^6.2.0",
                 "@google-cloud/promisify": "^6.2.0",
@@ -100,24 +99,24 @@
             }
         },
         "node_modules/@google-cloud/dataplex": {
-            "version": "6.4.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/dataplex/-/dataplex-6.4.0.tgz",
-            "integrity": "sha512-D5YNUyidrTG3RQTZN5+vpVY0S7GcjiwsO7TtF58TFNLR6WOD+IsPyLrudyoNK3NHhZXzwvTpmyggQrkADwR1Jw==",
+            "version": "6.4.1",
+            "resolved": "https://registry.npmjs.org/@google-cloud/dataplex/-/dataplex-6.4.1.tgz",
+            "integrity": "sha512-hBCNcp/nnLid4Y7+Tig0vP9ELBRPej244sWW7N/jsCdRzeBMf/R+OdenSOIQaNW1PAytwRX+hm8xB1xagbD19g==",
             "license": "Apache-2.0",
             "dependencies": {
-                "google-gax": "^6.0.0"
+                "google-gax": "^6.18.1"
             },
             "engines": {
                 "node": ">=22"
             }
         },
         "node_modules/@google-cloud/lineage": {
-            "version": "3.3.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/lineage/-/lineage-3.3.0.tgz",
-            "integrity": "sha512-8QrkfUbM0aiDT2QjNiyjYx8dF20aJXMSBaSz/BC4QsSBEWyAAEzVA3mVyWrOVKdNfBOzRUUowDsZs0g0OJPeYA==",
+            "version": "3.3.1",
+            "resolved": "https://registry.npmjs.org/@google-cloud/lineage/-/lineage-3.3.1.tgz",
+            "integrity": "sha512-atZ4wOEP1t40MScwFQtLMdafxpoGvHPGgfwsUNAqxZmpeX/4rTIsp+Km/OSW4OUh9eki8LBWUqSL0Sife3Gemw==",
             "license": "Apache-2.0",
             "dependencies": {
-                "google-gax": "^6.0.0"
+                "google-gax": "^6.18.1"
             },
             "engines": {
                 "node": ">=22"
@@ -193,153 +192,33 @@
                 "node": ">=6"
             }
         },
-        "node_modules/@grpc/proto-loader/node_modules/cliui": {
-            "version": "8.0.1",
-            "resolved": "https://registry.npmjs.org/cliui/-/cliui-8.0.1.tgz",
-            "integrity": "sha512-BSeNnyus75C4//NQ9gQt1/csTXyo/8Sb+afLAkzAptFuMsod9HFokGNudZpi/oQV73hnVK+sR+5PVRMd+Dr7YQ==",
-            "license": "ISC",
-            "dependencies": {
-                "string-width": "^4.2.0",
-                "strip-ansi": "^6.0.1",
-                "wrap-ansi": "^7.0.0"
-            },
-            "engines": {
-                "node": ">=12"
-            }
-        },
-        "node_modules/@grpc/proto-loader/node_modules/long": {
-            "version": "5.3.2",
-            "resolved": "https://registry.npmjs.org/long/-/long-5.3.2.tgz",
-            "integrity": "sha512-mNAgZ1GmyNhD7AuqnTG3/VQ26o760+ZYBPKjPvugO8+nLbYfX6TVpJPseBvopbdY+qpZ/lKUnmEc1LeZYS3QAA==",
-            "license": "Apache-2.0"
-        },
-        "node_modules/@grpc/proto-loader/node_modules/yargs": {
-            "version": "17.7.3",
-            "resolved": "https://registry.npmjs.org/yargs/-/yargs-17.7.3.tgz",
-            "integrity": "sha512-GZtjxm/J/4TSxuL3FNYjCmLktBTnIw/rVmKSIyKeYAZpmJB2ig9VauCC5xsa82GNKVKDAqpOn3KVzNt0zmrU0g==",
-            "license": "MIT",
-            "dependencies": {
-                "cliui": "^8.0.1",
-                "escalade": "^3.1.1",
-                "get-caller-file": "^2.0.5",
-                "require-directory": "^2.1.1",
-                "string-width": "^4.2.3",
-                "y18n": "^5.0.5",
-                "yargs-parser": "^21.1.1"
-            },
-            "engines": {
-                "node": ">=12"
-            }
-        },
-        "node_modules/@grpc/proto-loader/node_modules/yargs-parser": {
-            "version": "21.1.1",
-            "resolved": "https://registry.npmjs.org/yargs-parser/-/yargs-parser-21.1.1.tgz",
-            "integrity": "sha512-tVpsJW7DdjecAiFpbIB1e3qxIQsE6NoPc5/eTdrbbIC4h0LVsWhnoa3g+m2HclBIujHzsxZ4VJVA+GUuc2/LBw==",
-            "license": "ISC",
-            "engines": {
-                "node": ">=12"
-            }
-        },
-        "node_modules/@isaacs/cliui": {
-            "version": "8.0.2",
-            "resolved": "https://registry.npmjs.org/@isaacs/cliui/-/cliui-8.0.2.tgz",
-            "integrity": "sha512-O8jcjabXaleOG9DQ0+ARXWZBTfnP4WNAqzuiJK7ll44AmxGKv/J2M4TPjxjY3znBCfvBXFzucm1twdyFybFqEA==",
-            "license": "ISC",
-            "dependencies": {
-                "string-width": "^5.1.2",
-                "string-width-cjs": "npm:string-width@^4.2.0",
-                "strip-ansi": "^7.0.1",
-                "strip-ansi-cjs": "npm:strip-ansi@^6.0.1",
-                "wrap-ansi": "^8.1.0",
-                "wrap-ansi-cjs": "npm:wrap-ansi@^7.0.0"
-            },
-            "engines": {
-                "node": ">=12"
-            }
-        },
-        "node_modules/@isaacs/cliui/node_modules/ansi-regex": {
-            "version": "6.6.0",
-            "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.6.0.tgz",
-            "integrity": "sha512-XZ5apbzreCbXSKwPjJstu8R0zOi247w3XYwWxtwBXgpZrCyc1Ka7p9/xY0A9/diMewmHbEKz+FIraWaEWjlN5g==",
-            "license": "MIT",
-            "engines": {
-                "node": ">=12"
-            },
-            "funding": {
-                "url": "https://github.com/chalk/ansi-regex?sponsor=1"
-            }
-        },
-        "node_modules/@isaacs/cliui/node_modules/ansi-styles": {
-            "version": "6.2.3",
-            "resolved": "https://registry.npmjs.org/ansi-styles/-/ansi-styles-6.2.3.tgz",
-            "integrity": "sha512-4Dj6M28JB+oAH8kFkTLUo+a2jwOFkuqb3yucU0CANcRRUbxS0cP0nZYCGjcc3BNXwRIsUVmDGgzawme7zvJHvg==",
-            "license": "MIT",
-            "engines": {
-                "node": ">=12"
-            },
-            "funding": {
-                "url": "https://github.com/chalk/ansi-styles?sponsor=1"
-            }
-        },
-        "node_modules/@isaacs/cliui/node_modules/emoji-regex": {
-            "version": "9.2.2",
-            "resolved": "https://registry.npmjs.org/emoji-regex/-/emoji-regex-9.2.2.tgz",
-            "integrity": "sha512-L18DaJsXSUk2+42pv8mLs5jJT2hqFkFE4j21wOmgbUqsZ2hL72NsUU785g9RXgo3s0ZNgVl42TiHp3ZtOv/Vyg==",
-            "license": "MIT"
-        },
-        "node_modules/@isaacs/cliui/node_modules/string-width": {
-            "version": "5.1.2",
-            "resolved": "https://registry.npmjs.org/string-width/-/string-width-5.1.2.tgz",
-            "integrity": "sha512-HnLOCR3vjcY8beoNLtcjZ5/nxn2afmME6lhrDrebokqMap+XbeW8n9TXpPDOqdGK5qcI3oT0GKTW6wC7EMiVqA==",
-            "license": "MIT",
-            "dependencies": {
-                "eastasianwidth": "^0.2.0",
-                "emoji-regex": "^9.2.2",
-                "strip-ansi": "^7.0.1"
-            },
-            "engines": {
-                "node": ">=12"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/sindresorhus"
-            }
-        },
-        "node_modules/@isaacs/cliui/node_modules/strip-ansi": {
-            "version": "7.2.0",
-            "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-7.2.0.tgz",
-            "integrity": "sha512-yDPMNjp4WyfYBkHnjIRLfca1i6KMyGCtsVgoKe/z1+6vukgaENdgGBZt+ZmKPc4gavvEZ5OgHfHdrazhgNyG7w==",
-            "license": "MIT",
-            "dependencies": {
-                "ansi-regex": "^6.2.2"
-            },
-            "engines": {
-                "node": ">=12"
-            },
-            "funding": {
-                "url": "https://github.com/chalk/strip-ansi?sponsor=1"
-            }
-        },
-        "node_modules/@isaacs/cliui/node_modules/wrap-ansi": {
-            "version": "8.1.0",
-            "resolved": "https://registry.npmjs.org/wrap-ansi/-/wrap-ansi-8.1.0.tgz",
-            "integrity": "sha512-si7QWI6zUMq56bESFvagtmzMdGOtoxfR+Sez11Mobfc7tm+VkUckk9bW2UeffTGVUbOksxmSw0AA2gs8g71NCQ==",
-            "license": "MIT",
+        "node_modules/@grpc/proto-loader/node_modules/protobufjs": {
+            "version": "7.6.6",
+            "resolved": "https://registry.npmjs.org/protobufjs/-/protobufjs-7.6.6.tgz",
+            "integrity": "sha512-dYDWdjSl5RNb7SgPxGQcRU+GtvP7s2fpkrY0r432PcOIaZ0/rBcxEZnQN67iJhFuQiVw754JDoPruPCNdGsbjg==",
+            "hasInstallScript": true,
+            "license": "BSD-3-Clause",
             "dependencies": {
-                "ansi-styles": "^6.1.0",
-                "string-width": "^5.0.1",
-                "strip-ansi": "^7.0.1"
+                "@protobufjs/aspromise": "^1.1.2",
+                "@protobufjs/base64": "^1.1.2",
+                "@protobufjs/codegen": "^2.0.5",
+                "@protobufjs/eventemitter": "^1.1.1",
+                "@protobufjs/fetch": "^1.1.1",
+                "@protobufjs/float": "^1.0.2",
+                "@protobufjs/path": "^1.1.2",
+                "@protobufjs/pool": "^1.1.0",
+                "@protobufjs/utf8": "^1.1.1",
+                "@types/node": ">=13.7.0",
+                "long": "^5.3.2"
             },
             "engines": {
-                "node": ">=12"
-            },
-            "funding": {
-                "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
+                "node": ">=12.0.0"
             }
         },
         "node_modules/@isaacs/nonrecursive-glob-match": {
-            "version": "1.1.0",
-            "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.0.tgz",
-            "integrity": "sha512-GPm/Dbvk5RLmhRnxXIa7nTpK0xtl4E0wj0MslsuNiJ1FIROU+2+9lgUC/dgF7Ey4QCWhfEsgxilMRMCdHPfDfw==",
+            "version": "1.1.15",
+            "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.15.tgz",
+            "integrity": "sha512-k5L4bTNYePBv0vodIwXOLYyhJRHKI+V0imNgqVNZSAPf7m7Lsrt+4LwmiPAUAkFeNl/d5/V9c59S/IPSreedNg==",
             "license": "BlueOak-1.0.0"
         },
         "node_modules/@js-sdsl/ordered-map": {
@@ -353,9 +232,9 @@
             }
         },
         "node_modules/@one-ini/wasm": {
-            "version": "0.1.1",
-            "resolved": "https://registry.npmjs.org/@one-ini/wasm/-/wasm-0.1.1.tgz",
-            "integrity": "sha512-XuySG1E38YScSJoMlqovLru4KTUNSjgVTIjyh7qMX6aNN5HY5Ct5LhRJdxO79JtTzKfzV/bnWpz+zquYrISsvw==",
+            "version": "0.2.3",
+            "resolved": "https://registry.npmjs.org/@one-ini/wasm/-/wasm-0.2.3.tgz",
+            "integrity": "sha512-IGdUwmS5uJy9w+OSXIYtmZf6yMtYz18NZ4bm2Rg2oTCt/Cvp24VhpjhtaGG+bwwDs61T4rwAZAnxIOChy9AFiA==",
             "license": "MIT"
         },
         "node_modules/@opentelemetry/api": {
@@ -367,16 +246,6 @@
                 "node": ">=8.0.0"
             }
         },
-        "node_modules/@pkgjs/parseargs": {
-            "version": "0.11.0",
-            "resolved": "https://registry.npmjs.org/@pkgjs/parseargs/-/parseargs-0.11.0.tgz",
-            "integrity": "sha512-+1VkjdD0QBLPodGrJUeqarH8VAIvQODIbwh9XpP5Syisf7YoQgsJKPNFoqqLQlu+VQ/tVSshMR6loPMn8U+dPg==",
-            "license": "MIT",
-            "optional": true,
-            "engines": {
-                "node": ">=14"
-            }
-        },
         "node_modules/@protobufjs/aspromise": {
             "version": "1.1.2",
             "resolved": "https://registry.npmjs.org/@protobufjs/aspromise/-/aspromise-1.1.2.tgz",
@@ -435,21 +304,21 @@
             "license": "BSD-3-Clause"
         },
         "node_modules/@types/node": {
-            "version": "25.9.12",
-            "resolved": "https://registry.npmjs.org/@types/node/-/node-25.9.12.tgz",
-            "integrity": "sha512-49uWGmIcvfuuEnFIm83Pn7MGcDvdY8UQ3v3DF4O0ouWbElWTaT/HudacSntQwFrnLAgiMoKtXEVV5dFC+DZ2cQ==",
+            "version": "25.9.13",
+            "resolved": "https://registry.npmjs.org/@types/node/-/node-25.9.13.tgz",
+            "integrity": "sha512-vzPPlEs2Veumo9M6+khDmALe3ToEonwvctSNFye/nwEFS3KhUzyxCKfZkbZLnDi03qF4PfUiB81X7thgjAbntg==",
             "license": "MIT",
             "dependencies": {
                 "undici-types": ">=7.24.0 <7.24.7"
             }
         },
         "node_modules/abbrev": {
-            "version": "2.0.0",
-            "resolved": "https://registry.npmjs.org/abbrev/-/abbrev-2.0.0.tgz",
-            "integrity": "sha512-6/mh1E2u2YgEsCHdY0Yx5oW+61gZU+1vXaoiHHrpKeuRNNgFvS+/jrwHiQhB5apAf5oB7UB7E19ol2R2LKH8hQ==",
+            "version": "5.0.0",
+            "resolved": "https://registry.npmjs.org/abbrev/-/abbrev-5.0.0.tgz",
+            "integrity": "sha512-/XrFJgzQQQHpti1raDJC6m4ws6aNktmjBlhk8Fdlk7LwCEuDoieEJJY9OFHjfiFJFFRM2tK+Ky/IsfbbmlMu1w==",
             "license": "ISC",
             "engines": {
-                "node": "^14.17.0 || ^16.13.0 || >=18.0.0"
+                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
             }
         },
         "node_modules/agent-base": {
@@ -501,10 +370,20 @@
             }
         },
         "node_modules/argparse": {
-            "version": "2.0.1",
-            "resolved": "https://registry.npmjs.org/argparse/-/argparse-2.0.1.tgz",
-            "integrity": "sha512-8+9WqebbFzpX9OR+Wa6O29asIogeRMzcGtAINdpMHHyAg10f05aSFVBbcEqGf/PXw1EjAZ+q2/bEBg3DvurK3Q==",
-            "license": "Python-2.0"
+            "version": "3.0.5",
+            "resolved": "https://registry.npmjs.org/argparse/-/argparse-3.0.5.tgz",
+            "integrity": "sha512-U1dXhyJkpza1NJXMyVfCTWtELao3TFxb8BW060AdsHFNCOtfRxPCCB9vQTthvAJJv7WdSX1wFBc6r4/y/zeiyw==",
+            "funding": [
+                {
+                    "type": "github",
+                    "url": "https://github.com/sponsors/puzrin"
+                },
+                {
+                    "type": "github",
+                    "url": "https://github.com/sponsors/nodeca"
+                }
+            ],
+            "license": "PSF-2.0"
         },
         "node_modules/arrify": {
             "version": "3.0.0",
@@ -518,15 +397,6 @@
                 "url": "https://github.com/sponsors/sindresorhus"
             }
         },
-        "node_modules/at-least-node": {
-            "version": "1.0.0",
-            "resolved": "https://registry.npmjs.org/at-least-node/-/at-least-node-1.0.0.tgz",
-            "integrity": "sha512-+q/t7Ekv1EDY2l6Gda6LLiX14rU9TV20Wa3ofeQmwPFZbOMo9DXrLbOjFaaclkXKWidIaopwAObQDqwWtGUjqg==",
-            "license": "ISC",
-            "engines": {
-                "node": ">= 4.0.0"
-            }
-        },
         "node_modules/balanced-match": {
             "version": "4.0.4",
             "resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-4.0.4.tgz",
@@ -579,9 +449,9 @@
             }
         },
         "node_modules/brace-expansion": {
-            "version": "5.1.4",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.4.tgz",
-            "integrity": "sha512-67xbBmHsLUybwUsV3GakzDq/IcaE7bdwqj3BVasf47RkxthHS8jWUTDVydoODGiIUJbsgqDlII9SAIA83YlfHQ==",
+            "version": "5.1.6",
+            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.6.tgz",
+            "integrity": "sha512-5lEFQ+l0ycwynRkc7f9Cny32Pe2tmBvE2G7qtlXR+bFo270j9N0v5pUDuJQDzbzFPwVjEEijs70FMeAnv4bsSw==",
             "license": "MIT",
             "dependencies": {
                 "balanced-match": "^4.0.2"
@@ -590,30 +460,6 @@
                 "node": "20 || >=22"
             }
         },
-        "node_modules/buffer": {
-            "version": "5.7.1",
-            "resolved": "https://registry.npmjs.org/buffer/-/buffer-5.7.1.tgz",
-            "integrity": "sha512-EHcyIPBQ4BSGlvjB16k5KgAJ27CIsHY/2JBmCRReo48y9rQ3MaUzWX3KVlBa4U7MyX02HdVj0K7C3WaB3ju7FQ==",
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/feross"
-                },
-                {
-                    "type": "patreon",
-                    "url": "https://www.patreon.com/feross"
-                },
-                {
-                    "type": "consulting",
-                    "url": "https://feross.org/support"
-                }
-            ],
-            "license": "MIT",
-            "dependencies": {
-                "base64-js": "^1.3.1",
-                "ieee754": "^1.1.13"
-            }
-        },
         "node_modules/buffer-equal-constant-time": {
             "version": "1.0.1",
             "resolved": "https://registry.npmjs.org/buffer-equal-constant-time/-/buffer-equal-constant-time-1.0.1.tgz",
@@ -621,29 +467,32 @@
             "license": "BSD-3-Clause"
         },
         "node_modules/chokidar": {
-            "version": "4.0.3",
-            "resolved": "https://registry.npmjs.org/chokidar/-/chokidar-4.0.3.tgz",
-            "integrity": "sha512-Qgzu8kfBvo+cA4962jnP1KkS6Dop5NS6g7R5LFYJr4b8Ub94PPQXUksCw9PvXoeXPRRddRNC5C1JQUR2SMGtnA==",
+            "version": "6.0.1",
+            "resolved": "https://registry.npmjs.org/chokidar/-/chokidar-6.0.1.tgz",
+            "integrity": "sha512-DdCUGv60+pqzfkIoaZhg1n+tbyRB7BpSoBgcTX0d+rIVjrOqOC0VjBjkqMN207DzuCyzSpKOS4rqNCTS7VMCpA==",
             "license": "MIT",
             "dependencies": {
-                "readdirp": "^4.0.1"
+                "readdirp": "^5.1.1"
             },
             "engines": {
-                "node": ">= 14.16.0"
+                "node": ">= 20.19.0"
             },
             "funding": {
                 "url": "https://paulmillr.com/funding/"
             }
         },
         "node_modules/cliui": {
-            "version": "7.0.4",
-            "resolved": "https://registry.npmjs.org/cliui/-/cliui-7.0.4.tgz",
-            "integrity": "sha512-OcRE68cOsVMXp1Yvonl/fzkQOyjLSu/8bhPDfQt0e0/Eb283TKP20Fs2MqoPsr9SwA595rRCA+QMzYc9nBP+JQ==",
+            "version": "8.0.1",
+            "resolved": "https://registry.npmjs.org/cliui/-/cliui-8.0.1.tgz",
+            "integrity": "sha512-BSeNnyus75C4//NQ9gQt1/csTXyo/8Sb+afLAkzAptFuMsod9HFokGNudZpi/oQV73hnVK+sR+5PVRMd+Dr7YQ==",
             "license": "ISC",
             "dependencies": {
                 "string-width": "^4.2.0",
-                "strip-ansi": "^6.0.0",
+                "strip-ansi": "^6.0.1",
                 "wrap-ansi": "^7.0.0"
+            },
+            "engines": {
+                "node": ">=12"
             }
         },
         "node_modules/color-convert": {
@@ -665,12 +514,12 @@
             "license": "MIT"
         },
         "node_modules/commander": {
-            "version": "10.0.1",
-            "resolved": "https://registry.npmjs.org/commander/-/commander-10.0.1.tgz",
-            "integrity": "sha512-y4Mg2tXshplEbSGzx7amzPwKKOCGuoSRP/CjEdwwk0FOGlUbq6lKuoyDZTNZkmxHdJtp54hdfY/JUrdL7Xfdug==",
+            "version": "15.1.0",
+            "resolved": "https://registry.npmjs.org/commander/-/commander-15.1.0.tgz",
+            "integrity": "sha512-cgnQ88TRrWcC7pVq46RzJVRMktu3W2RcbnoidnfBsl1bmDCBwJS/udcIZpKoCrbAYYaCqsz1yZCVIgbIaU3ddQ==",
             "license": "MIT",
             "engines": {
-                "node": ">=14"
+                "node": ">=22.12.0"
             }
         },
         "node_modules/config-chain": {
@@ -683,20 +532,6 @@
                 "proto-list": "~1.2.1"
             }
         },
-        "node_modules/cross-spawn": {
-            "version": "7.1.2",
-            "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.1.2.tgz",
-            "integrity": "sha512-8BPK2r+sKWC8sDinRwLwrFMq2lXTBBwzYYEB9LiCznfMurOi4FOvQflq3XOLGG+HPdMSVpe+k/s96+AtDEOgPg==",
-            "license": "MIT",
-            "dependencies": {
-                "path-key": "^3.1.0",
-                "shebang-command": "^2.0.0",
-                "which": "^2.0.1"
-            },
-            "engines": {
-                "node": ">= 8"
-            }
-        },
         "node_modules/data-uri-to-buffer": {
             "version": "4.0.1",
             "resolved": "https://registry.npmjs.org/data-uri-to-buffer/-/data-uri-to-buffer-4.0.1.tgz",
@@ -735,12 +570,6 @@
                 "stream-shift": "^1.0.2"
             }
         },
-        "node_modules/eastasianwidth": {
-            "version": "0.2.0",
-            "resolved": "https://registry.npmjs.org/eastasianwidth/-/eastasianwidth-0.2.0.tgz",
-            "integrity": "sha512-I88TYZWc9XiYHRQ4/3c5rjjfgkjhLyW2luGIheGERbNQ6OY7yTybanSpDXZa8y7VUP9YmDcYa+eyq4ca7iLqWA==",
-            "license": "MIT"
-        },
         "node_modules/ecdsa-sig-formatter": {
             "version": "1.0.11",
             "resolved": "https://registry.npmjs.org/ecdsa-sig-formatter/-/ecdsa-sig-formatter-1.0.11.tgz",
@@ -751,51 +580,21 @@
             }
         },
         "node_modules/editorconfig": {
-            "version": "1.0.7",
-            "resolved": "https://registry.npmjs.org/editorconfig/-/editorconfig-1.0.7.tgz",
-            "integrity": "sha512-e0GOtq/aTQhVdNyDU9e02+wz9oDDM+SIOQxWME2QRjzRX5yyLAuHDE+0aE8vHb9XRC8XD37eO2u57+F09JqFhw==",
+            "version": "4.0.3",
+            "resolved": "https://registry.npmjs.org/editorconfig/-/editorconfig-4.0.3.tgz",
+            "integrity": "sha512-tfCs+oT3eHITRgHQ7FpwZQxUMGgE8lTmfqx7S6DZv6wfINqpKICYz26OTV9igP2zypumJk6JcobNWMq7ODb/oA==",
             "license": "MIT",
             "dependencies": {
-                "@one-ini/wasm": "0.1.1",
-                "commander": "^10.0.0",
-                "minimatch": "^9.0.1",
-                "semver": "^7.5.3"
+                "@one-ini/wasm": "0.2.3",
+                "commander": "^15.1.0",
+                "minimatch": "~11.0.10",
+                "verkit": "^0.5.0"
             },
             "bin": {
                 "editorconfig": "bin/editorconfig"
             },
             "engines": {
-                "node": ">=14"
-            }
-        },
-        "node_modules/editorconfig/node_modules/balanced-match": {
-            "version": "1.0.2",
-            "resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-1.0.2.tgz",
-            "integrity": "sha512-3oSeUO0TMV67hN1AmbXsK4yaqU7tjiHlbxRDZOpH0KW9+CeX4bRAaX0Anxt0tx2MrpRpWwQaPwIlISEJhYU5Pw==",
-            "license": "MIT"
-        },
-        "node_modules/editorconfig/node_modules/brace-expansion": {
-            "version": "2.1.8",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.1.8.tgz",
-            "integrity": "sha512-BnlDzDYQoplTsZSvPi86CNzmbcb07X8ufR8fk1zivaiEJlXJkiq1MQyDCVmlWcsWbj6aWXqHnrwwevbrm/Saig==",
-            "license": "MIT",
-            "dependencies": {
-                "balanced-match": "^1.0.0"
-            }
-        },
-        "node_modules/editorconfig/node_modules/minimatch": {
-            "version": "9.0.9",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.9.tgz",
-            "integrity": "sha512-OBwBN9AL4dqmETlpS2zasx+vTeWclWzkblfZk7KTA5j3jeOONz/tRCnZomUyvNg83wL5Zv9Ss6HMJXAgL8R2Yg==",
-            "license": "ISC",
-            "dependencies": {
-                "brace-expansion": "^2.0.2"
-            },
-            "engines": {
-                "node": ">=16 || 14 >=14.17"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
+                "node": ">=22"
             }
         },
         "node_modules/emoji-regex": {
@@ -857,22 +656,6 @@
             "integrity": "sha512-MI1qs7Lo4Syw0EOzUl0xjs2lsoeqFku44KpngfIduHBYvzm8h2+7K8YMQh1JtVVVrUvhLpNwqVi4DERegUJhPQ==",
             "license": "Apache-2.0"
         },
-        "node_modules/foreground-child": {
-            "version": "3.3.1",
-            "resolved": "https://registry.npmjs.org/foreground-child/-/foreground-child-3.3.1.tgz",
-            "integrity": "sha512-gIXjKqtFuWEgzFRJA9WCQeSJLZDjgJUOMCMzxtvFq/37KojM1BFGufqsCy0r4qSQmYLsZYMeyRqzIWOMup03sw==",
-            "license": "ISC",
-            "dependencies": {
-                "cross-spawn": "^7.0.6",
-                "signal-exit": "^4.0.1"
-            },
-            "engines": {
-                "node": ">=14"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            }
-        },
         "node_modules/formdata-polyfill": {
             "version": "4.0.10",
             "resolved": "https://registry.npmjs.org/formdata-polyfill/-/formdata-polyfill-4.0.10.tgz",
@@ -886,18 +669,17 @@
             }
         },
         "node_modules/fs-extra": {
-            "version": "9.1.0",
-            "resolved": "https://registry.npmjs.org/fs-extra/-/fs-extra-9.1.0.tgz",
-            "integrity": "sha512-hcg3ZmepS30/7BSFqRvoo3DOMQu7IjqxO5nCDt+zM9XWjb33Wg7ziNT+Qvqbuc3+gWpzO02JubVyk2G4Zvo1OQ==",
+            "version": "11.4.1",
+            "resolved": "https://registry.npmjs.org/fs-extra/-/fs-extra-11.4.1.tgz",
+            "integrity": "sha512-KYAb4c9BJQI6QqGKthV68OHe0badztdXJWKo0WtBA9IuCFPTKvE5ZdUBglP833aMjhaSPNO4A5j/EkzZtGlKjA==",
             "license": "MIT",
             "dependencies": {
-                "at-least-node": "^1.0.0",
                 "graceful-fs": "^4.2.0",
                 "jsonfile": "^6.0.1",
                 "universalify": "^2.0.0"
             },
             "engines": {
-                "node": ">=10"
+                "node": ">=14.14"
             }
         },
         "node_modules/gaxios": {
@@ -938,26 +720,25 @@
             }
         },
         "node_modules/glob": {
-            "version": "14.0.6",
-            "resolved": "https://registry.npmjs.org/glob/-/glob-14.0.6.tgz",
-            "integrity": "sha512-OwXjVP2svY5EyLY75Vek96C8qK43gqrt4xsZ+qSILdnaEiJPXkd62mcfUSNx/TQErQRdu5uM5kF67sfONragKw==",
+            "version": "15.0.21",
+            "resolved": "https://registry.npmjs.org/glob/-/glob-15.0.21.tgz",
+            "integrity": "sha512-UMX6Kc86y1UWPutrMn4XqfqDsCQMwvZN58FhO9SKYQ4F4Ygj/u6E66XkbGSc2Fgkk8ePiGGqcxHSUhA8GBJceQ==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
-                "minimatch": "^11.0.5",
-                "minipass": "^7.1.3",
-                "path-scurry": "^3.0.0"
+                "minimatch": "^11.0.33",
+                "path-scurry": "^4.1.8"
             },
             "engines": {
-                "node": "18 || 20 || >=22"
+                "node": "20 || >=22"
             },
             "funding": {
                 "url": "https://github.com/sponsors/isaacs"
             }
         },
         "node_modules/google-auth-library": {
-            "version": "11.4.0",
-            "resolved": "https://registry.npmjs.org/google-auth-library/-/google-auth-library-11.4.0.tgz",
-            "integrity": "sha512-srwp45k3yG3hyZhE/RphOhRyFO5bEW7uSKtDfJ8qBL76bgP7gRO16rFbXAF1yzltPPaPLzSG+irOCrtnMONiQg==",
+            "version": "11.4.1",
+            "resolved": "https://registry.npmjs.org/google-auth-library/-/google-auth-library-11.4.1.tgz",
+            "integrity": "sha512-PendZ+c9zzT1LeDURlleb9yzRsuPQbettzSNd5xZlsNPPOG774NVQhWBwa3gMBmUk0w9L9SHGVYqgj2Ed/lB+g==",
             "license": "Apache-2.0",
             "dependencies": {
                 "base64-js": "^1.3.0",
@@ -972,9 +753,9 @@
             }
         },
         "node_modules/google-gax": {
-            "version": "6.18.0",
-            "resolved": "https://registry.npmjs.org/google-gax/-/google-gax-6.18.0.tgz",
-            "integrity": "sha512-gv5OTOQ0RDINe2RaXLzYjssxi8C7HmrP+lDOZUFYEr9bXtz5NKF/HprcvjgYQRxxj9C9BA6Gk41eryZQHlcVig==",
+            "version": "6.18.1",
+            "resolved": "https://registry.npmjs.org/google-gax/-/google-gax-6.18.1.tgz",
+            "integrity": "sha512-lERnZaz76OyOK+B6BEvTyqqUJUKtR1i4ktKalY9QCfRbW1TmrT/SbbxNHMbzjLTRA3vGbzBeEGGb8PGD/FtXxg==",
             "license": "Apache-2.0",
             "dependencies": {
                 "@grpc/grpc-js": "^1.12.6",
@@ -993,6 +774,29 @@
                 "node": ">=22"
             }
         },
+        "node_modules/google-gax/node_modules/protobufjs": {
+            "version": "7.6.6",
+            "resolved": "https://registry.npmjs.org/protobufjs/-/protobufjs-7.6.6.tgz",
+            "integrity": "sha512-dYDWdjSl5RNb7SgPxGQcRU+GtvP7s2fpkrY0r432PcOIaZ0/rBcxEZnQN67iJhFuQiVw754JDoPruPCNdGsbjg==",
+            "hasInstallScript": true,
+            "license": "BSD-3-Clause",
+            "dependencies": {
+                "@protobufjs/aspromise": "^1.1.2",
+                "@protobufjs/base64": "^1.1.2",
+                "@protobufjs/codegen": "^2.0.5",
+                "@protobufjs/eventemitter": "^1.1.1",
+                "@protobufjs/fetch": "^1.1.1",
+                "@protobufjs/float": "^1.0.2",
+                "@protobufjs/path": "^1.1.2",
+                "@protobufjs/pool": "^1.1.0",
+                "@protobufjs/utf8": "^1.1.1",
+                "@types/node": ">=13.7.0",
+                "long": "^5.3.2"
+            },
+            "engines": {
+                "node": ">=12.0.0"
+            }
+        },
         "node_modules/google-logging-utils": {
             "version": "2.4.0",
             "resolved": "https://registry.npmjs.org/google-logging-utils/-/google-logging-utils-2.4.0.tgz",
@@ -1021,9 +825,9 @@
             "license": "BlueOak-1.0.0"
         },
         "node_modules/html-entities": {
-            "version": "2.6.0",
-            "resolved": "https://registry.npmjs.org/html-entities/-/html-entities-2.6.0.tgz",
-            "integrity": "sha512-kig+rMn/QOVRvr7c86gQ8lWXq+Hkv6CbAH1hLu+RG338StTpE8Z0b44SDVaqVu7HGKf27frdmUYEs9hTUX/cLQ==",
+            "version": "2.6.4",
+            "resolved": "https://registry.npmjs.org/html-entities/-/html-entities-2.6.4.tgz",
+            "integrity": "sha512-0fjvoQ2BZePxkqBplTZgNJeyqVKc0SLpuYxYE/REUoNmAyX954YJQVNeL+l7rTx3MnUcJDqXKBQSD61fnpBxwA==",
             "funding": [
                 {
                     "type": "github",
@@ -1050,9 +854,9 @@
             }
         },
         "node_modules/https-proxy-agent": {
-            "version": "7.0.6",
-            "resolved": "https://registry.npmjs.org/https-proxy-agent/-/https-proxy-agent-7.0.6.tgz",
-            "integrity": "sha512-vK9P5/iUfdl95AI+JVyUuIcVtd4ofvtrOr3HNtM2yxC9bnMbEdp3x01OhQNnjb8IJYi38VlTE3mBXwcfvywuSw==",
+            "version": "7.0.7",
+            "resolved": "https://registry.npmjs.org/https-proxy-agent/-/https-proxy-agent-7.0.7.tgz",
+            "integrity": "sha512-4dSsCwudKOIIbrSiIobseg/r+lweE7/fM6i7pfyi3XfWfESIDDy2J2hPD8WkrYpQdMSUVXoneLItp6yU0+9pLQ==",
             "license": "MIT",
             "dependencies": {
                 "agent-base": "^7.1.2",
@@ -1062,30 +866,10 @@
                 "node": ">= 14"
             }
         },
-        "node_modules/ieee754": {
-            "version": "1.2.1",
-            "resolved": "https://registry.npmjs.org/ieee754/-/ieee754-1.2.1.tgz",
-            "integrity": "sha512-dcyqhDvX1C46lXZcVqCpK+FtMRQVdIMN6/Df5js2zouUsqG7I6sFxitIC+7KYK29KdXOLHdu9zL4sFnoVQnqaA==",
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/feross"
-                },
-                {
-                    "type": "patreon",
-                    "url": "https://www.patreon.com/feross"
-                },
-                {
-                    "type": "consulting",
-                    "url": "https://feross.org/support"
-                }
-            ],
-            "license": "BSD-3-Clause"
-        },
         "node_modules/ignore": {
-            "version": "7.0.17",
-            "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.17.tgz",
-            "integrity": "sha512-0c3zcBRlWmcKhcIQWckzkYncJRv5HHB8O32wO/FcWL8DDXWDJgiEF6SX9ThbTv5h/eZ+xJK+VvDjjQ+cQJhp3Q==",
+            "version": "7.0.19",
+            "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.19.tgz",
+            "integrity": "sha512-dCpERGuqnM2t8mqY1DeOi3McgAs3IgQvh/VR26Zlh6MAxw8xjhTt3P07W4jSxHltgraoTQ7cGosQpGmvB6by3A==",
             "license": "MIT",
             "engines": {
                 "node": ">= 4"
@@ -1112,38 +896,17 @@
                 "node": ">=8"
             }
         },
-        "node_modules/isexe": {
-            "version": "2.0.0",
-            "resolved": "https://registry.npmjs.org/isexe/-/isexe-2.0.0.tgz",
-            "integrity": "sha512-RHxMLp9lnKHGHRng9QFhRCMbYAcVpn69smSGcq3f36xjgVVWThj4qqLbTLlq7Ssj8B+fIQ1EuCEGI2lKsyQeIw==",
-            "license": "ISC"
-        },
-        "node_modules/jackspeak": {
-            "version": "3.4.3",
-            "resolved": "https://registry.npmjs.org/jackspeak/-/jackspeak-3.4.3.tgz",
-            "integrity": "sha512-OGlZQpz2yfahA/Rd1Y8Cd9SIEsqvXkLVoSw/cgwhnhFMDbsQFeZYoJJ7bIZBS9BcamUW96asq/npPWugM+RQBw==",
-            "license": "BlueOak-1.0.0",
-            "dependencies": {
-                "@isaacs/cliui": "^8.0.2"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            },
-            "optionalDependencies": {
-                "@pkgjs/parseargs": "^0.11.0"
-            }
-        },
         "node_modules/js-beautify": {
-            "version": "1.15.4",
-            "resolved": "https://registry.npmjs.org/js-beautify/-/js-beautify-1.15.4.tgz",
-            "integrity": "sha512-9/KXeZUKKJwqCXUdBxFJ3vPh467OCckSBmYDwSK/EtV090K+iMJ7zx2S3HLVDIWFQdqMIsZWbnaGiba18aWhaA==",
+            "version": "2.1.0",
+            "resolved": "https://registry.npmjs.org/js-beautify/-/js-beautify-2.1.0.tgz",
+            "integrity": "sha512-uKdsShaq+kxJddFWS8PRU4qH+Zf667Eiy893lEbqoieYCg968p4p2zrfx9dtr8RorrzTU6RzIIM6MUsIH98zYg==",
             "license": "MIT",
             "dependencies": {
                 "config-chain": "^1.1.13",
-                "editorconfig": "^1.0.4",
-                "glob": "^10.4.2",
-                "js-cookie": "^3.0.5",
-                "nopt": "^7.2.1"
+                "editorconfig": "^4.0.3",
+                "glob": "^15.0.8",
+                "js-cookie": "^3.0.8",
+                "nopt": "^10.0.1"
             },
             "bin": {
                 "css-beautify": "js/bin/css-beautify.js",
@@ -1151,80 +914,7 @@
                 "js-beautify": "js/bin/js-beautify.js"
             },
             "engines": {
-                "node": ">=14"
-            }
-        },
-        "node_modules/js-beautify/node_modules/balanced-match": {
-            "version": "1.0.2",
-            "resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-1.0.2.tgz",
-            "integrity": "sha512-3oSeUO0TMV67hN1AmbXsK4yaqU7tjiHlbxRDZOpH0KW9+CeX4bRAaX0Anxt0tx2MrpRpWwQaPwIlISEJhYU5Pw==",
-            "license": "MIT"
-        },
-        "node_modules/js-beautify/node_modules/brace-expansion": {
-            "version": "2.1.8",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.1.8.tgz",
-            "integrity": "sha512-BnlDzDYQoplTsZSvPi86CNzmbcb07X8ufR8fk1zivaiEJlXJkiq1MQyDCVmlWcsWbj6aWXqHnrwwevbrm/Saig==",
-            "license": "MIT",
-            "dependencies": {
-                "balanced-match": "^1.0.0"
-            }
-        },
-        "node_modules/js-beautify/node_modules/glob": {
-            "version": "10.5.0",
-            "resolved": "https://registry.npmjs.org/glob/-/glob-10.5.0.tgz",
-            "integrity": "sha512-DfXN8DfhJ7NH3Oe7cFmu3NCu1wKbkReJ8TorzSAFbSKrlNaQSKfIzqYqVY8zlbs2NLBbWpRiU52GX2PbaBVNkg==",
-            "deprecated": "Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me",
-            "license": "ISC",
-            "dependencies": {
-                "foreground-child": "^3.1.0",
-                "jackspeak": "^3.1.2",
-                "minimatch": "^9.0.4",
-                "minipass": "^7.1.2",
-                "package-json-from-dist": "^1.0.0",
-                "path-scurry": "^1.11.1"
-            },
-            "bin": {
-                "glob": "dist/esm/bin.mjs"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            }
-        },
-        "node_modules/js-beautify/node_modules/lru-cache": {
-            "version": "10.4.3",
-            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-10.4.3.tgz",
-            "integrity": "sha512-JNAzZcXrCt42VGLuYz0zfAzDfAvJWW6AfYlDBQyDV5DClI2m5sAmK+OIO7s59XfsRsWHp02jAJrRadPRGTt6SQ==",
-            "license": "ISC"
-        },
-        "node_modules/js-beautify/node_modules/minimatch": {
-            "version": "9.0.9",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.9.tgz",
-            "integrity": "sha512-OBwBN9AL4dqmETlpS2zasx+vTeWclWzkblfZk7KTA5j3jeOONz/tRCnZomUyvNg83wL5Zv9Ss6HMJXAgL8R2Yg==",
-            "license": "ISC",
-            "dependencies": {
-                "brace-expansion": "^2.0.2"
-            },
-            "engines": {
-                "node": ">=16 || 14 >=14.17"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            }
-        },
-        "node_modules/js-beautify/node_modules/path-scurry": {
-            "version": "1.11.1",
-            "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-1.11.1.tgz",
-            "integrity": "sha512-Xa4Nw17FS9ApQFJ9umLiJS4orGjm7ZzwUrwamcGQuHSzDyth9boKDaycYdDcZDuqYATXw4HFXgaqWTctW/v1HA==",
-            "license": "BlueOak-1.0.0",
-            "dependencies": {
-                "lru-cache": "^10.2.0",
-                "minipass": "^5.0.0 || ^6.0.2 || ^7.0.0"
-            },
-            "engines": {
-                "node": ">=16 || 14 >=14.18"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
+                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
             }
         },
         "node_modules/js-cookie": {
@@ -1234,9 +924,9 @@
             "license": "MIT"
         },
         "node_modules/js-yaml": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.3.tgz",
-            "integrity": "sha512-Ba8qCsNXxvfnGJyExbqwstn5IFwq8XC2HkzWmJasttDy0B+wDPhZ6CfwcSpSUcgjChic8VBPQG0yumFhofT0rQ==",
+            "version": "5.7.0",
+            "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-5.7.0.tgz",
+            "integrity": "sha512-CA3rknHSGShsUUTKqxYOFiED5LyEVufr5trNeTW7N3Ex+blpzZ4q7z0Ltqal0mZBoJYpWr++A89Rz6JSTPTaEg==",
             "funding": [
                 {
                     "type": "github",
@@ -1249,10 +939,10 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "argparse": "^2.0.1"
+                "argparse": "^3.0.3"
             },
             "bin": {
-                "js-yaml": "bin/js-yaml.js"
+                "js-yaml": "bin/js-yaml.mjs"
             }
         },
         "node_modules/json-bigint": {
@@ -1265,9 +955,9 @@
             }
         },
         "node_modules/json-with-bigint": {
-            "version": "3.5.13",
-            "resolved": "https://registry.npmjs.org/json-with-bigint/-/json-with-bigint-3.5.13.tgz",
-            "integrity": "sha512-kNq8c0VHwiWTX8JjrEWtav+XbzVp4Du/Oiv5gYoz43fU9f42FNi8JXpNnqC+FHfu54VSxsfrJ+1ObKcQ2r5DGQ==",
+            "version": "3.5.14",
+            "resolved": "https://registry.npmjs.org/json-with-bigint/-/json-with-bigint-3.5.14.tgz",
+            "integrity": "sha512-YHTBLquz1HDrXAtwArbu3f7WYHrjFfvOzGUppIyOEBIK1hwku+GrCIqHMY42KYZhaJefCPvmSSRLG13/544V/w==",
             "license": "MIT"
         },
         "node_modules/jsonfile": {
@@ -1283,9 +973,9 @@
             }
         },
         "node_modules/jwa": {
-            "version": "2.0.1",
-            "resolved": "https://registry.npmjs.org/jwa/-/jwa-2.0.1.tgz",
-            "integrity": "sha512-hRF04fqJIP8Abbkq5NKGN0Bbr3JxlQ+qhZufXVr0DvujKy93ZCbXZMHDL4EOtodSbCWxOqR8MS1tXA5hwqCXDg==",
+            "version": "2.0.2",
+            "resolved": "https://registry.npmjs.org/jwa/-/jwa-2.0.2.tgz",
+            "integrity": "sha512-mDU7wIfQ2BLa8FpQfK96Kj+yzTGklqQSVMv8lE4xxffUPtPU/IDPIAgvl+x8alQ0+/mqKmQYaQOHSB7WQO3HMg==",
             "license": "MIT",
             "dependencies": {
                 "buffer-equal-constant-time": "^1.0.1",
@@ -1310,28 +1000,19 @@
             "license": "MIT"
         },
         "node_modules/long": {
-            "version": "4.0.0",
-            "resolved": "https://registry.npmjs.org/long/-/long-4.0.0.tgz",
-            "integrity": "sha512-XsP+KhQif4bjX1kbuSiySJFNAehNxgLb6hPRGJ9QsUr8ajHkuXGdrHmFUTUUXhDwVX2R5bY4JNZEwbUiMhV+MA==",
+            "version": "5.3.2",
+            "resolved": "https://registry.npmjs.org/long/-/long-5.3.2.tgz",
+            "integrity": "sha512-mNAgZ1GmyNhD7AuqnTG3/VQ26o760+ZYBPKjPvugO8+nLbYfX6TVpJPseBvopbdY+qpZ/lKUnmEc1LeZYS3QAA==",
             "license": "Apache-2.0"
         },
-        "node_modules/lru-cache": {
-            "version": "11.5.4",
-            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.4.tgz",
-            "integrity": "sha512-B8nJCTi8JuSaDBg0tBdnImV6j5O2CXaqKfdj24ZTCFbyivN8KZ2Z+RL3aHjwJAfLutD9cNnObG4SIgW4gMufiw==",
-            "license": "BlueOak-1.0.0",
-            "engines": {
-                "node": "20 || >=22"
-            }
-        },
         "node_modules/minimatch": {
-            "version": "11.0.12",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.12.tgz",
-            "integrity": "sha512-dGyog28vhmnAFXZovYZ1g2HRZoWBXiVSkNSttBGkPU/1u33JN7ZX/iY+xsXbrDcTkkFfeG9kLrJ89IuHZvoxRg==",
+            "version": "11.0.33",
+            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.33.tgz",
+            "integrity": "sha512-c3tJtUdqWVMukGJK5Zuw5Ch4dWm3iUYV6+dnHEiAoXedMbXpXBJiP21ZOiUOlYQmsgvORlVZih5gVlDqGQ0ddw==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
-                "@isaacs/nonrecursive-glob-match": "^1.1.0",
-                "brace-expansion": "^5.0.12"
+                "@isaacs/nonrecursive-glob-match": "^1.1.15",
+                "brace-expansion": "^5.1.6"
             },
             "engines": {
                 "node": "20 || >=22"
@@ -1340,15 +1021,6 @@
                 "url": "https://github.com/sponsors/isaacs"
             }
         },
-        "node_modules/minipass": {
-            "version": "7.1.3",
-            "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.3.tgz",
-            "integrity": "sha512-tEBHqDnIoM/1rXME1zgka9g6Q2lcoCkxHLuc7ODJ5BxbP5d4c2Z5cGgtXAku59200Cx7diuHTOYfSBD8n6mm8A==",
-            "license": "BlueOak-1.0.0",
-            "engines": {
-                "node": ">=16 || 14 >=14.17"
-            }
-        },
         "node_modules/monaco-editor": {
             "version": "0.44.0",
             "resolved": "https://registry.npmjs.org/monaco-editor/-/monaco-editor-0.44.0.tgz",
@@ -1367,12 +1039,6 @@
             "integrity": "sha512-6FlzubTLZG3J2a/NVCAleEhjzq5oxgHyaCU9yYXvcLsvoVaHJq/s5xXI6/XXP6tz7R9xAOtHnSO/tXtF3WRTlA==",
             "license": "MIT"
         },
-        "node_modules/next-tick": {
-            "version": "1.1.0",
-            "resolved": "https://registry.npmjs.org/next-tick/-/next-tick-1.1.0.tgz",
-            "integrity": "sha512-CXdUiJembsNjuToQvxayPZF9Vqht7hewsvy2sOWafLvi2awflj9mOC6bHIg50orX8IJvWKY9wYQ/zB2kogPslQ==",
-            "license": "ISC"
-        },
         "node_modules/node-domexception": {
             "version": "1.0.0",
             "resolved": "https://registry.npmjs.org/node-domexception/-/node-domexception-1.0.0.tgz",
@@ -1412,18 +1078,18 @@
             }
         },
         "node_modules/nopt": {
-            "version": "7.2.1",
-            "resolved": "https://registry.npmjs.org/nopt/-/nopt-7.2.1.tgz",
-            "integrity": "sha512-taM24ViiimT/XntxbPyJQzCG+p4EKOpgD3mxFwW38mGjVUrfERQOeY4EDHjdnptttfHuHQXFx+lTP08Q+mLa/w==",
+            "version": "10.0.1",
+            "resolved": "https://registry.npmjs.org/nopt/-/nopt-10.0.1.tgz",
+            "integrity": "sha512-df3sBr/6ax9hSGuC3CspvLlbnX8cP5L5nZwXF8cGN8l0zSWR6BvzmQ6jPUKjvo6+/xdpkNvEcucBNUdBeeV13g==",
             "license": "ISC",
             "dependencies": {
-                "abbrev": "^2.0.0"
+                "abbrev": "^5.0.0"
             },
             "bin": {
                 "nopt": "bin/nopt.js"
             },
             "engines": {
-                "node": "^14.17.0 || ^16.13.0 || >=18.0.0"
+                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
             }
         },
         "node_modules/object-hash": {
@@ -1436,13 +1102,10 @@
             }
         },
         "node_modules/object-sizeof": {
-            "version": "1.6.3",
-            "resolved": "https://registry.npmjs.org/object-sizeof/-/object-sizeof-1.6.3.tgz",
-            "integrity": "sha512-LGtilAKuDGKCcvu1Xg3UvAhAeJJlFmblo3faltmOQ80xrGwAHxnauIXucalKdTEksHp/Pq9tZGz1hfyEmjFJPQ==",
-            "license": "MIT",
-            "dependencies": {
-                "buffer": "^5.6.0"
-            }
+            "version": "3.0.1",
+            "resolved": "https://registry.npmjs.org/object-sizeof/-/object-sizeof-3.0.1.tgz",
+            "integrity": "sha512-YD85507hGtRptDyNcemDUXgKTtNT5pdtyOLuGc7GlN2eeDRuqIji+2PqX+Xl3ZAVN3yw4HpZ68n/bvTsGXPnRw==",
+            "license": "MIT"
         },
         "node_modules/once": {
             "version": "1.4.0",
@@ -1454,46 +1117,27 @@
             }
         },
         "node_modules/p-defer": {
-            "version": "1.0.0",
-            "resolved": "https://registry.npmjs.org/p-defer/-/p-defer-1.0.0.tgz",
-            "integrity": "sha512-wB3wfAxZpk2AzOfUMJNL+d36xothRSyj8EXOa4f6GMqYDN9BJaaSISbsk+wS9abmnebVw95C2Kb5t85UmpCxuw==",
+            "version": "3.0.0",
+            "resolved": "https://registry.npmjs.org/p-defer/-/p-defer-3.0.0.tgz",
+            "integrity": "sha512-ugZxsxmtTln604yeYd29EGrNhazN2lywetzpKhfmQjW/VJmhpDmWbiX+h0zL8V91R0UXkhb3KtPmyq9PZw3aYw==",
             "license": "MIT",
             "engines": {
-                "node": ">=4"
+                "node": ">=8"
             }
         },
-        "node_modules/package-json-from-dist": {
-            "version": "1.0.1",
-            "resolved": "https://registry.npmjs.org/package-json-from-dist/-/package-json-from-dist-1.0.1.tgz",
-            "integrity": "sha512-UEZIS3/by4OC8vL3P2dTXRETpebLI2NiI5vIrjaD/5UtrkFX/tNbwjTSRAGC/+7CAo2pIcBaRgWmcBBHcsaCIw==",
-            "license": "BlueOak-1.0.0"
-        },
         "node_modules/parse-duration": {
             "version": "2.1.11",
             "resolved": "https://registry.npmjs.org/parse-duration/-/parse-duration-2.1.11.tgz",
             "integrity": "sha512-Z1Njr25ZXSDXdN6u5s2rtnn4khB/Yc+/p0kWhJFnvCWJhDsf5hAv7AO0xMa/nF7uafwwi2JxIp6TGx9CTX4diQ==",
             "license": "MIT"
         },
-        "node_modules/path-key": {
-            "version": "3.1.1",
-            "resolved": "https://registry.npmjs.org/path-key/-/path-key-3.1.1.tgz",
-            "integrity": "sha512-ojmeN0qd+y0jszEtoY48r0Peq5dwMEkIlCOu6Q5f41lfkswXuKtYrhgoTpLnyIcHm24Uhqx+5Tqm2InSwLhE6Q==",
-            "license": "MIT",
-            "engines": {
-                "node": ">=8"
-            }
-        },
         "node_modules/path-scurry": {
-            "version": "3.0.3",
-            "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-3.0.3.tgz",
-            "integrity": "sha512-Ie3c3F+7WJOUCr0r8V8uEunY5Sj4PGFDoBZvFw7JmHJs/+H5GZK+GsIM8tHMcZy7c27Zj+U1NOcVzqlC7tBJpg==",
+            "version": "4.1.8",
+            "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-4.1.8.tgz",
+            "integrity": "sha512-Mv6fY5Eyc8PaF4BzBYbAWaTzpcF8nEzFF9O6hRVuiPI7TdJg5HYVtqgkilP8HbGAHpfHzI5jtlaB8GDKFMAr3Q==",
             "license": "BlueOak-1.0.0",
-            "dependencies": {
-                "lru-cache": "^11.0.0",
-                "minipass": "^7.1.2"
-            },
             "engines": {
-                "node": "18 || 20 || >=22"
+                "node": "20 || >=22"
             },
             "funding": {
                 "url": "https://github.com/sponsors/isaacs"
@@ -1511,37 +1155,17 @@
                 "node": ">=8"
             }
         },
-        "node_modules/promise-batcher/node_modules/p-defer": {
-            "version": "3.0.0",
-            "resolved": "https://registry.npmjs.org/p-defer/-/p-defer-3.0.0.tgz",
-            "integrity": "sha512-ugZxsxmtTln604yeYd29EGrNhazN2lywetzpKhfmQjW/VJmhpDmWbiX+h0zL8V91R0UXkhb3KtPmyq9PZw3aYw==",
-            "license": "MIT",
-            "engines": {
-                "node": ">=8"
-            }
-        },
         "node_modules/promise-pool-executor": {
-            "version": "1.1.1",
-            "resolved": "https://registry.npmjs.org/promise-pool-executor/-/promise-pool-executor-1.1.1.tgz",
-            "integrity": "sha512-WZTGr7E8tiW93QoSRe0+arBIrJ13m7yKov/vyWqP8nkME/OjfzZgmSJjLtcDHd6VVz2LdSoAHZLmDfis8hJd1w==",
+            "version": "2.0.0",
+            "resolved": "https://registry.npmjs.org/promise-pool-executor/-/promise-pool-executor-2.0.0.tgz",
+            "integrity": "sha512-oFPHBbonNrx2TZ4q2BoPA5R1gemhGcj4ZZ43nJPRmdGygUUCYwX3Vmb72jxRcV/3XP6nNMimQY+sgF7MRSU9WQ==",
             "license": "MIT",
             "dependencies": {
-                "debug": "^3.1.0",
-                "next-tick": "^1.0.0",
-                "p-defer": "^1.0.0",
-                "promise-batcher": "^1.0.1"
+                "p-defer": "^3.0.0",
+                "promise-batcher": "^1.1.1"
             },
             "engines": {
-                "node": ">=5.0.0"
-            }
-        },
-        "node_modules/promise-pool-executor/node_modules/debug": {
-            "version": "3.2.7",
-            "resolved": "https://registry.npmjs.org/debug/-/debug-3.2.7.tgz",
-            "integrity": "sha512-CFjzYYAi4ThfiQvizrFQevTTXHtnCqWfe7x1AhgEscTz6ZbLbfoLRLPugTQyBth6f8ZERVUSyWHFD/7Wu4t1XQ==",
-            "license": "MIT",
-            "dependencies": {
-                "ms": "^2.1.1"
+                "node": ">=18"
             }
         },
         "node_modules/proto-list": {
@@ -1562,7 +1186,7 @@
                 "node": ">=22"
             }
         },
-        "node_modules/protobufjs": {
+        "node_modules/proto3-json-serializer/node_modules/protobufjs": {
             "version": "7.6.6",
             "resolved": "https://registry.npmjs.org/protobufjs/-/protobufjs-7.6.6.tgz",
             "integrity": "sha512-dYDWdjSl5RNb7SgPxGQcRU+GtvP7s2fpkrY0r432PcOIaZ0/rBcxEZnQN67iJhFuQiVw754JDoPruPCNdGsbjg==",
@@ -1585,11 +1209,17 @@
                 "node": ">=12.0.0"
             }
         },
-        "node_modules/protobufjs/node_modules/long": {
-            "version": "5.3.2",
-            "resolved": "https://registry.npmjs.org/long/-/long-5.3.2.tgz",
-            "integrity": "sha512-mNAgZ1GmyNhD7AuqnTG3/VQ26o760+ZYBPKjPvugO8+nLbYfX6TVpJPseBvopbdY+qpZ/lKUnmEc1LeZYS3QAA==",
-            "license": "Apache-2.0"
+        "node_modules/protobufjs": {
+            "version": "8.8.1",
+            "resolved": "https://registry.npmjs.org/protobufjs/-/protobufjs-8.8.1.tgz",
+            "integrity": "sha512-d9e9179bjXSJdpJ3+R9fP8hzXsnKLyxTjHLG1dUzje8a27pPyXCe6PrcRtgx2rjoM3IZzHd2vAs+6J/BsO1k7Q==",
+            "license": "BSD-3-Clause",
+            "dependencies": {
+                "long": "^5.3.2"
+            },
+            "engines": {
+                "node": ">=12.0.0"
+            }
         },
         "node_modules/readable-stream": {
             "version": "3.6.2",
@@ -1606,12 +1236,12 @@
             }
         },
         "node_modules/readdirp": {
-            "version": "4.1.2",
-            "resolved": "https://registry.npmjs.org/readdirp/-/readdirp-4.1.2.tgz",
-            "integrity": "sha512-GDhwkLfywWL2s6vEjyhri+eXmfH6j1L7JE27WhqLeYzoh/A3DBaYGEj2H/HFZCn/kMfim73FXxEJTw06WtxQwg==",
+            "version": "5.1.1",
+            "resolved": "https://registry.npmjs.org/readdirp/-/readdirp-5.1.1.tgz",
+            "integrity": "sha512-Kko+Y5XQ6fM+Ce3dq3m9YGxnacYZYl9cA1wZjaF3Vbry2L3i1qVg8+CAgNPsXRArPMUMCaOR7oa9Nqntc43JKA==",
             "license": "MIT",
             "engines": {
-                "node": ">= 14.18.0"
+                "node": ">= 20.19.0"
             },
             "funding": {
                 "type": "individual",
@@ -1680,39 +1310,6 @@
                 "node": ">=10"
             }
         },
-        "node_modules/shebang-command": {
-            "version": "2.0.0",
-            "resolved": "https://registry.npmjs.org/shebang-command/-/shebang-command-2.0.0.tgz",
-            "integrity": "sha512-kHxr2zZpYtdmrN1qDjrrX/Z1rR1kG8Dx+gkpK1G4eXmvXswmcE1hTWBWYUzlraYw1/yZp6YuDY77YtvbN0dmDA==",
-            "license": "MIT",
-            "dependencies": {
-                "shebang-regex": "^3.0.0"
-            },
-            "engines": {
-                "node": ">=8"
-            }
-        },
-        "node_modules/shebang-regex": {
-            "version": "3.0.0",
-            "resolved": "https://registry.npmjs.org/shebang-regex/-/shebang-regex-3.0.0.tgz",
-            "integrity": "sha512-7++dFhtcx3353uBaq8DDR4NuxBetBzC7ZQOhmTQInHEd6bSrXdiEyzCvG07Z44UYdLShWUyXt5M/yhz8ekcb1A==",
-            "license": "MIT",
-            "engines": {
-                "node": ">=8"
-            }
-        },
-        "node_modules/signal-exit": {
-            "version": "4.1.0",
-            "resolved": "https://registry.npmjs.org/signal-exit/-/signal-exit-4.1.0.tgz",
-            "integrity": "sha512-bzyZ1e88w9O1iNJbKnOlvYTrWPDl46O1bG0D3XInv+9tkPrxrN8jUUTiFlDkkmKWgn1M6CfIA13SuGqOa9Korw==",
-            "license": "ISC",
-            "engines": {
-                "node": ">=14"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            }
-        },
         "node_modules/stream-events": {
             "version": "1.0.5",
             "resolved": "https://registry.npmjs.org/stream-events/-/stream-events-1.0.5.tgz",
@@ -1751,21 +1348,6 @@
                 "node": ">=8"
             }
         },
-        "node_modules/string-width-cjs": {
-            "name": "string-width",
-            "version": "4.2.3",
-            "resolved": "https://registry.npmjs.org/string-width/-/string-width-4.2.3.tgz",
-            "integrity": "sha512-wKyQRQpjJ0sIp62ErSZdGsjMJWsap5oRNihHhu6G7JVO/9jIB6UyevL+tXuOqrng8j/cxKTWyWUwvSTriiZz/g==",
-            "license": "MIT",
-            "dependencies": {
-                "emoji-regex": "^8.0.0",
-                "is-fullwidth-code-point": "^3.0.0",
-                "strip-ansi": "^6.0.1"
-            },
-            "engines": {
-                "node": ">=8"
-            }
-        },
         "node_modules/strip-ansi": {
             "version": "6.0.1",
             "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-6.0.1.tgz",
@@ -1778,19 +1360,6 @@
                 "node": ">=8"
             }
         },
-        "node_modules/strip-ansi-cjs": {
-            "name": "strip-ansi",
-            "version": "6.0.1",
-            "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-6.0.1.tgz",
-            "integrity": "sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==",
-            "license": "MIT",
-            "dependencies": {
-                "ansi-regex": "^5.0.1"
-            },
-            "engines": {
-                "node": ">=8"
-            }
-        },
         "node_modules/stubs": {
             "version": "3.0.0",
             "resolved": "https://registry.npmjs.org/stubs/-/stubs-3.0.0.tgz",
@@ -1827,15 +1396,6 @@
             "integrity": "sha512-a4Ux9VKuIMHsOS7ENbEq6hK2ZGYIT27Rtl0E4eD9KqwxhKiQeMZE/9xb3IdYwWaSOyIBQLExhQgXDTYoiCxnWA==",
             "license": "0BSD"
         },
-        "node_modules/typeid-js": {
-            "version": "0.7.0",
-            "resolved": "https://registry.npmjs.org/typeid-js/-/typeid-js-0.7.0.tgz",
-            "integrity": "sha512-eNkOAh7Z7SIGwgdg2BM5n79QhJqHMNMm6kWYJAsIf3OqBLDEO5UeNLknBXh9+U6zel1zC5z2l0cwCswIy+GWyw==",
-            "license": "Apache-2.0",
-            "dependencies": {
-                "uuidv7": "^0.6.2"
-            }
-        },
         "node_modules/undici-types": {
             "version": "7.24.6",
             "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.24.6.tgz",
@@ -1852,12 +1412,15 @@
             }
         },
         "node_modules/untildify": {
-            "version": "4.0.0",
-            "resolved": "https://registry.npmjs.org/untildify/-/untildify-4.0.0.tgz",
-            "integrity": "sha512-KK8xQ1mkzZeg9inewmFVDNkg3l5LUhoq9kN6iWYB/CC9YMG8HA+c1Q8HwDe6dEX7kErrEVNVBO3fWsVq5iDgtw==",
+            "version": "6.0.0",
+            "resolved": "https://registry.npmjs.org/untildify/-/untildify-6.0.0.tgz",
+            "integrity": "sha512-sA2YTBvW2F463GvSbiZtso+dpuQV+B7xX9saX30SGrR5Fyx4AUcvA/zN+ShAkABKUKVyDaHECsJrHv5ToTuHsQ==",
             "license": "MIT",
             "engines": {
-                "node": ">=8"
+                "node": ">=20"
+            },
+            "funding": {
+                "url": "https://github.com/sponsors/sindresorhus"
             }
         },
         "node_modules/util-deprecate": {
@@ -1866,13 +1429,16 @@
             "integrity": "sha512-EPD5q1uXyFxJpCrLnCc1nHnq3gOa6DZBocAIiI2TaSCA7VCJ1UJDMagCzIkXNsUYfD1daK//LTEQ8xiIbrHtcw==",
             "license": "MIT"
         },
-        "node_modules/uuidv7": {
-            "version": "0.6.3",
-            "resolved": "https://registry.npmjs.org/uuidv7/-/uuidv7-0.6.3.tgz",
-            "integrity": "sha512-zV3eW2NlXTsun/aJ7AixxZjH/byQcH/r3J99MI0dDEkU2cJIBJxhEWUHDTpOaLPRNhebPZoeHuykYREkI9HafA==",
-            "license": "Apache-2.0",
-            "bin": {
-                "uuidv7": "cli.js"
+        "node_modules/verkit": {
+            "version": "0.5.0",
+            "resolved": "https://registry.npmjs.org/verkit/-/verkit-0.5.0.tgz",
+            "integrity": "sha512-u4J1hr6Y+C/hit34GwL3eIcUf3wngT8TlYUjK7tk0jxydKLAq3sYvifjdTDA6U3KCKRcQCQDGf/srjxfZF3l7g==",
+            "license": "MIT",
+            "engines": {
+                "node": ">=18.12.0"
+            },
+            "funding": {
+                "url": "https://github.com/sponsors/sxzz"
             }
         },
         "node_modules/web-streams-polyfill": {
@@ -1884,21 +1450,6 @@
                 "node": ">= 8"
             }
         },
-        "node_modules/which": {
-            "version": "2.0.2",
-            "resolved": "https://registry.npmjs.org/which/-/which-2.0.2.tgz",
-            "integrity": "sha512-BLI3Tl1TW3Pvl70l3yq3Y64i+awpwXqsGBYWkkqMtnbXgrMD+yj7rhW0kuEDxzJaYXGjEW5ogapKNMEKNMjibA==",
-            "license": "ISC",
-            "dependencies": {
-                "isexe": "^2.0.0"
-            },
-            "bin": {
-                "node-which": "bin/node-which"
-            },
-            "engines": {
-                "node": ">= 8"
-            }
-        },
         "node_modules/wrap-ansi": {
             "version": "7.0.0",
             "resolved": "https://registry.npmjs.org/wrap-ansi/-/wrap-ansi-7.0.0.tgz",
@@ -1916,24 +1467,6 @@
                 "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
             }
         },
-        "node_modules/wrap-ansi-cjs": {
-            "name": "wrap-ansi",
-            "version": "7.0.0",
-            "resolved": "https://registry.npmjs.org/wrap-ansi/-/wrap-ansi-7.0.0.tgz",
-            "integrity": "sha512-YVGIj2kamLSTxw6NsZjoBxfSwsn0ycdesmc4p+Q21c5zPuZ1pl+NfxVdxPtdHvmNVOQ6XSYG4AUtyt/Fi7D16Q==",
-            "license": "MIT",
-            "dependencies": {
-                "ansi-styles": "^4.0.0",
-                "string-width": "^4.1.0",
-                "strip-ansi": "^6.0.0"
-            },
-            "engines": {
-                "node": ">=10"
-            },
-            "funding": {
-                "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
-            }
-        },
         "node_modules/wrappy": {
             "version": "1.0.2",
             "resolved": "https://registry.npmjs.org/wrappy/-/wrappy-1.0.2.tgz",
@@ -1950,30 +1483,30 @@
             }
         },
         "node_modules/yargs": {
-            "version": "16.2.2",
-            "resolved": "https://registry.npmjs.org/yargs/-/yargs-16.2.2.tgz",
-            "integrity": "sha512-Nt9ZJjXTv5R8MHbqby/wXQ6Gi0Bb3TcYZkR1bzuL4yB2OxWPkXknz513gEF0GoA6tn00UpbPvERW8rzCuWCA6w==",
+            "version": "17.7.3",
+            "resolved": "https://registry.npmjs.org/yargs/-/yargs-17.7.3.tgz",
+            "integrity": "sha512-GZtjxm/J/4TSxuL3FNYjCmLktBTnIw/rVmKSIyKeYAZpmJB2ig9VauCC5xsa82GNKVKDAqpOn3KVzNt0zmrU0g==",
             "license": "MIT",
             "dependencies": {
-                "cliui": "^7.0.2",
+                "cliui": "^8.0.1",
                 "escalade": "^3.1.1",
                 "get-caller-file": "^2.0.5",
                 "require-directory": "^2.1.1",
-                "string-width": "^4.2.0",
+                "string-width": "^4.2.3",
                 "y18n": "^5.0.5",
-                "yargs-parser": "^20.2.2"
+                "yargs-parser": "^21.1.1"
             },
             "engines": {
-                "node": ">=10"
+                "node": ">=12"
             }
         },
         "node_modules/yargs-parser": {
-            "version": "20.2.9",
-            "resolved": "https://registry.npmjs.org/yargs-parser/-/yargs-parser-20.2.9.tgz",
-            "integrity": "sha512-y11nGElTIV+CT3Zv9t7VKl+Q3hTQoT9a1Qzezhhl6Rp21gJ/IVTW7Z3y9EWXhuUBC2Shnf+DX0antecpAwSP8w==",
+            "version": "21.1.1",
+            "resolved": "https://registry.npmjs.org/yargs-parser/-/yargs-parser-21.1.1.tgz",
+            "integrity": "sha512-tVpsJW7DdjecAiFpbIB1e3qxIQsE6NoPc5/eTdrbbIC4h0LVsWhnoa3g+m2HclBIujHzsxZ4VJVA+GUuc2/LBw==",
             "license": "ISC",
             "engines": {
-                "node": ">=10"
+                "node": ">=12"
             }
         }
     }
diff --git a/pkgs/by-name/da/dataform/package.nix b/pkgs/by-name/da/dataform/package.nix
index 5cb0fb85171e..a7a839749458 100644
--- a/pkgs/by-name/da/dataform/package.nix
+++ b/pkgs/by-name/da/dataform/package.nix
@@ -13,7 +13,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "dataform";
-  version = "3.2.1";
+  version = "3.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@dataform/cli/-/cli-${finalAttrs.version}.tgz";
-    hash = "sha256-loVeETw4U6WkDWgf/w8pPTdnrxI9YNpz/l8uHi8JsY0=";
+    hash = "sha256-ul6T6TRwJIbpDAoLOxCmGqNM/S/b6FfUD6JgwgS5qJ8=";
   };
 
   # Inject the locally committed lockfile into the extracted source
@@ -30,7 +30,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-hasxbdJ01Uoz+sTE5b/lY9I3OhZqDPBbBjgWlyRCfew=";
+  npmDepsHash = "sha256-/P0udKN5nFnDEE/UyepfvX9fSP+OaZc8nz2u8Ecf5BY=";
 
   dontNpmBuild = true;
 
