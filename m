From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/33] concourse 5.0.0
Date: Wed, 09 Jan 2019 07:45:27 +0000
Message-ID: <53691.patch.22144da0a9a0@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/22144da0a9a012374c2fc659b8e43d686638e281
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse/assets/main/yarn.nix            | 656 +++++++++++++++++-
 .../concourse/default.nix                     |   8 +-
 .../continuous-integration/concourse/deps.nix | 232 ++-----
 3 files changed, 723 insertions(+), 173 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix b/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
index 7c347ee1597c..35489d600c6b 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
@@ -11,6 +11,15 @@
       };
     }
 
+    {
+      name = "accepts-1.3.5.tgz";
+      path = fetchurl {
+        name = "accepts-1.3.5.tgz";
+        url  = "https://registry.yarnpkg.com/accepts/-/accepts-1.3.5.tgz";
+        sha1 = "eb777df6011723a3b14e8a72c0805c8e86746bd2";
+      };
+    }
+
     {
       name = "ajv-4.11.8.tgz";
       path = fetchurl {
@@ -146,6 +155,15 @@
       };
     }
 
+    {
+      name = "array-flatten-1.1.1.tgz";
+      path = fetchurl {
+        name = "array-flatten-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/array-flatten/-/array-flatten-1.1.1.tgz";
+        sha1 = "9a5f699051b1e7073328f2a008968b64ea2955d2";
+      };
+    }
+
     {
       name = "array-unique-0.2.1.tgz";
       path = fetchurl {
@@ -218,6 +236,15 @@
       };
     }
 
+    {
+      name = "async-limiter-1.0.0.tgz";
+      path = fetchurl {
+        name = "async-limiter-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/async-limiter/-/async-limiter-1.0.0.tgz";
+        sha1 = "78faed8c3d074ab81f22b4e985d79e8738f720f8";
+      };
+    }
+
     {
       name = "async-2.6.0.tgz";
       path = fetchurl {
@@ -290,6 +317,15 @@
       };
     }
 
+    {
+      name = "babel-runtime-6.18.0.tgz";
+      path = fetchurl {
+        name = "babel-runtime-6.18.0.tgz";
+        url  = "https://registry.yarnpkg.com/babel-runtime/-/babel-runtime-6.18.0.tgz";
+        sha1 = "0f4177ffd98492ef13b9f823e9994a02584c9078";
+      };
+    }
+
     {
       name = "balanced-match-1.0.0.tgz";
       path = fetchurl {
@@ -380,6 +416,15 @@
       };
     }
 
+    {
+      name = "body-parser-1.18.2.tgz";
+      path = fetchurl {
+        name = "body-parser-1.18.2.tgz";
+        url  = "https://registry.yarnpkg.com/body-parser/-/body-parser-1.18.2.tgz";
+        sha1 = "87678a19d84b47d859b83199bd59bce222b10454";
+      };
+    }
+
     {
       name = "boom-2.10.1.tgz";
       path = fetchurl {
@@ -452,6 +497,15 @@
       };
     }
 
+    {
+      name = "bytes-3.0.0.tgz";
+      path = fetchurl {
+        name = "bytes-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/bytes/-/bytes-3.0.0.tgz";
+        sha1 = "d32815404d689699f85a4ea4fa8755dd13a96048";
+      };
+    }
+
     {
       name = "cache-base-1.0.1.tgz";
       path = fetchurl {
@@ -686,6 +740,15 @@
       };
     }
 
+    {
+      name = "concat-stream-1.5.2.tgz";
+      path = fetchurl {
+        name = "concat-stream-1.5.2.tgz";
+        url  = "https://registry.yarnpkg.com/concat-stream/-/concat-stream-1.5.2.tgz";
+        sha1 = "708978624d856af41a5a741defdd261da752c266";
+      };
+    }
+
     {
       name = "console-control-strings-1.1.0.tgz";
       path = fetchurl {
@@ -695,6 +758,42 @@
       };
     }
 
+    {
+      name = "content-disposition-0.5.2.tgz";
+      path = fetchurl {
+        name = "content-disposition-0.5.2.tgz";
+        url  = "https://registry.yarnpkg.com/content-disposition/-/content-disposition-0.5.2.tgz";
+        sha1 = "0cf68bb9ddf5f2be7961c3a85178cb85dba78cb4";
+      };
+    }
+
+    {
+      name = "content-type-1.0.4.tgz";
+      path = fetchurl {
+        name = "content-type-1.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/content-type/-/content-type-1.0.4.tgz";
+        sha1 = "e138cc75e040c727b1966fe5e5f8c9aee256fe3b";
+      };
+    }
+
+    {
+      name = "cookie-signature-1.0.6.tgz";
+      path = fetchurl {
+        name = "cookie-signature-1.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/cookie-signature/-/cookie-signature-1.0.6.tgz";
+        sha1 = "e303a882b342cc3ee8ca513a79999734dab3ae2c";
+      };
+    }
+
+    {
+      name = "cookie-0.3.1.tgz";
+      path = fetchurl {
+        name = "cookie-0.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/cookie/-/cookie-0.3.1.tgz";
+        sha1 = "e7e0a1f9ef43b4c8ba925c5c5a96e806d16873bb";
+      };
+    }
+
     {
       name = "copy-descriptor-0.1.1.tgz";
       path = fetchurl {
@@ -704,6 +803,15 @@
       };
     }
 
+    {
+      name = "core-js-2.6.3.tgz";
+      path = fetchurl {
+        name = "core-js-2.6.3.tgz";
+        url  = "https://registry.yarnpkg.com/core-js/-/core-js-2.6.3.tgz";
+        sha1 = "4b70938bdffdaf64931e66e2db158f0892289c49";
+      };
+    }
+
     {
       name = "core-util-is-1.0.2.tgz";
       path = fetchurl {
@@ -839,6 +947,33 @@
       };
     }
 
+    {
+      name = "depd-1.1.1.tgz";
+      path = fetchurl {
+        name = "depd-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/depd/-/depd-1.1.1.tgz";
+        sha1 = "5783b4e1c459f06fa5ca27f991f3d06e7a310359";
+      };
+    }
+
+    {
+      name = "depd-1.1.2.tgz";
+      path = fetchurl {
+        name = "depd-1.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/depd/-/depd-1.1.2.tgz";
+        sha1 = "9bcd52e14c097763e749b274c4346ed2e560b5a9";
+      };
+    }
+
+    {
+      name = "destroy-1.0.4.tgz";
+      path = fetchurl {
+        name = "destroy-1.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/destroy/-/destroy-1.0.4.tgz";
+        sha1 = "978857442c44749e4206613e37946205826abd80";
+      };
+    }
+
     {
       name = "detect-libc-1.0.3.tgz";
       path = fetchurl {
@@ -857,6 +992,15 @@
       };
     }
 
