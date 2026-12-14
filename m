From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paratest: 7.30.0 -> 7.31.0
Date: Mon, 14 Dec 2026 13:55:27 +0000
Message-ID: <602332.patch.e8a3c520aef9@nixpkgs.nixlore.dev>
In-Reply-To: <602332@nixpkgs.nixlore.dev>
References: <602332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602332/commits/e8a3c520aef95fe57abe62b07fe689c61076f965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e4ff802dbdce1288bfd9812b4a6f602bf661674)
---
 pkgs/by-name/pa/paratest/composer.lock | 340 +++++++++++++++----------
 pkgs/by-name/pa/paratest/package.nix   |   6 +-
 2 files changed, 210 insertions(+), 136 deletions(-)

diff --git a/pkgs/by-name/pa/paratest/composer.lock b/pkgs/by-name/pa/paratest/composer.lock
index 4e1cb129bb5f..ada9148c5a00 100644
--- a/pkgs/by-name/pa/paratest/composer.lock
+++ b/pkgs/by-name/pa/paratest/composer.lock
@@ -4,20 +4,20 @@
         "Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies",
         "This file is @generated automatically"
     ],
-    "content-hash": "15f7860c856b6ace32b51c91049cdc5f",
+    "content-hash": "51169bcbf428c22df9fde2b2365823ae",
     "packages": [
         {
             "name": "fidry/cpu-core-counter",
-            "version": "1.4.1",
+            "version": "1.5.0",
             "source": {
                 "type": "git",
                 "url": "https://github.com/theofidry/cpu-core-counter.git",
-                "reference": "d384a7d0d6e67aa497327260ca95023e92dc2032"
+                "reference": "89ae8704b52a5a762789503878ed632fc172b3cc"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/theofidry/cpu-core-counter/zipball/d384a7d0d6e67aa497327260ca95023e92dc2032",
-                "reference": "d384a7d0d6e67aa497327260ca95023e92dc2032",
+                "url": "https://api.github.com/repos/theofidry/cpu-core-counter/zipball/89ae8704b52a5a762789503878ed632fc172b3cc",
+                "reference": "89ae8704b52a5a762789503878ed632fc172b3cc",
                 "shasum": ""
             },
             "require": {
@@ -58,7 +58,7 @@
             ],
             "support": {
                 "issues": "https://github.com/theofidry/cpu-core-counter/issues",
-                "source": "https://github.com/theofidry/cpu-core-counter/tree/1.4.1"
+                "source": "https://github.com/theofidry/cpu-core-counter/tree/1.5.0"
             },
             "funding": [
                 {
@@ -66,8 +66,8 @@
                     "type": "github"
                 }
             ],
-            "time": "2026-09-29T22:11:39+00:00",
-            "published-time": "2026-09-29T22:12:43+00:00"
+            "time": "2026-12-02T09:50:32+00:00",
+            "published-time": "2026-12-02T09:53:45+00:00"
         },
         {
             "name": "jean85/pretty-package-versions",
@@ -193,16 +193,16 @@
         },
         {
             "name": "nikic/php-parser",
-            "version": "v5.9.0",
+            "version": "v5.10.0",
             "source": {
                 "type": "git",
                 "url": "https://github.com/nikic/PHP-Parser.git",
-                "reference": "9e33da9553fe7786f0962b35f4e4ecf01be89def"
+                "reference": "95d3450d7b8421795182fb4e310aa3c949423fa7"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/nikic/PHP-Parser/zipball/9e33da9553fe7786f0962b35f4e4ecf01be89def",
-                "reference": "9e33da9553fe7786f0962b35f4e4ecf01be89def",
+                "url": "https://api.github.com/repos/nikic/PHP-Parser/zipball/95d3450d7b8421795182fb4e310aa3c949423fa7",
+                "reference": "95d3450d7b8421795182fb4e310aa3c949423fa7",
                 "shasum": ""
             },
             "require": {
@@ -244,10 +244,10 @@
             ],
             "support": {
                 "issues": "https://github.com/nikic/PHP-Parser/issues",
-                "source": "https://github.com/nikic/PHP-Parser/tree/v5.9.0"
+                "source": "https://github.com/nikic/PHP-Parser/tree/v5.10.0"
             },
-            "time": "2026-09-13T18:51:52+00:00",
-            "published-time": "2026-09-13T18:53:16+00:00"
+            "time": "2026-11-28T17:47:43+00:00",
+            "published-time": "2026-11-28T17:48:41+00:00"
         },
         {
             "name": "phar-io/manifest",
@@ -371,16 +371,16 @@
         },
         {
             "name": "phpunit/php-code-coverage",
-            "version": "14.5.2",
+            "version": "14.6.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/sebastianbergmann/php-code-coverage.git",
-                "reference": "2f122b9b48af71ad9b4448368febc26af86534c9"
+                "reference": "7fe35bb8f2c9ed84bd16f19860116f3be99d2054"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/sebastianbergmann/php-code-coverage/zipball/2f122b9b48af71ad9b4448368febc26af86534c9",
-                "reference": "2f122b9b48af71ad9b4448368febc26af86534c9",
+                "url": "https://api.github.com/repos/sebastianbergmann/php-code-coverage/zipball/7fe35bb8f2c9ed84bd16f19860116f3be99d2054",
+                "reference": "7fe35bb8f2c9ed84bd16f19860116f3be99d2054",
                 "shasum": ""
             },
             "require": {
@@ -388,17 +388,17 @@
                 "ext-libxml": "*",
                 "ext-mbstring": "*",
                 "ext-xmlwriter": "*",
-                "nikic/php-parser": "^5.9.0",
+                "nikic/php-parser": "^5.10.0",
                 "php": ">=8.4",
                 "phpunit/php-text-template": "^6.0.1",
                 "sebastian/complexity": "^6.0",
                 "sebastian/environment": "^9.3.3",
                 "sebastian/git-state": "^1.1.0",
                 "sebastian/lines-of-code": "^5.0.2",
-                "sebastian/version": "^7.0.1"
+                "sebastian/version": "^7.1.0"
             },
             "require-dev": {
-                "phpunit/phpunit": "^13.4.6"
+                "phpunit/phpunit": "^13.5.1"
             },
             "suggest": {
                 "ext-pcov": "PHP extension that provides line coverage",
@@ -407,7 +407,7 @@
             "type": "library",
             "extra": {
                 "branch-alias": {
-                    "dev-main": "14.5.x-dev"
+                    "dev-main": "14.6.x-dev"
                 }
             },
             "autoload": {
@@ -436,7 +436,7 @@
             "support": {
                 "issues": "https://github.com/sebastianbergmann/php-code-coverage/issues",
                 "security": "https://github.com/sebastianbergmann/php-code-coverage/security/policy",
-                "source": "https://github.com/sebastianbergmann/php-code-coverage/tree/14.5.2"
+                "source": "https://github.com/sebastianbergmann/php-code-coverage/tree/14.6.1"
             },
             "funding": [
                 {
@@ -450,14 +450,10 @@
                 {
                     "url": "https://thanks.dev/u/gh/sebastianbergmann",
                     "type": "thanks_dev"
-                },
-                {
-                    "url": "https://tidelift.com/funding/github/packagist/phpunit/php-code-coverage",
-                    "type": "tidelift"
                 }
             ],
-            "time": "2026-11-09T05:24:08+00:00",
-            "published-time": "2026-11-09T05:25:09+00:00"
+            "time": "2026-12-08T13:03:24+00:00",
+            "published-time": "2026-12-08T13:04:37+00:00"
         },
         {
             "name": "phpunit/php-file-iterator",
@@ -758,16 +754,16 @@
         },
         {
             "name": "phpunit/phpunit",
-            "version": "13.4.8",
+            "version": "13.5.2",
             "source": {
                 "type": "git",
                 "url": "https://github.com/sebastianbergmann/phpunit.git",
-                "reference": "291e66a76eb39f2fb8f880d38edc30dbd7acd9a2"
+                "reference": "5fc75256d15540c8f5d5400e0959ddda7054c582"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/sebastianbergmann/phpunit/zipball/291e66a76eb39f2fb8f880d38edc30dbd7acd9a2",
-                "reference": "291e66a76eb39f2fb8f880d38edc30dbd7acd9a2",
+                "url": "https://api.github.com/repos/sebastianbergmann/phpunit/zipball/5fc75256d15540c8f5d5400e0959ddda7054c582",
+                "reference": "5fc75256d15540c8f5d5400e0959ddda7054c582",
                 "shasum": ""
             },
             "require": {
@@ -781,7 +777,7 @@
                 "phar-io/manifest": "^2.0.4",
                 "phar-io/version": "^3.2.1",
                 "php": ">=8.4.1",
-                "phpunit/php-code-coverage": "^14.5.2",
+                "phpunit/php-code-coverage": "^14.6.1",
                 "phpunit/php-file-iterator": "^7.0.2",
                 "phpunit/php-invoker": "^7.0.0",
                 "phpunit/php-text-template": "^6.0.1",
@@ -798,6 +794,7 @@
                 "sebastian/recursion-context": "^8.0.1",
                 "sebastian/type": "^7.0.2",
                 "sebastian/version": "^7.1.0",
+                "sebastian/version-requirement": "^1.0.0",
                 "staabm/side-effects-detector": "^1.0.5"
             },
             "bin": [
@@ -806,7 +803,7 @@
             "type": "library",
             "extra": {
                 "branch-alias": {
-                    "dev-main": "13.4-dev"
+                    "dev-main": "13.5-dev"
                 }
             },
             "autoload": {
@@ -838,7 +835,7 @@
             "support": {
                 "issues": "https://github.com/sebastianbergmann/phpunit/issues",
                 "security": "https://github.com/sebastianbergmann/phpunit/security/policy",
-                "source": "https://github.com/sebastianbergmann/phpunit/tree/13.4.8"
+                "source": "https://github.com/sebastianbergmann/phpunit/tree/13.5.2"
             },
             "funding": [
                 {
@@ -846,8 +843,8 @@
                     "type": "other"
                 }
             ],
-            "time": "2026-11-19T12:17:15+00:00",
-            "published-time": "2026-11-19T12:18:28+00:00"
+            "time": "2026-12-08T13:06:29+00:00",
+            "published-time": "2026-12-08T13:08:53+00:00"
         },
         {
             "name": "psr/container",
@@ -2024,6 +2021,76 @@
             "time": "2026-11-09T06:31:27+00:00",
             "published-time": "2026-11-09T06:31:50+00:00"
         },
+        {
+            "name": "sebastian/version-requirement",
+            "version": "1.0.0",
+            "source": {
+                "type": "git",
+                "url": "https://github.com/sebastianbergmann/version-requirement.git",
+                "reference": "890c5d66baec71e3b3c0b9f7fdd162122b9216aa"
+            },
+            "dist": {
+                "type": "zip",
+                "url": "https://api.github.com/repos/sebastianbergmann/version-requirement/zipball/890c5d66baec71e3b3c0b9f7fdd162122b9216aa",
+                "reference": "890c5d66baec71e3b3c0b9f7fdd162122b9216aa",
+                "shasum": ""
+            },
+            "require": {
+                "php": ">=8.4"
+            },
+            "require-dev": {
+                "phpunit/phpunit": "^13.4.5"
+            },
+            "type": "library",
+            "extra": {
+                "branch-alias": {
+                    "dev-main": "1.0-dev"
+                }
+            },
+            "autoload": {
+                "classmap": [
+                    "src/"
+                ]
+            },
+            "notification-url": "https://packagist.org/downloads/",
+            "license": [
+                "BSD-3-Clause"
+            ],
+            "authors": [
+                {
+                    "name": "Sebastian Bergmann",
+                    "email": "sebastian@phpunit.de",
+                    "role": "lead"
+                }
+            ],
+            "description": "Library for working with version requirements",
+            "homepage": "https://github.com/sebastianbergmann/version-requirement",
+            "support": {
+                "issues": "https://github.com/sebastianbergmann/version-requirement/issues",
+                "security": "https://github.com/sebastianbergmann/version-requirement/security/policy",
+                "source": "https://github.com/sebastianbergmann/version-requirement/tree/1.0.0"
+            },
+            "funding": [
+                {
+                    "url": "https://github.com/sebastianbergmann",
+                    "type": "github"
+                },
+                {
+                    "url": "https://liberapay.com/sebastianbergmann",
+                    "type": "liberapay"
+                },
+                {
+                    "url": "https://thanks.dev/u/gh/sebastianbergmann",
+                    "type": "thanks_dev"
+                },
+                {
+                    "url": "https://tidelift.com/funding/github/packagist/sebastian/version-requirement",
+                    "type": "tidelift"
+                }
+            ],
+            "time": "2026-10-30T08:44:29+00:00",
+            "published-time": "2026-10-30T08:45:17+00:00"
+        },
         {
             "name": "staabm/side-effects-detector",
             "version": "1.0.5",
@@ -2079,28 +2146,28 @@
         },
         {
             "name": "symfony/console",
-            "version": "v8.1.11",
+            "version": "v8.2.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/symfony/console.git",
-                "reference": "5a315b092b81f3e920e9daea1a2ae4c66ed298b9"
+                "reference": "5388b16641eb82281608d24f1f00f91db9522f89"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/symfony/console/zipball/5a315b092b81f3e920e9daea1a2ae4c66ed298b9",
-                "reference": "5a315b092b81f3e920e9daea1a2ae4c66ed298b9",
+                "url": "https://api.github.com/repos/symfony/console/zipball/5388b16641eb82281608d24f1f00f91db9522f89",
+                "reference": "5388b16641eb82281608d24f1f00f91db9522f89",
                 "shasum": ""
             },
             "require": {
                 "php": ">=8.4.1",
                 "symfony/deprecation-contracts": "^2.5|^3",
                 "symfony/polyfill-mbstring": "^1.0",
-                "symfony/polyfill-php85": "^1.32",
+                "symfony/polyfill-php85": "^1.33",
                 "symfony/service-contracts": "^2.5|^3",
                 "symfony/string": "^7.4.6|^8.0.6"
             },
             "conflict": {
-                "symfony/dependency-injection": "<8.1",
+                "symfony/dependency-injection": "<8.2",
                 "symfony/event-dispatcher": "<8.1"
             },
             "provide": {
@@ -2109,7 +2176,7 @@
             "require-dev": {
                 "psr/log": "^1|^2|^3",
                 "symfony/config": "^7.4|^8.0",
-                "symfony/dependency-injection": "^8.1",
+                "symfony/dependency-injection": "^8.2",
                 "symfony/event-dispatcher": "^8.1",
                 "symfony/filesystem": "^7.4|^8.0",
                 "symfony/http-foundation": "^7.4|^8.0",
@@ -2155,7 +2222,7 @@
                 "terminal"
             ],
             "support": {
-                "source": "https://github.com/symfony/console/tree/v8.1.11"
+                "source": "https://github.com/symfony/console/tree/v8.2.1"
             },
             "funding": [
                 {
@@ -2175,8 +2242,8 @@
                     "type": "tidelift"
                 }
             ],
-            "time": "2026-11-04T07:07:11+00:00",
-            "published-time": "2026-11-04T11:31:39+00:00"
+            "time": "2026-12-10T11:05:09+00:00",
+            "published-time": "2026-12-10T12:18:16+00:00"
         },
         {
             "name": "symfony/deprecation-contracts",
@@ -2336,16 +2403,16 @@
         },
         {
             "name": "symfony/polyfill-intl-grapheme",
-            "version": "v1.43.3",
+            "version": "v1.44.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/symfony/polyfill-intl-grapheme.git",
-                "reference": "5a8f33c87aeecffce24e721b5064fab05f4becf8"
+                "reference": "68f4e4ee12c3f5195dc32ba01e9a2fb56c998ea9"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/symfony/polyfill-intl-grapheme/zipball/5a8f33c87aeecffce24e721b5064fab05f4becf8",
-                "reference": "5a8f33c87aeecffce24e721b5064fab05f4becf8",
+                "url": "https://api.github.com/repos/symfony/polyfill-intl-grapheme/zipball/68f4e4ee12c3f5195dc32ba01e9a2fb56c998ea9",
+                "reference": "68f4e4ee12c3f5195dc32ba01e9a2fb56c998ea9",
                 "shasum": ""
             },
             "require": {
@@ -2394,7 +2461,7 @@
                 "shim"
             ],
             "support": {
-                "source": "https://github.com/symfony/polyfill-intl-grapheme/tree/v1.43.3"
+                "source": "https://github.com/symfony/polyfill-intl-grapheme/tree/v1.44.1"
             },
             "funding": [
                 {
@@ -2414,8 +2481,8 @@
                     "type": "tidelift"
                 }
             ],
-            "time": "2026-10-15T09:18:53+00:00",
-            "published-time": "2026-10-28T10:07:44+00:00"
+            "time": "2026-12-05T12:29:26+00:00",
+            "published-time": "2026-12-05T15:40:28+00:00"
         },
         {
             "name": "symfony/polyfill-intl-normalizer",
@@ -2505,16 +2572,16 @@
         },
         {
             "name": "symfony/polyfill-mbstring",
-            "version": "v1.43.3",
+            "version": "v1.44.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/symfony/polyfill-mbstring.git",
-                "reference": "122889ed24dc000165bcbfd77ec412f15cbdfc6a"
+                "reference": "405fab322b57b5de45db8af1b1ef00d2190c8637"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/symfony/polyfill-mbstring/zipball/122889ed24dc000165bcbfd77ec412f15cbdfc6a",
-                "reference": "122889ed24dc000165bcbfd77ec412f15cbdfc6a",
+                "url": "https://api.github.com/repos/symfony/polyfill-mbstring/zipball/405fab322b57b5de45db8af1b1ef00d2190c8637",
+                "reference": "405fab322b57b5de45db8af1b1ef00d2190c8637",
                 "shasum": ""
             },
             "require": {
@@ -2566,7 +2633,7 @@
                 "shim"
             ],
             "support": {
-                "source": "https://github.com/symfony/polyfill-mbstring/tree/v1.43.3"
+                "source": "https://github.com/symfony/polyfill-mbstring/tree/v1.44.1"
             },
             "funding": [
                 {
@@ -2586,8 +2653,8 @@
                     "type": "tidelift"
                 }
             ],
-            "time": "2026-10-28T09:35:49+00:00",
-            "published-time": "2026-10-28T10:07:45+00:00"
+            "time": "2026-12-05T12:29:41+00:00",
+            "published-time": "2026-12-05T15:40:28+00:00"
         },
         {
             "name": "symfony/polyfill-php85",
@@ -2672,21 +2739,28 @@
         },
         {
             "name": "symfony/process",
-            "version": "v8.1.10",
+            "version": "v8.2.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/symfony/process.git",
-                "reference": "08aa69fa0998bb65a089f9e148a2c0f8b391398e"
+                "reference": "34dfb1675eb910775c77fed852e9d7195e95ea50"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/symfony/process/zipball/08aa69fa0998bb65a089f9e148a2c0f8b391398e",
-                "reference": "08aa69fa0998bb65a089f9e148a2c0f8b391398e",
+                "url": "https://api.github.com/repos/symfony/process/zipball/34dfb1675eb910775c77fed852e9d7195e95ea50",
+                "reference": "34dfb1675eb910775c77fed852e9d7195e95ea50",
                 "shasum": ""
             },
             "require": {
                 "php": ">=8.4.1"
             },
+            "conflict": {
+                "symfony/dependency-injection": "<8.1"
+            },
+            "require-dev": {
+                "symfony/config": "^7.4|^8.0",
+                "symfony/dependency-injection": "^8.1"
+            },
             "type": "library",
             "autoload": {
                 "psr-4": {
@@ -2713,7 +2787,7 @@
             "description": "Executes commands in sub-processes",
             "homepage": "https://symfony.com",
             "support": {
-                "source": "https://github.com/symfony/process/tree/v8.1.10"
+                "source": "https://github.com/symfony/process/tree/v8.2.1"
             },
             "funding": [
                 {
@@ -2733,8 +2807,8 @@
                     "type": "tidelift"
                 }
             ],
-            "time": "2026-10-25T14:40:25+00:00",
-            "published-time": "2026-10-28T18:25:20+00:00"
+            "time": "2026-12-08T09:44:47+00:00",
+            "published-time": "2026-12-10T12:19:20+00:00"
         },
         {
             "name": "symfony/service-contracts",
@@ -2826,16 +2900,16 @@
         },
         {
             "name": "symfony/string",
-            "version": "v8.1.10",
+            "version": "v8.2.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/symfony/string.git",
-                "reference": "6c6110979c0150393bbb336170e286d51ab4d76c"
+                "reference": "ff35e30c29ec3bccb8acf58e8b31f196596f0475"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/symfony/string/zipball/6c6110979c0150393bbb336170e286d51ab4d76c",
-                "reference": "6c6110979c0150393bbb336170e286d51ab4d76c",
+                "url": "https://api.github.com/repos/symfony/string/zipball/ff35e30c29ec3bccb8acf58e8b31f196596f0475",
+                "reference": "ff35e30c29ec3bccb8acf58e8b31f196596f0475",
                 "shasum": ""
             },
             "require": {
@@ -2892,7 +2966,7 @@
                 "utf8"
             ],
             "support": {
-                "source": "https://github.com/symfony/string/tree/v8.1.10"
+                "source": "https://github.com/symfony/string/tree/v8.2.1"
             },
             "funding": [
                 {
@@ -2912,8 +2986,8 @@
                     "type": "tidelift"
                 }
             ],
-            "time": "2026-10-23T17:06:53+00:00",
-            "published-time": "2026-10-28T18:24:27+00:00"
+            "time": "2026-12-09T11:01:32+00:00",
+            "published-time": "2026-12-10T12:19:27+00:00"
         }
     ],
     "packages-dev": [
@@ -3073,16 +3147,16 @@
         },
         {
             "name": "phpstan/phpdoc-parser",
-            "version": "2.4.1",
+            "version": "2.6.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/phpstan/phpdoc-parser.git",
-                "reference": "af8e840551031d254cfdb3a18a62c3470a309c10"
+                "reference": "1bc0488cf416c438c4b2194bebf57840f16c1eb6"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/phpstan/phpdoc-parser/zipball/af8e840551031d254cfdb3a18a62c3470a309c10",
-                "reference": "af8e840551031d254cfdb3a18a62c3470a309c10",
+                "url": "https://api.github.com/repos/phpstan/phpdoc-parser/zipball/1bc0488cf416c438c4b2194bebf57840f16c1eb6",
+                "reference": "1bc0488cf416c438c4b2194bebf57840f16c1eb6",
                 "shasum": ""
             },
             "require": {
@@ -3114,18 +3188,18 @@
             "description": "PHPDoc parser with support for nullable, intersection and generic types",
             "support": {
                 "issues": "https://github.com/phpstan/phpdoc-parser/issues",
-                "source": "https://github.com/phpstan/phpdoc-parser/tree/2.4.1"
+                "source": "https://github.com/phpstan/phpdoc-parser/tree/2.6.1"
             },
-            "time": "2026-10-30T19:36:28+00:00",
-            "published-time": "2026-10-30T19:37:11+00:00"
+            "time": "2026-12-03T16:54:54+00:00",
+            "published-time": "2026-12-03T17:01:37+00:00"
         },
         {
             "name": "phpstan/phpstan",
-            "version": "2.3.7",
+            "version": "2.4.0",
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/phpstan/phpstan/zipball/90c91c2498849ab8cc4e873864bbf1cb2bf6ea12",
-                "reference": "90c91c2498849ab8cc4e873864bbf1cb2bf6ea12",
+                "url": "https://api.github.com/repos/phpstan/phpstan/zipball/ea68c21b4f16a6969196a8c663dcf58e7bae5504",
+                "reference": "ea68c21b4f16a6969196a8c663dcf58e7bae5504",
                 "shasum": ""
             },
             "require": {
@@ -3181,26 +3255,26 @@
                     "type": "github"
                 }
             ],
-            "time": "2026-11-19T10:31:11+00:00",
-            "published-time": "2026-11-19T10:31:27+00:00"
+            "time": "2026-12-04T09:27:29+00:00",
+            "published-time": "2026-12-04T09:28:08+00:00"
         },
         {
             "name": "phpstan/phpstan-deprecation-rules",
-            "version": "2.0.6",
+            "version": "2.0.7",
             "source": {
                 "type": "git",
                 "url": "https://github.com/phpstan/phpstan-deprecation-rules.git",
-                "reference": "bcb050f0a5c923798ff408926ec5f9b9b59faafc"
+                "reference": "b0e238c8d05d309ef15064d83ee10426a33857a4"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/phpstan/phpstan-deprecation-rules/zipball/bcb050f0a5c923798ff408926ec5f9b9b59faafc",
-                "reference": "bcb050f0a5c923798ff408926ec5f9b9b59faafc",
+                "url": "https://api.github.com/repos/phpstan/phpstan-deprecation-rules/zipball/b0e238c8d05d309ef15064d83ee10426a33857a4",
+                "reference": "b0e238c8d05d309ef15064d83ee10426a33857a4",
                 "shasum": ""
             },
             "require": {
                 "php": "^7.4 || ^8.0",
-                "phpstan/phpstan": "^2.3.6"
+                "phpstan/phpstan": "^2.3.8"
             },
             "require-dev": {
                 "php-parallel-lint/php-parallel-lint": "^1.2",
@@ -3231,35 +3305,35 @@
             ],
             "support": {
                 "issues": "https://github.com/phpstan/phpstan-deprecation-rules/issues",
-                "source": "https://github.com/phpstan/phpstan-deprecation-rules/tree/2.0.6"
+                "source": "https://github.com/phpstan/phpstan-deprecation-rules/tree/2.0.7"
             },
-            "time": "2026-11-23T08:55:59+00:00",
-            "published-time": "2026-11-23T08:56:36+00:00"
+            "time": "2026-12-03T16:53:51+00:00",
+            "published-time": "2026-12-03T16:59:31+00:00"
         },
         {
             "name": "phpstan/phpstan-phpunit",
-            "version": "2.1.2",
+            "version": "2.1.11",
             "source": {
                 "type": "git",
                 "url": "https://github.com/phpstan/phpstan-phpunit.git",
-                "reference": "ffff35d4f96c4642d7f41a3515d90afa0f58be62"
+                "reference": "86f22d8de00a3b8ce9e9b8a263679d454376fafc"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/phpstan/phpstan-phpunit/zipball/ffff35d4f96c4642d7f41a3515d90afa0f58be62",
-                "reference": "ffff35d4f96c4642d7f41a3515d90afa0f58be62",
+                "url": "https://api.github.com/repos/phpstan/phpstan-phpunit/zipball/86f22d8de00a3b8ce9e9b8a263679d454376fafc",
+                "reference": "86f22d8de00a3b8ce9e9b8a263679d454376fafc",
                 "shasum": ""
             },
             "require": {
                 "phar-io/version": "^3.2",
                 "php": "^7.4 || ^8.0",
-                "phpstan/phpstan": "^2.3.0"
+                "phpstan/phpstan": "^2.4.0"
             },
             "conflict": {
                 "phpunit/phpunit": "<7.0"
             },
             "require-dev": {
-                "nikic/php-parser": "^5",
+                "nikic/php-parser": "^5.9",
                 "php-parallel-lint/php-parallel-lint": "^1.2",
                 "phpstan/phpstan-deprecation-rules": "^2.0",
                 "phpstan/phpstan-strict-rules": "^2.0",
@@ -3290,23 +3364,23 @@
             ],
             "support": {
                 "issues": "https://github.com/phpstan/phpstan-phpunit/issues",
-                "source": "https://github.com/phpstan/phpstan-phpunit/tree/2.1.2"
+                "source": "https://github.com/phpstan/phpstan-phpunit/tree/2.1.11"
             },
-            "time": "2026-11-12T15:27:53+00:00",
-            "published-time": "2026-11-12T16:07:51+00:00"
+            "time": "2026-12-11T07:42:07+00:00",
+            "published-time": "2026-12-11T07:43:49+00:00"
         },
         {
             "name": "phpstan/phpstan-strict-rules",
-            "version": "2.1.2",
+            "version": "2.1.3",
             "source": {
                 "type": "git",
                 "url": "https://github.com/phpstan/phpstan-strict-rules.git",
-                "reference": "c250a77b36059007de360f28522f0e7b687b8572"
+                "reference": "73e235a605ced921f27beae011501efc4130f04f"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/phpstan/phpstan-strict-rules/zipball/c250a77b36059007de360f28522f0e7b687b8572",
-                "reference": "c250a77b36059007de360f28522f0e7b687b8572",
+                "url": "https://api.github.com/repos/phpstan/phpstan-strict-rules/zipball/73e235a605ced921f27beae011501efc4130f04f",
+                "reference": "73e235a605ced921f27beae011501efc4130f04f",
                 "shasum": ""
             },
             "require": {
@@ -3343,39 +3417,39 @@
             ],
             "support": {
                 "issues": "https://github.com/phpstan/phpstan-strict-rules/issues",
-                "source": "https://github.com/phpstan/phpstan-strict-rules/tree/2.1.2"
+                "source": "https://github.com/phpstan/phpstan-strict-rules/tree/2.1.3"
             },
-            "time": "2026-11-23T09:01:11+00:00",
-            "published-time": "2026-11-23T09:02:01+00:00"
+            "time": "2026-12-03T16:54:08+00:00",
+            "published-time": "2026-12-03T17:00:08+00:00"
         },
         {
             "name": "slevomat/coding-standard",
-            "version": "8.31.3",
+            "version": "8.32.0",
             "source": {
                 "type": "git",
                 "url": "https://github.com/slevomat/coding-standard.git",
-                "reference": "b5c34b28811ee2ed323c52c7dabe2f2802dd2f8a"
+                "reference": "a3626af1ca230c42b8e0486c1448c19a8fb9d09f"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/slevomat/coding-standard/zipball/b5c34b28811ee2ed323c52c7dabe2f2802dd2f8a",
-                "reference": "b5c34b28811ee2ed323c52c7dabe2f2802dd2f8a",
+                "url": "https://api.github.com/repos/slevomat/coding-standard/zipball/a3626af1ca230c42b8e0486c1448c19a8fb9d09f",
+                "reference": "a3626af1ca230c42b8e0486c1448c19a8fb9d09f",
                 "shasum": ""
             },
             "require": {
                 "dealerdirect/phpcodesniffer-composer-installer": "^0.7 || ^1.2.1",
                 "php": "^7.4 || ^8.0",
-                "phpstan/phpdoc-parser": "^2.3.6",
+                "phpstan/phpdoc-parser": "^2.4.1",
                 "squizlabs/php_codesniffer": "^4.0.4"
             },
             "require-dev": {
                 "phing/phing": "3.0.1|3.1.2",
                 "php-parallel-lint/php-parallel-lint": "1.4.0",
-                "phpstan/phpstan": "2.3.2",
-                "phpstan/phpstan-deprecation-rules": "2.0.5",
-                "phpstan/phpstan-phpunit": "2.1.1",
-                "phpstan/phpstan-strict-rules": "2.1.0",
-                "phpunit/phpunit": "9.6.38|10.5.66|11.4.4|11.5.57|12.5.40"
+                "phpstan/phpstan": "2.3.7",
+                "phpstan/phpstan-deprecation-rules": "2.0.6",
+                "phpstan/phpstan-phpunit": "2.1.3",
+                "phpstan/phpstan-strict-rules": "2.1.2",
+                "phpunit/phpunit": "9.6.38|10.5.66|11.4.4|11.5.58|12.5.45"
             },
             "type": "phpcodesniffer-standard",
             "extra": {
@@ -3399,7 +3473,7 @@
             ],
             "support": {
                 "issues": "https://github.com/slevomat/coding-standard/issues",
-                "source": "https://github.com/slevomat/coding-standard/tree/8.31.3"
+                "source": "https://github.com/slevomat/coding-standard/tree/8.32.0"
             },
             "funding": [
                 {
@@ -3411,8 +3485,8 @@
                     "type": "tidelift"
                 }
             ],
-            "time": "2026-10-28T16:34:46+00:00",
-            "published-time": "2026-10-28T16:36:09+00:00"
+            "time": "2026-11-26T06:14:25+00:00",
+            "published-time": "2026-11-26T06:36:39+00:00"
         },
         {
             "name": "squizlabs/php_codesniffer",
@@ -3501,16 +3575,16 @@
         },
         {
             "name": "symfony/filesystem",
-            "version": "v8.1.11",
+            "version": "v8.2.1",
             "source": {
                 "type": "git",
                 "url": "https://github.com/symfony/filesystem.git",
-                "reference": "58f57b6a33e3495f7f41e01258f1ae5ef76cccd2"
+                "reference": "82878b4f7289184a4b6b4fb1faa7daed492703a3"
             },
             "dist": {
                 "type": "zip",
-                "url": "https://api.github.com/repos/symfony/filesystem/zipball/58f57b6a33e3495f7f41e01258f1ae5ef76cccd2",
-                "reference": "58f57b6a33e3495f7f41e01258f1ae5ef76cccd2",
+                "url": "https://api.github.com/repos/symfony/filesystem/zipball/82878b4f7289184a4b6b4fb1faa7daed492703a3",
+                "reference": "82878b4f7289184a4b6b4fb1faa7daed492703a3",
                 "shasum": ""
             },
             "require": {
@@ -3548,7 +3622,7 @@
             "description": "Provides basic utilities for the filesystem",
             "homepage": "https://symfony.com",
             "support": {
-                "source": "https://github.com/symfony/filesystem/tree/v8.1.11"
+                "source": "https://github.com/symfony/filesystem/tree/v8.2.1"
             },
             "funding": [
                 {
@@ -3568,8 +3642,8 @@
                     "type": "tidelift"
                 }
             ],
-            "time": "2026-11-04T08:39:20+00:00",
-            "published-time": "2026-11-04T11:32:01+00:00"
+            "time": "2026-11-29T17:33:35+00:00",
+            "published-time": "2026-12-10T12:18:39+00:00"
         }
     ],
     "aliases": [],