+    {
+      name = "ee-first-1.1.1.tgz";
+      path = fetchurl {
+        name = "ee-first-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/ee-first/-/ee-first-1.1.1.tgz";
+        sha1 = "590c61156b0ae2f4f0255732a158b266bc56b21d";
+      };
+    }
+
     {
       name = "electron-to-chromium-1.3.42.tgz";
       path = fetchurl {
@@ -867,11 +1011,20 @@
     }
 
     {
-      name = "elm-format-0.8.0.tgz";
+      name = "elm-analyse-0.15.1.tgz";
       path = fetchurl {
-        name = "elm-format-0.8.0.tgz";
-        url  = "https://registry.yarnpkg.com/elm-format/-/elm-format-0.8.0.tgz";
-        sha1 = "f0d59efd0414c081d3759c35e52d466cc5f7d62c";
+        name = "elm-analyse-0.15.1.tgz";
+        url  = "https://registry.yarnpkg.com/elm-analyse/-/elm-analyse-0.15.1.tgz";
+        sha1 = "80e4f97addfa2095293578210a9abe7a71d870be";
+      };
+    }
+
+    {
+      name = "elm-format-0.8.1.tgz";
+      path = fetchurl {
+        name = "elm-format-0.8.1.tgz";
+        url  = "https://registry.yarnpkg.com/elm-format/-/elm-format-0.8.1.tgz";
+        sha1 = "37796fc06b8460a6d76a054a1216d86d8481155e";
       };
     }
 
@@ -893,6 +1046,15 @@
       };
     }
 
+    {
+      name = "encodeurl-1.0.2.tgz";
+      path = fetchurl {
+        name = "encodeurl-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/encodeurl/-/encodeurl-1.0.2.tgz";
+        sha1 = "ad3ff4c86ec2d029322f5a02c3a9a606c95b3f59";
+      };
+    }
+
     {
       name = "errno-0.1.7.tgz";
       path = fetchurl {
@@ -902,6 +1064,15 @@
       };
     }
 
+    {
+      name = "escape-html-1.0.3.tgz";
+      path = fetchurl {
+        name = "escape-html-1.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/escape-html/-/escape-html-1.0.3.tgz";
+        sha1 = "0258eae4d3d0c0974de1c169188ef0051d1d1988";
+      };
+    }
+
     {
       name = "escape-string-regexp-1.0.5.tgz";
       path = fetchurl {
@@ -911,6 +1082,15 @@
       };
     }
 
+    {
+      name = "etag-1.8.1.tgz";
+      path = fetchurl {
+        name = "etag-1.8.1.tgz";
+        url  = "https://registry.yarnpkg.com/etag/-/etag-1.8.1.tgz";
+        sha1 = "41ae2eeb65efa62268aebfea83ac7d79299b0887";
+      };
+    }
+
     {
       name = "execa-0.7.0.tgz";
       path = fetchurl {
@@ -947,6 +1127,24 @@
       };
     }
 
+    {
+      name = "express-ws-2.0.0.tgz";
+      path = fetchurl {
+        name = "express-ws-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/express-ws/-/express-ws-2.0.0.tgz";
+        sha1 = "96d13fa41c8de8fa5dcbfa2dacace6f594272888";
+      };
+    }
+
+    {
+      name = "express-4.16.3.tgz";
+      path = fetchurl {
+        name = "express-4.16.3.tgz";
+        url  = "https://registry.yarnpkg.com/express/-/express-4.16.3.tgz";
+        sha1 = "6af8a502350db3246ecc4becf6b5a34d22f7ed53";
+      };
+    }
+
     {
       name = "extend-shallow-2.0.1.tgz";
       path = fetchurl {
@@ -1064,6 +1262,15 @@
       };
     }
 
+    {
+      name = "finalhandler-1.1.1.tgz";
+      path = fetchurl {
+        name = "finalhandler-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/finalhandler/-/finalhandler-1.1.1.tgz";
+        sha1 = "eebf4ed840079c83f4249038c9d703008301b105";
+      };
+    }
+
     {
       name = "find-elm-dependencies-1.0.2.tgz";
       path = fetchurl {
@@ -1091,6 +1298,15 @@
       };
     }
 
+    {
+      name = "find-0.2.7.tgz";
+      path = fetchurl {
+        name = "find-0.2.7.tgz";
+        url  = "https://registry.yarnpkg.com/find/-/find-0.2.7.tgz";
+        sha1 = "7afbd00f8f08c5b622f97cda6f714173d547bb3f";
+      };
+    }
+
     {
       name = "firstline-1.2.0.tgz";
       path = fetchurl {
@@ -1163,6 +1379,15 @@
       };
     }
 
+    {
+      name = "forwarded-0.1.2.tgz";
+      path = fetchurl {
+        name = "forwarded-0.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/forwarded/-/forwarded-0.1.2.tgz";
+        sha1 = "98c23dab1175657b8c0573e8ceccd91b0ff18c84";
+      };
+    }
+
     {
       name = "fragment-cache-0.2.1.tgz";
       path = fetchurl {
@@ -1172,6 +1397,15 @@
       };
     }
 
+    {
+      name = "fresh-0.5.2.tgz";
+      path = fetchurl {
+        name = "fresh-0.5.2.tgz";
+        url  = "https://registry.yarnpkg.com/fresh/-/fresh-0.5.2.tgz";
+        sha1 = "3d8cadd90d976569fa835ab1f8e4b23a105605a7";
+      };
+    }
+
     {
       name = "fs-extra-0.30.0.tgz";
       path = fetchurl {
@@ -1181,6 +1415,15 @@
       };
     }
 
+    {
+      name = "fs-extra-2.0.0.tgz";
+      path = fetchurl {
+        name = "fs-extra-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/fs-extra/-/fs-extra-2.0.0.tgz";
+        sha1 = "337352bded4a0b714f3eb84de8cea765e9d37600";
+      };
+    }
+
     {
       name = "fs-minipass-1.2.5.tgz";
       path = fetchurl {
@@ -1523,6 +1766,24 @@
       };
     }
 
+    {
+      name = "http-errors-1.6.2.tgz";
+      path = fetchurl {
+        name = "http-errors-1.6.2.tgz";
+        url  = "https://registry.yarnpkg.com/http-errors/-/http-errors-1.6.2.tgz";
+        sha1 = "0a002cc85707192a7e7946ceedc11155f60ec736";
+      };
+    }
+
+    {
+      name = "http-errors-1.6.3.tgz";
+      path = fetchurl {
+        name = "http-errors-1.6.3.tgz";
+        url  = "https://registry.yarnpkg.com/http-errors/-/http-errors-1.6.3.tgz";
+        sha1 = "8b55680bb4be283a0b5bf4ea2e38580be1d9320d";
+      };
+    }
+
     {
       name = "http-signature-1.1.1.tgz";
       path = fetchurl {
@@ -1541,6 +1802,15 @@
       };
     }
 
+    {
+      name = "iconv-lite-0.4.19.tgz";
+      path = fetchurl {
+        name = "iconv-lite-0.4.19.tgz";
+        url  = "https://registry.yarnpkg.com/iconv-lite/-/iconv-lite-0.4.19.tgz";
+        sha1 = "f7468f60135f5e5dad3399c0a81be9a1603a082b";
+      };
+    }
+
     {
       name = "iconv-lite-0.4.24.tgz";
       path = fetchurl {
@@ -1604,6 +1874,15 @@
       };
     }
 
+    {
+      name = "ipaddr.js-1.8.0.tgz";
+      path = fetchurl {
+        name = "ipaddr.js-1.8.0.tgz";
+        url  = "https://registry.yarnpkg.com/ipaddr.js/-/ipaddr.js-1.8.0.tgz";
+        sha1 = "eaa33d6ddd7ace8f7f6fe0c9ca0440e706738b1e";
+      };
+    }
+
     {
       name = "is-accessor-descriptor-0.1.6.tgz";
       path = fetchurl {
@@ -2144,6 +2423,15 @@
       };
     }
 
+    {
+      name = "lodash-4.17.5.tgz";
+      path = fetchurl {
+        name = "lodash-4.17.5.tgz";
+        url  = "https://registry.yarnpkg.com/lodash/-/lodash-4.17.5.tgz";
+        sha1 = "99a92d65c0272debe8c96b6057bc8fbfa3bed511";
+      };
+    }
+
     {
       name = "lru-cache-4.1.3.tgz";
       path = fetchurl {
@@ -2180,6 +2468,15 @@
       };
     }
 
+    {
+      name = "media-typer-0.3.0.tgz";
+      path = fetchurl {
+        name = "media-typer-0.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/media-typer/-/media-typer-0.3.0.tgz";
+        sha1 = "8710d7af0aa626f8fffa1ce00168545263255748";
+      };
+    }
+
     {
       name = "mem-1.1.0.tgz";
       path = fetchurl {
@@ -2189,6 +2486,24 @@
       };
     }
 
+    {
+      name = "merge-descriptors-1.0.1.tgz";
+      path = fetchurl {
+        name = "merge-descriptors-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/merge-descriptors/-/merge-descriptors-1.0.1.tgz";
+        sha1 = "b00aaa556dd8b44568150ec9d1b953f3f90cbb61";
+      };
+    }
+
+    {
+      name = "methods-1.1.2.tgz";
+      path = fetchurl {
+        name = "methods-1.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/methods/-/methods-1.1.2.tgz";
+        sha1 = "5529a4d67654134edcc5266656835b0f851afcee";
+      };
+    }
+
     {
       name = "micromatch-2.3.11.tgz";
       path = fetchurl {
@@ -2225,6 +2540,15 @@
       };
     }
 
+    {
+      name = "mime-db-1.37.0.tgz";
+      path = fetchurl {
+        name = "mime-db-1.37.0.tgz";
+        url  = "https://registry.yarnpkg.com/mime-db/-/mime-db-1.37.0.tgz";
+        sha1 = "0b6a0ce6fdbe9576e25f1f2d2fde8830dc0ad0d8";
+      };
+    }
+
     {
       name = "mime-types-2.1.18.tgz";
       path = fetchurl {
@@ -2234,6 +2558,15 @@
       };
     }
 
+    {
+      name = "mime-types-2.1.21.tgz";
+      path = fetchurl {
+        name = "mime-types-2.1.21.tgz";
+        url  = "https://registry.yarnpkg.com/mime-types/-/mime-types-2.1.21.tgz";
+        sha1 = "28995aa1ecb770742fe6ae7e58f9181c744b3f96";
+      };
+    }
+
     {
       name = "mime-types-2.1.20.tgz";
       path = fetchurl {
@@ -2243,6 +2576,15 @@
       };
     }
 
+    {
+      name = "mime-1.4.1.tgz";
+      path = fetchurl {
+        name = "mime-1.4.1.tgz";
+        url  = "https://registry.yarnpkg.com/mime/-/mime-1.4.1.tgz";
+        sha1 = "121f9ebc49e3766f311a76e1fa1c8003c4b03aa6";
+      };
+    }
+
     {
       name = "mime-1.6.0.tgz";
       path = fetchurl {
@@ -2378,6 +2720,15 @@
       };
     }
 
+    {
+      name = "negotiator-0.6.1.tgz";
+      path = fetchurl {
+        name = "negotiator-0.6.1.tgz";
+        url  = "https://registry.yarnpkg.com/negotiator/-/negotiator-0.6.1.tgz";
+        sha1 = "2b327184e8992101177b28563fb5e7102acd0ca9";
+      };
+    }
+
     {
       name = "node-elm-compiler-4.3.3.tgz";
       path = fetchurl {
@@ -2414,6 +2765,15 @@
       };
     }
 
+    {
+      name = "node-watch-0.5.5.tgz";
+      path = fetchurl {
+        name = "node-watch-0.5.5.tgz";
+        url  = "https://registry.yarnpkg.com/node-watch/-/node-watch-0.5.5.tgz";
+        sha1 = "34865ba8bc6861ab086acdcc3403e40ed55c3274";
+      };
+    }
+
     {
       name = "nopt-4.0.1.tgz";
       path = fetchurl {
@@ -2558,6 +2918,15 @@
       };
     }
 
+    {
+      name = "on-finished-2.3.0.tgz";
+      path = fetchurl {
+        name = "on-finished-2.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/on-finished/-/on-finished-2.3.0.tgz";
+        sha1 = "20f1336481b083cd75337992a16971aa2d906947";
+      };
+    }
+
     {
       name = "once-1.4.0.tgz";
       path = fetchurl {
@@ -2567,6 +2936,24 @@
       };
     }
 