diff --git a/pkgs/by-name/pa/paratest/package.nix b/pkgs/by-name/pa/paratest/package.nix
index caeffaea4e50..e4cb16eaac94 100644
--- a/pkgs/by-name/pa/paratest/package.nix
+++ b/pkgs/by-name/pa/paratest/package.nix
@@ -8,17 +8,17 @@
 (php.withExtensions ({ enabled, all }: enabled ++ [ all.pcov ])).buildComposerProject2
   (finalAttrs: {
     pname = "paratest";
-    version = "7.30.0";
+    version = "7.31.0";
 
     src = fetchFromGitHub {
       owner = "paratestphp";
       repo = "paratest";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-yuJ+OS3Ql5htfDMDyLnyRR8O3GGDoDh4GEUKc8VLAEI=";
+      hash = "sha256-GU3G8PXogTZzqC3HiDB+qHp28ezJt8RMCTxGMJWgXQo=";
     };
 
     composerLock = ./composer.lock;
-    vendorHash = "sha256-ejwGTBDDfL9NUWLGR8EhHFbNg+Rhc36o+b0YFzOTrs8=";
+    vendorHash = "sha256-+Cw4hXsAHRt6c6LVBLUtqzOhcwEHKLuajOGEPOqglFY=";
 
     passthru.updateScript = ./update.sh;
 