+    {
+      name = "open-0.0.5.tgz";
+      path = fetchurl {
+        name = "open-0.0.5.tgz";
+        url  = "https://registry.yarnpkg.com/open/-/open-0.0.5.tgz";
+        sha1 = "42c3e18ec95466b6bf0dc42f3a2945c3f0cad8fc";
+      };
+    }
+
+    {
+      name = "options-0.0.6.tgz";
+      path = fetchurl {
+        name = "options-0.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/options/-/options-0.0.6.tgz";
+        sha1 = "ec22d312806bb53e731773e7cdaefcf1c643128f";
+      };
+    }
+
     {
       name = "os-homedir-1.0.2.tgz";
       path = fetchurl {
@@ -2648,6 +3035,15 @@
       };
     }
 
+    {
+      name = "parseurl-1.3.2.tgz";
+      path = fetchurl {
+        name = "parseurl-1.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/parseurl/-/parseurl-1.3.2.tgz";
+        sha1 = "fc289d4ed8993119460c156253262cdc8de65bf3";
+      };
+    }
+
     {
       name = "pascalcase-0.1.1.tgz";
       path = fetchurl {
@@ -2693,6 +3089,15 @@
       };
     }
 
+    {
+      name = "path-to-regexp-0.1.7.tgz";
+      path = fetchurl {
+        name = "path-to-regexp-0.1.7.tgz";
+        url  = "https://registry.yarnpkg.com/path-to-regexp/-/path-to-regexp-0.1.7.tgz";
+        sha1 = "df604178005f522f15eb4490e7247a1bfaa67f8c";
+      };
+    }
+
     {
       name = "performance-now-0.2.0.tgz";
       path = fetchurl {
@@ -2801,6 +3206,15 @@
       };
     }
 
+    {
+      name = "proxy-addr-2.0.4.tgz";
+      path = fetchurl {
+        name = "proxy-addr-2.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/proxy-addr/-/proxy-addr-2.0.4.tgz";
+        sha1 = "ecfc733bf22ff8c6f407fa275327b9ab67e48b93";
+      };
+    }
+
     {
       name = "prr-1.0.1.tgz";
       path = fetchurl {
@@ -2837,6 +3251,15 @@
       };
     }
 
+    {
+      name = "qs-6.5.1.tgz";
+      path = fetchurl {
+        name = "qs-6.5.1.tgz";
+        url  = "https://registry.yarnpkg.com/qs/-/qs-6.5.1.tgz";
+        sha1 = "349cdf6eef89ec45c12d7d5eb3fc0c870343a6d8";
+      };
+    }
+
     {
       name = "qs-6.2.3.tgz";
       path = fetchurl {
@@ -2864,15 +3287,6 @@
       };
     }
 
-    {
-      name = "qs-6.5.1.tgz";
-      path = fetchurl {
-        name = "qs-6.5.1.tgz";
-        url  = "https://registry.yarnpkg.com/qs/-/qs-6.5.1.tgz";
-        sha1 = "349cdf6eef89ec45c12d7d5eb3fc0c870343a6d8";
-      };
-    }
-
     {
       name = "qs-6.5.2.tgz";
       path = fetchurl {
@@ -2891,6 +3305,24 @@
       };
     }
 
+    {
+      name = "range-parser-1.2.0.tgz";
+      path = fetchurl {
+        name = "range-parser-1.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/range-parser/-/range-parser-1.2.0.tgz";
+        sha1 = "f49be6b487894ddc40dcc94a322f611092e00d5e";
+      };
+    }
+
+    {
+      name = "raw-body-2.3.2.tgz";
+      path = fetchurl {
+        name = "raw-body-2.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/raw-body/-/raw-body-2.3.2.tgz";
+        sha1 = "bcd60c77d3eb93cde0050295c3f379389bc88f89";
+      };
+    }
+
     {
       name = "rc-1.2.8.tgz";
       path = fetchurl {
@@ -2927,6 +3359,15 @@
       };
     }
 
+    {
+      name = "regenerator-runtime-0.9.6.tgz";
+      path = fetchurl {
+        name = "regenerator-runtime-0.9.6.tgz";
+        url  = "https://registry.yarnpkg.com/regenerator-runtime/-/regenerator-runtime-0.9.6.tgz";
+        sha1 = "d33eb95d0d2001a4be39659707c51b0cb71ce029";
+      };
+    }
+
     {
       name = "regex-cache-0.4.4.tgz";
       path = fetchurl {
@@ -3017,6 +3458,15 @@
       };
     }
 
+    {
+      name = "request-2.83.0.tgz";
+      path = fetchurl {
+        name = "request-2.83.0.tgz";
+        url  = "https://registry.yarnpkg.com/request/-/request-2.83.0.tgz";
+        sha1 = "ca0b65da02ed62935887808e6f510381034e3356";
+      };
+    }
+
     {
       name = "request-2.85.0.tgz";
       path = fetchurl {
@@ -3089,6 +3539,15 @@
       };
     }
 
+    {
+      name = "safe-buffer-5.1.1.tgz";
+      path = fetchurl {
+        name = "safe-buffer-5.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/safe-buffer/-/safe-buffer-5.1.1.tgz";
+        sha1 = "893312af69b2123def71f57889001671eeb2c853";
+      };
+    }
+
     {
       name = "safe-buffer-5.1.2.tgz";
       path = fetchurl {
@@ -3134,6 +3593,24 @@
       };
     }
 
+    {
+      name = "send-0.16.2.tgz";
+      path = fetchurl {
+        name = "send-0.16.2.tgz";
+        url  = "https://registry.yarnpkg.com/send/-/send-0.16.2.tgz";
+        sha1 = "6ecca1e0f8c156d141597559848df64730a6bbc1";
+      };
+    }
+
+    {
+      name = "serve-static-1.13.2.tgz";
+      path = fetchurl {
+        name = "serve-static-1.13.2.tgz";
+        url  = "https://registry.yarnpkg.com/serve-static/-/serve-static-1.13.2.tgz";
+        sha1 = "095e8472fd5b46237db50ce486a43f4b86c6cec1";
+      };
+    }
+
     {
       name = "set-blocking-2.0.0.tgz";
       path = fetchurl {
@@ -3161,6 +3638,24 @@
       };
     }
 
+    {
+      name = "setprototypeof-1.0.3.tgz";
+      path = fetchurl {
+        name = "setprototypeof-1.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/setprototypeof/-/setprototypeof-1.0.3.tgz";
+        sha1 = "66567e37043eeb4f04d91bd658c0cbefb55b8e04";
+      };
+    }
+
+    {
+      name = "setprototypeof-1.1.0.tgz";
+      path = fetchurl {
+        name = "setprototypeof-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/setprototypeof/-/setprototypeof-1.1.0.tgz";
+        sha1 = "d0bd85536887b6fe7c0d818cb962d9d91c54e656";
+      };
+    }
+
     {
       name = "shebang-command-1.2.0.tgz";
       path = fetchurl {
@@ -3314,6 +3809,24 @@
       };
     }
 
+    {
+      name = "statuses-1.5.0.tgz";
+      path = fetchurl {
+        name = "statuses-1.5.0.tgz";
+        url  = "https://registry.yarnpkg.com/statuses/-/statuses-1.5.0.tgz";
+        sha1 = "161c7dac177659fd9811f43771fa99381478628c";
+      };
+    }
+
+    {
+      name = "statuses-1.4.0.tgz";
+      path = fetchurl {
+        name = "statuses-1.4.0.tgz";
+        url  = "https://registry.yarnpkg.com/statuses/-/statuses-1.4.0.tgz";
+        sha1 = "bb73d446da2796106efcc1b601a253d6c46bd087";
+      };
+    }
+
     {
       name = "stealthy-require-1.1.1.tgz";
       path = fetchurl {
@@ -3404,6 +3917,15 @@
       };
     }
 
+    {
+      name = "sums-0.2.4.tgz";
+      path = fetchurl {
+        name = "sums-0.2.4.tgz";
+        url  = "https://registry.yarnpkg.com/sums/-/sums-0.2.4.tgz";
+        sha1 = "d78c14398297d604fe6588dc3b03deca7b91ba93";
+      };
+    }
+
     {
       name = "supports-color-4.2.0.tgz";
       path = fetchurl {
@@ -3476,6 +3998,15 @@
       };
     }
 
+    {
+      name = "through2-2.0.1.tgz";
+      path = fetchurl {
+        name = "through2-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/through2/-/through2-2.0.1.tgz";
+        sha1 = "384e75314d49f32de12eebb8136b8eb6b5d59da9";
+      };
+    }
+
     {
       name = "through-2.3.8.tgz";
       path = fetchurl {
@@ -3485,6 +4016,15 @@
       };
     }
 
+    {
+      name = "tmp-0.0.31.tgz";
+      path = fetchurl {
+        name = "tmp-0.0.31.tgz";
+        url  = "https://registry.yarnpkg.com/tmp/-/tmp-0.0.31.tgz";
+        sha1 = "8f38ab9438e17315e5dbd8b3657e8bfb277ae4a7";
+      };
+    }
+
     {
       name = "to-object-path-0.3.0.tgz";
       path = fetchurl {
@@ -3530,6 +4070,15 @@
       };
     }
 
+    {
+      name = "traverse-chain-0.1.0.tgz";
+      path = fetchurl {
+        name = "traverse-chain-0.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/traverse-chain/-/traverse-chain-0.1.0.tgz";
+        sha1 = "61dbc2d53b69ff6091a12a168fd7d433107e40f1";
+      };
+    }
+
     {
       name = "traverse-0.3.9.tgz";
       path = fetchurl {
@@ -3566,6 +4115,24 @@
       };
     }
 
+    {
+      name = "type-is-1.6.16.tgz";
+      path = fetchurl {
+        name = "type-is-1.6.16.tgz";
+        url  = "https://registry.yarnpkg.com/type-is/-/type-is-1.6.16.tgz";
+        sha1 = "f89ce341541c672b25ee7ae3c73dee3b2be50194";
+      };
+    }
+
+    {
+      name = "typedarray-0.0.6.tgz";
+      path = fetchurl {
+        name = "typedarray-0.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/typedarray/-/typedarray-0.0.6.tgz";
+        sha1 = "867ac74e3864187b1d3d47d996a78ec5c8830777";
+      };
+    }
+
     {
       name = "uglify-js-3.3.22.tgz";
       path = fetchurl {
@@ -3584,6 +4151,24 @@
       };
     }
 
+    {
+      name = "ultron-1.0.2.tgz";
+      path = fetchurl {
+        name = "ultron-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/ultron/-/ultron-1.0.2.tgz";
+        sha1 = "ace116ab557cd197386a4e88f4685378c8b2e4fa";
+      };
+    }
+
+    {
+      name = "ultron-1.1.1.tgz";
+      path = fetchurl {
+        name = "ultron-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/ultron/-/ultron-1.1.1.tgz";
+        sha1 = "9fe1536a10a664a65266a1e3ccf85fd36302bc9c";
+      };
+    }
+
     {
       name = "union-value-1.0.0.tgz";
       path = fetchurl {
@@ -3593,6 +4178,15 @@
       };
     }
 
+    {
+      name = "unpipe-1.0.0.tgz";
+      path = fetchurl {
+        name = "unpipe-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/unpipe/-/unpipe-1.0.0.tgz";
+        sha1 = "b2bf4ee8514aae6165b4817829d21b2ef49904ec";
+      };
+    }
+
     {
       name = "unset-value-1.0.0.tgz";
       path = fetchurl {
@@ -3647,6 +4241,15 @@
       };
     }
 
+    {
+      name = "utils-merge-1.0.1.tgz";
+      path = fetchurl {
+        name = "utils-merge-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/utils-merge/-/utils-merge-1.0.1.tgz";
+        sha1 = "9f95710f50a267947b2ccc124741c1028427e713";
+      };
+    }
+
     {
       name = "uuid-3.3.2.tgz";
       path = fetchurl {
@@ -3665,6 +4268,15 @@
       };
     }
 
+    {
+      name = "vary-1.1.2.tgz";
+      path = fetchurl {
+        name = "vary-1.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/vary/-/vary-1.1.2.tgz";
+        sha1 = "2299f02c6ded30d4a5961b0b9f74524a18f634fc";
+      };
+    }
+
     {
       name = "verror-1.10.0.tgz";
       path = fetchurl {
@@ -3719,6 +4331,24 @@
       };
     }
 
+    {
+      name = "ws-3.3.1.tgz";
+      path = fetchurl {
+        name = "ws-3.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/ws/-/ws-3.3.1.tgz";
+        sha1 = "d97e34dee06a1190c61ac1e95f43cb60b78cf939";
+      };
+    }
+
+    {
+      name = "ws-1.1.5.tgz";
+      path = fetchurl {
+        name = "ws-1.1.5.tgz";
+        url  = "https://registry.yarnpkg.com/ws/-/ws-1.1.5.tgz";
+        sha1 = "cbd9e6e75e09fc5d2c90015f21f0c40875e0dd51";
+      };
+    }
+
     {
       name = "xmlbuilder-8.2.2.tgz";
       path = fetchurl {
diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index d04df9849085..0219addffa2b 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -8,13 +8,13 @@
 
 let
 
-  version = "c862322702eea2fd561b1a04de18ab1c1ef4810b";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     repo = "concourse";
     owner = "concourse";
-    rev = "${version}";
-    sha256 = "1l8grpr6w5badz9khwdcrhf07a8g8p9gax6djkbr0sq50xn68lfc";
+    rev = "v${version}";
+    sha256 = "0srnfawisvpisypiklhjbnfm8ppnx9g221vg23wi7vrpsk7bzin7";
   };
 
   main-asset = callPackage ./assets/main {
@@ -62,7 +62,7 @@ in
     passthru = {
       inherit resources main-asset mkResourcesDir resourceDir;
     };
-    packages = [ "bin/cmd/concourse" ];
+    packages = [ "cmd/concourse" ];
     platforms = stdenv.lib.platforms.linux;
     preBuild =''
       cp -R ${main-asset}/. go/src/github.com/concourse/concourse/web/
diff --git a/pkgs/development/tools/continuous-integration/concourse/deps.nix b/pkgs/development/tools/continuous-integration/concourse/deps.nix
index 49688f532d40..5ccec37b9f97 100644
--- a/pkgs/development/tools/continuous-integration/concourse/deps.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/deps.nix
@@ -36,8 +36,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/cloudfoundry/garden";
-      rev = "7999b305fe99";
-      sha256 = "17qjrckyq1nb8q9ns74inl3m08kwi9hviwk85mm9i4xhs03947qa";
+      rev = "62470dc86365";
+      sha256 = "0xphfc2v42vbba0x3b5v4r2g3w0dsr3g93km80cvgv9zif28nz4z";
     };
   }
 
@@ -106,8 +106,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/Masterminds/squirrel";
-      rev = "cebd809c54c4";
-      sha256 = "0xfbxn921h95b5di9cay3bjb8ygam3h718z0plqjdnrqlvqxfbzx";
+      rev = "fa735ea14f09";
+      sha256 = "0181nlm3gifnvz56530gs2la6wdd7znxyd7mlwlsgmg2wnl8cdky";
     };
   }
 
@@ -126,8 +126,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/NYTimes/gziphandler";
-      rev = "v1.0.1";
-      sha256 = "0bh6qqz2iyrnxhhj02s8mqayqwqxy182ldxh97q1vg7phlbm52xx";
+      rev = "v1.1.1";
+      sha256 = "0rhrjlw220hnymzfccm0yir3pc9dpj7h3gwzhzq2cbsb3hhsqvyy";
     };
   }
 
@@ -236,8 +236,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/aws/aws-sdk-go";
-      rev = "v1.15.11";
-      sha256 = "0w960w39k3nyc17p1lvd41cls39qwg7kzfm57vfbdb4h1m5sck99";
+      rev = "v1.17.4";
+      sha256 = "1kis7bdpqvhb6fi2y71nf7mhkmkmqvj8hlvlhaypipgdvzlvp93d";
     };
   }
 
@@ -256,8 +256,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/beorn7/perks";
-      rev = "3ac7bf7a47d1";
-      sha256 = "1qc3l4r818xpvrhshh1sisc5lvl9479qspcfcdbivdyh0apah83r";
+      rev = "3a771d992973";
+      sha256 = "1l2lns4f5jabp61201sh88zf3b0q793w4zdgp9nll7mmfcxxjif3";
     };
   }
 
@@ -316,8 +316,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/cenkalti/backoff";
-      rev = "v2.1.0";
-      sha256 = "0brq52h6r99rfikbc7p2q7pcnymaf5xz6xb73gpxi1px3vr1m7mv";
+      rev = "v2.1.1";
+      sha256 = "1mf4lsl3rbb8kk42x0mrhzzy4ikqy0jf6nxpzhkr02rdgwh6rjk8";
     };
   }
 
@@ -366,8 +366,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/cloudfoundry/bosh-utils";
-      rev = "15c556314b68";
-      sha256 = "03wj1rj7rlnkzx4n93cdyfcmiii0zccxs9g9z0zhmm76mqdhdpmj";
+      rev = "c2cf699102bd";
+      sha256 = "098s9pfds3b72gzqiw131vxs700gaz314ps5yl9f76q08jzl47y4";
     };
   }
 
@@ -396,8 +396,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/concourse/baggageclaim";
-      rev = "v1.3.3";
-      sha256 = "1wdgdpnh90lz0h4clrsj6vmkc7amm2xk3g8if337jvgp9g7mqqnp";
+      rev = "v1.3.5";
+      sha256 = "1ja0dax4ai62fkv1gznv9cy3mxac30r1vhazzqndv9c3p900fc4g";
     };
   }
 
@@ -416,8 +416,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/concourse/flag";
-      rev = "cb47f24fff1c";
-      sha256 = "00rn2lbhc05hsd8hff1jv2f6ybiiaf2wrql8v6kybx7aggby0fc9";
+      rev = "v1.0.0";
+      sha256 = "0xqd004w95mfrsmyna67wr8hz9ivzq79mwpb2v6id3jlr7j26ag9";
     };
   }
 
@@ -601,16 +601,6 @@
     };
   }
 
-  {
-    goPackagePath = "github.com/felixge/tcpkeepalive";
-    fetch = {
-      type = "git";
-      url = "https://github.com/felixge/tcpkeepalive";
-      rev = "5bb0b2dea91e";
-      sha256 = "0cssawmimyv0vpvwcvd51ldczgldh9vaaycs9nxxz4c3q74nsq61";
-    };
-  }
-
   {
     goPackagePath = "github.com/fsnotify/fsnotify";
     fetch = {
@@ -631,16 +621,6 @@
     };
   }
 
-  {
-    goPackagePath = "github.com/go-ini/ini";
-    fetch = {
-      type = "git";
-      url = "https://github.com/go-ini/ini";
-      rev = "v1.25.4";
-      sha256 = "0b6cql5ripbiyrm18d6bfd1rfjnwcbskppw3d0vb80l0wy72d0c6";
-    };
-  }
-
   {
     goPackagePath = "github.com/go-ldap/ldap";
     fetch = {
@@ -841,16 +821,6 @@
     };
   }
 
-  {
-    goPackagePath = "github.com/gopherjs/gopherjs";
-    fetch = {
-      type = "git";
-      url = "https://github.com/gopherjs/gopherjs";
-      rev = "0210a2f0f73c";
-      sha256 = "1n80xjfc1dkxs8h8mkpw83n89wi5n7hzc3rxhwjs76rkxpq3rc9j";
-    };
-  }
-
   {
     goPackagePath = "github.com/gorilla/context";
     fetch = {
@@ -886,8 +856,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/gorilla/websocket";
-      rev = "v1.2.0";
-      sha256 = "1bhgs2542qs49p1dafybqxfs2qc072xv41w5nswyrknwyjxxs2a1";
+      rev = "v1.4.0";
+      sha256 = "00i4vb31nsfkzzk7swvx3i75r2d960js3dri1875vypk3v2s0pzk";
     };
   }
 
@@ -1002,12 +972,12 @@
   }
 
   {
-    goPackagePath = "github.com/evandigby/go-msgpack";
+    goPackagePath = "github.com/hashicorp/go-msgpack";
     fetch = {
       type = "git";
-      url = "https://github.com/evandigby/go-msgpack";
-      rev = "b3f48f4eda2a";
-      sha256 = "08b7vnfihrqi4i2g5h6imyjr6zlmbypaiak2sylpxc040vj51ns0";
+      url = "https://github.com/hashicorp/go-msgpack";
+      rev = "v0.5.3";
+      sha256 = "00jv0ajqd58pkb2yyhlrjp0rv1mvb1ijx3yqjyikcmzvk9jb4h5m";
     };
   }
 
@@ -1202,12 +1172,12 @@
   }
 
   {
-    goPackagePath = "github.com/influxdata/influxdb";
+    goPackagePath = "github.com/influxdata/influxdb1-client";
     fetch = {
       type = "git";
-      url = "https://github.com/influxdata/influxdb";
-      rev = "v1.6.1";
-      sha256 = "1qdks06xddf2vjvldhvh140xp41dricx5kjmjlw2xla6rdgkq5rp";
+      url = "https://github.com/influxdata/influxdb1-client";
+      rev = "f8cdb5d5f175";
+      sha256 = "18byscpay8nhxq5abvb10a2fklzz35lns3dnvf64p3s7qvwq5fx4";
     };
   }
 
@@ -1236,8 +1206,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/jmespath/go-jmespath";
-      rev = "0b12d6b521d8";
-      sha256 = "1vv6hph8j6xgv7gwl9vvhlsaaqsm22sxxqmgmldi4v11783pc1ld";
+      rev = "c2b33e8439af";
+      sha256 = "1r6w7ydx8ydryxk3sfhzsk8m6f1nsik9jg3i1zhi69v4kfl4d5cz";
     };
   }
 
@@ -1261,16 +1231,6 @@
     };
   }
 
-  {
-    goPackagePath = "github.com/jtolds/gls";
-    fetch = {
-      type = "git";
-      url = "https://github.com/jtolds/gls";
-      rev = "v4.2.1";
-      sha256 = "1vm37pvn0k4r6d3m620swwgama63laz8hhj3pyisdhxwam4m2g1h";
-    };
-  }
-
   {
     goPackagePath = "github.com/juju/ratelimit";
     fetch = {
@@ -1316,8 +1276,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kr/pty";
-      rev = "v1.1.2";
-      sha256 = "1jhi5g23xsrqkfjg9a7l7rqzgx2mlf2w11892nng9p9f7xp55k6h";
+      rev = "v1.1.3";
+      sha256 = "0knzlvndfgjm2k23vhp2xj1cv3fm31vbg5b20gdl1vnxk7rh549h";
     };
   }
 
@@ -1396,8 +1356,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/mattn/go-colorable";
-      rev = "v0.0.9";
-      sha256 = "1nwjmsppsjicr7anq8na6md7b1z84l9ppnlr045hhxjvbkqwalvx";
+      rev = "v0.1.1";
+      sha256 = "0l640974j804c1yyjfgyxqlsivz0yrzmbql4mhcw2azryigkp08p";
     };
   }
 
@@ -1406,8 +1366,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/mattn/go-isatty";
-      rev = "v0.0.4";
-      sha256 = "0zs92j2cqaw9j8qx1sdxpv3ap0rgbs0vrvi72m40mg8aa36gd39w";
+      rev = "v0.0.5";
+      sha256 = "114d5xm8rfxplzd7nxz97gfngb4bhqy102szl084d1afcxsvm4aa";
     };
   }
 
@@ -1436,8 +1396,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/matttproud/golang_protobuf_extensions";
-      rev = "fc2b8d3a73c4";
-      sha256 = "0ajg41h6402big484drvm72wvid1af2sffw0qkzbmpy04lq68ahj";
+      rev = "v1.0.1";
+      sha256 = "1d0c1isd2lk9pnfq2nk0aih356j30k3h1gi2w0ixsivi5csl7jya";
     };
   }
 
@@ -1456,8 +1416,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/miekg/dns";
-      rev = "v1.1.1";
-      sha256 = "1zz6gm852yr0p9sxa1cqd0b6a6lrvl588jhfmg91hrgndvg7swck";
+      rev = "v1.1.4";
+      sha256 = "17apnm7q5v7bhmpvrk3rbi0gjqk8z3cwkm90q1dfzrfvbvp71z5d";
     };
   }
 
@@ -1611,16 +1571,6 @@
     };
   }
 
-  {
-    goPackagePath = "github.com/papertrail/remote_syslog2";
-    fetch = {
-      type = "git";
-      url = "https://github.com/papertrail/remote_syslog2";
-      rev = "5bae4a1ac1c2";
-      sha256 = "0ic60j8h31mrydnwxrlhzr0086mj6hg7mb244ngkj50nbxliha9j";
-    };
-  }
-
   {
     goPackagePath = "github.com/pascaldekloe/goe";
     fetch = {
@@ -1666,8 +1616,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/pkg/errors";
-      rev = "v0.8.0";
-      sha256 = "001i6n71ghp2l6kdl3qq1v2vmghcz3kicv9a5wgcihrzigm75pp5";
+      rev = "v0.8.1";
+      sha256 = "0g5qcb4d4fd96midz0zdk8b9kz8xkzwfa8kr1cliqbg8sxsy5vd1";
     };
   }
 
@@ -1676,8 +1626,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/pkg/term";
-      rev = "bffc007b7fd5";
-      sha256 = "0c9xnx7dyw7j890nm9av5fjpqjb129z7vbg3lw554vwnckc84x54";
+      rev = "aa71e9d9e942";
+      sha256 = "1gyxnj4jq3z2k4gjwwlz8hn56c1ys8jvafdd61nd6qs8jwp6iqp3";
     };
   }
 
@@ -1706,8 +1656,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/prometheus/client_golang";
-      rev = "v0.9.0-pre1";
-      sha256 = "1djwz6shmyx5kbp9b1pim3kncq2jwn3qhbx4b0b4lq7msww76hpz";
+      rev = "v0.9.2";
+      sha256 = "02b4yg6rfag0m3j0i39sillcm5xczwv8h133vn12yr8qw04cnigs";
     };
   }
 
@@ -1716,8 +1666,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/prometheus/client_model";
-      rev = "fa8ad6fec335";
-      sha256 = "11a7v1fjzhhwsl128znjcf5v7v6129xjgkdpym2lial4lac1dhm9";
+      rev = "5c3871d89910";
+      sha256 = "04psf81l9fjcwascsys428v03fx4fi894h7fhrj2vvcz723q57k0";
     };
   }
 
@@ -1726,8 +1676,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/prometheus/common";
-      rev = "49fee292b27b";
-      sha256 = "01vcjzkxs34yyy402rsbxw3md7ia85ls9yzsxhgddcisa3mq23cj";
+      rev = "4724e9255275";
+      sha256 = "0pcx8hlnrxx5nnmpk786cn99rsgqk1jrd3c9f6fsx8qd8y5iwjy6";
     };
   }
 
@@ -1736,8 +1686,18 @@
     fetch = {
       type = "git";
       url = "https://github.com/prometheus/procfs";
-      rev = "a1dba9ce8bae";
-      sha256 = "1k2460bjzsm238sqx7wi42bym5bk7ybdr4qadk9szdbv65hh8vf6";
+      rev = "1dc9a6cbc91a";
+      sha256 = "1zlv1x30xp7z5c3vn5vp870v4bjim0zcidzc3mr2l3xhazc0svab";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/racksec/srslog";
+    fetch = {
+      type = "git";
+      url = "https://github.com/racksec/srslog";
+      rev = "a4725f04ec91";
+      sha256 = "1fg5nxj8ps62b3yrw5nqskrps1zqhr7sry86fz0zysds81al8pmi";
     };
   }
 
@@ -1786,8 +1746,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/sirupsen/logrus";
-      rev = "v1.2.0";
-      sha256 = "0r6334x2bls8ddznvzaldx4g88msjjns4mlks95rqrrg7h0ijigg";
+      rev = "v1.3.0";
+      sha256 = "0ib7k8cwxn53dyxd3af1g81z018n77n6q64pm4miznirf7c2c9gk";
     };
   }
 
@@ -1801,26 +1761,6 @@
     };
   }
 
-  {
-    goPackagePath = "github.com/smartystreets/assertions";
-    fetch = {
-      type = "git";
-      url = "https://github.com/smartystreets/assertions";
-      rev = "7c9eb446e3cf";
-      sha256 = "1dix6qgaj6kw38hicy3zs3lvacl1kn0n267b3xw0vvdkqf1v0395";
-    };
-  }
-
-  {
-    goPackagePath = "github.com/smartystreets/goconvey";
-    fetch = {
-      type = "git";
-      url = "https://github.com/smartystreets/goconvey";
-      rev = "ef6db91d284a";
-      sha256 = "16znlpsms8z2qc3airawyhzvrzcp70p9bx375i19bg489hgchxb7";
-    };
-  }
-
   {
     goPackagePath = "github.com/spf13/cobra";
     fetch = {
@@ -1866,8 +1806,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/stretchr/testify";
-      rev = "v1.2.2";
-      sha256 = "0dlszlshlxbmmfxj5hlwgv3r22x0y1af45gn1vd198nvvs3pnvfs";
+      rev = "v1.3.0";
+      sha256 = "0wjchp2c8xbgcbbq32w3kvblk6q6yn533g78nxl6iskq6y95lxsy";
     };
   }
 
@@ -1926,8 +1866,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/vito/houdini";
-      rev = "8dda540e3245";
-      sha256 = "0zlxk2ww97xi6yqcmqfhsmx3p9rdlcihs6nm3b6yaziphbskxhz7";
+      rev = "v1.1.1";
+      sha256 = "0z0v8zbzrfh7gq0qhiq8k5pp7mnmyfqbawzjg86r0bjpipiq0pq0";
     };
   }
 
@@ -1946,8 +1886,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/crypto";
-      rev = "3d3f9f413869";
-      sha256 = "0rbkcq48lkiw043sm8hciprqy2d77s4agpj6rwy2qgbqm8gvv3a6";
+      rev = "057139ce5d2b";
+      sha256 = "0h19cfxvcmv5x2q9m4v2hi9rrs4pz78rwijmq75c2xf9gga4w1d9";
     };
   }
 
@@ -1966,8 +1906,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/net";
-      rev = "e147a9138326";
-      sha256 = "0x23lz3p7lxhhaixaqir3ksv18xq1c5vb39l5rb38hl625rk8mmj";
+      rev = "d26f9f9a57f3";
+      sha256 = "0yr4y5laqxprfd0lq93c9c64i6h6hvwfg1cyx837h8b85088c51v";
     };
   }
 
@@ -1986,8 +1926,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sync";
-      rev = "42b317875d0f";
-      sha256 = "0mrjhk7al7yyh76x9flvxy4jm5jyqh2fxbxagpaazxn1xdgkaif3";
+      rev = "37e7f081c4d4";
+      sha256 = "1bb0mw6ckb1k7z8v3iil2qlqwfj408fvvp8m1cik2b46p7snyjhm";
     };
   }
 
@@ -1996,8 +1936,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sys";
-      rev = "66b7b1311ac8";
-      sha256 = "00ny4r2bbj6rz939iy9g699acqydq7rfi6r6awn25w9i2dld9m13";
+      rev = "a9d3bda3a223";
+      sha256 = "1w45zc13xrjzl19s1sx74r5mg3lf2z2nm13wygcdq5r5pyjlhdz9";
     };
   }
 
@@ -2061,16 +2001,6 @@
     };
   }
 
-  {
-    goPackagePath = "gopkg.in/airbrake/gobrake.v2";
-    fetch = {
-      type = "git";
-      url = "https://gopkg.in/airbrake/gobrake.v2";
-      rev = "v2.0.9";
-      sha256 = "1x06f7n7qlyzqgyz0sdfcidf3w4ldn6zs6qx2mhibggk2z4whcjw";
-    };
-  }
-
   {
     goPackagePath = "gopkg.in/asn1-ber.v1";
     fetch = {
@@ -2111,16 +2041,6 @@
     };
   }
 
-  {
-    goPackagePath = "gopkg.in/gemnasium/logrus-airbrake-hook.v2";
-    fetch = {
-      type = "git";
-      url = "https://gopkg.in/gemnasium/logrus-airbrake-hook.v2";
-      rev = "v2.1.2";
-      sha256 = "0sbg0dn6cysmf8f2bi209jwl4jnpiwp4rdghnxlzirw3c32ms5y5";
-    };
-  }
-
   {
     goPackagePath = "gopkg.in/inf.v0";
     fetch = {
