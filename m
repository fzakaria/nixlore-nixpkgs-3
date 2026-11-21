From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] umple: 1.38.0 -> 1.38.1
Date: Sat, 21 Nov 2026 12:32:57 +0000
Message-ID: <591265.patch.7c008e1bba9d@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/7c008e1bba9d4a5fbb33a14b6eba785b2b8442d4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umple/deps.json     | 127 ++++++++++++++--------------
 pkgs/by-name/um/umple/package.nix   |   4 +-
 pkgs/by-name/um/umple/versions.json |  10 +--
 3 files changed, 70 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/um/umple/deps.json b/pkgs/by-name/um/umple/deps.json
index 48914f283c94..72f4310e4633 100644
--- a/pkgs/by-name/um/umple/deps.json
+++ b/pkgs/by-name/um/umple/deps.json
@@ -242,8 +242,8 @@
   "com/google/guava/guava/maven-metadata": {
    "xml": {
     "groupId": "com.google.guava",
-    "lastUpdated": "20260929145258",
-    "release": "33.7.2-jre"
+    "lastUpdated": "20261102180748",
+    "release": "33.8.0-jre"
    }
   },
   "com/google/inject#guice-parent/3.0": {
@@ -282,10 +282,6 @@
    "jar": "sha256-HTFpZEVpdyBScJF1Q2kIKmZRvUl4G2AF3rlOVnU0Bvk=",
    "pom": "sha256-O5Wj083TqkuRqzJ921ob/gPYHic3lONqoUQEcdXXDl4="
   },
-  "net/java/dev/jna#jna-platform/5.19.1": {
-   "jar": "sha256-Ozhk9bRJ6cPCSxaGFSS2IrCGVj9E4M2DhMjvxaYFL4I=",
-   "pom": "sha256-PpYD9vDnpJyIN40qgryvU+M61n28kKjVon4JqXNvzlA="
-  },
   "net/java/dev/jna#jna/5.19.1": {
    "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
    "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
@@ -320,8 +316,8 @@
    "jar": "sha256-W4qj/X71SsaVqnPGv+opmpviz3Ry7WuKn6hN/QAL3LM=",
    "pom": "sha256-zYf3dhgsAKnai7KIbXx7rLvoMjJsKw4sQ3rrs7fvAVg="
   },
-  "org/eclipse/emf#org.eclipse.emf.common/2.46.0": {
-   "pom": "sha256-U6rB4sBnZmUqGhdyulYOLgyLRq+IeI/nFs+EPGWYfEQ="
+  "org/eclipse/emf#org.eclipse.emf.common/2.47.0": {
+   "pom": "sha256-BIIH5kw1TF55G0ETgnPMnLHMhujtXmQQbiEFi/N2tkg="
   },
   "org/eclipse/emf#org.eclipse.emf.ecore.xmi/2.16.0": {
    "jar": "sha256-2NoRRs2DZ19dVBf92R/Inyr0tD5KMBEGYTJplNxxF20=",
@@ -337,11 +333,14 @@
   "org/eclipse/emf#org.eclipse.emf.ecore/2.43.0": {
    "pom": "sha256-R/G5098697VmdK68y8Nh8Ec8zLRqFuGWVdRC30mbijE="
   },
+  "org/eclipse/emf#org.eclipse.emf.ecore/2.44.0": {
+   "pom": "sha256-1Egy48nhkKk6JPPf95Y0IEr3V3PlwP1EPil31kEt8gk="
+  },
   "org/eclipse/emf/org.eclipse.emf.common/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.emf",
-    "lastUpdated": "20260824110927",
-    "release": "2.46.0"
+    "lastUpdated": "20261125102834",
+    "release": "2.47.0"
    }
   },
   "org/eclipse/emf/org.eclipse.emf.ecore.xmi/maven-metadata": {
@@ -354,8 +353,8 @@
   "org/eclipse/emf/org.eclipse.emf.ecore/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.emf",
-    "lastUpdated": "20260824110920",
-    "release": "2.43.0"
+    "lastUpdated": "20261125102834",
+    "release": "2.44.0"
    }
   },
   "org/eclipse/jdt#org.eclipse.jdt.compiler.apt/1.3.1100": {
@@ -373,79 +372,79 @@
    "jar": "sha256-sf7D5ZoMCcXisipnc3pUFithF/FQA3iya+SQgWw0Q8I=",
    "pom": "sha256-IHpNbAWKRyIzp/n11ufbRdIG1szT9c6jTgQHuoQm0yU="
   },
-  "org/eclipse/platform#org.eclipse.core.commands/3.13.0": {
-   "jar": "sha256-/pFpeXk9Nk/NCnHBXD+oA9YKhWbP+MZLDu8EkYtbamU=",
-   "pom": "sha256-Mv1h/lRhKav3bVJ/ivcizXdFF4iyzcI6voPbc5HG9aQ="
+  "org/eclipse/platform#org.eclipse.core.commands/3.13.100": {
+   "jar": "sha256-AUJZiZdtzNVtNIsgfhEjmz2L9XL3t+8S29Kes5xAIF4=",
+   "pom": "sha256-UbLTRPSMQWA1XSHeejVTgZEryKvQGfAyQc9T/9EArhM="
   },
-  "org/eclipse/platform#org.eclipse.core.contenttype/3.9.900": {
-   "jar": "sha256-bFcTJ0BSO1xd4SXABBykPBYG2mVjIUwbrjmZ+iHq2JM=",
-   "pom": "sha256-goXTt4IuXnsI0hx186aPRihkSQPBY8Wrb1IQPGAWQTw="
+  "org/eclipse/platform#org.eclipse.core.contenttype/3.9.1000": {
+   "jar": "sha256-ugqnuMj3Xeye3JtBXGSXU8VsynidXNCTUg9IxMXZgJw=",
+   "pom": "sha256-UpEaafCzMxQc91SaQ70ov8AOz+VAqYXs6MyLGUH4jb0="
   },
-  "org/eclipse/platform#org.eclipse.core.expressions/3.9.700": {
-   "jar": "sha256-BqGCNq4YFlnh5UmdkS1o3lJ3IGhvH1HatjLT4pjjK3g=",
-   "pom": "sha256-jxhTRlEAyGL3ohT5/nDf5Noo9nYHvCveKybUY0Y3s7s="
+  "org/eclipse/platform#org.eclipse.core.expressions/3.9.800": {
+   "jar": "sha256-sa/RzFdGbkgCXYUsxiOx64rmusYdw6fBuozMApBiOdY=",
+   "pom": "sha256-R+sAZau8FRMeO64rNuigmPk4H0eZfRkyaDUN7nKGZ48="
   },
-  "org/eclipse/platform#org.eclipse.core.filesystem/1.11.500": {
-   "jar": "sha256-v5rVb2vuAESCm8u+CsW53yi7NUvrCkvfD+mkid7RLTY=",
-   "pom": "sha256-HClZ9jL0h3xwGo+Zq/Ii2rXJB7anSNR0dDwoR2NlTFk="
+  "org/eclipse/platform#org.eclipse.core.filesystem/1.12.0": {
+   "jar": "sha256-TbFAjsu5L4PVND7cTy91iNhr3cesDy7xZugey6tOeAg=",
+   "pom": "sha256-c8mf+KBBO25ZanYTExzXsw+usSnRB0FSIya5rK4nehQ="
   },
   "org/eclipse/platform#org.eclipse.core.jobs/3.15.900": {
    "jar": "sha256-lBs8X+66TsCpSaipT/ECg7JQWBP6c2yeY0XxRq4bfoo=",
    "pom": "sha256-FyB6RGOoIz9Zqf4Xs2c6Y2Mv2PBAVQpMpXENlfokP8k="
   },
-  "org/eclipse/platform#org.eclipse.core.resources/3.24.100": {
-   "jar": "sha256-lGhRz1kCzTsAKSAGOjCxaeVxAIi2wa190FvdO+T7//Q=",
-   "pom": "sha256-Om5EeUmV2Vhh9/75xD2C+F6CnoeX/ndpP4/rQuYkDyc="
+  "org/eclipse/platform#org.eclipse.core.resources/3.25.0": {
+   "jar": "sha256-vSVqdp6kQhbWvgTDv/sACZJqSUewzo3lxDXrZmqRqMA=",
+   "pom": "sha256-g7/Q6EhZvAgny/O0HwWbCu7JdHhRYAB/pFkqw14r14c="
   },
   "org/eclipse/platform#org.eclipse.core.runtime/3.19.0": {
    "pom": "sha256-5d9UsnVbbVg/aoJOpuRLwYBQKfaaF6M8GISSOPCCMnQ="
   },
-  "org/eclipse/platform#org.eclipse.core.runtime/3.35.0": {
-   "jar": "sha256-WwwnlOn+F4U2DeySDMgC8ziKDrcu4luJBUt5/z4vB8k=",
-   "pom": "sha256-uFzQ0uLeVxC+u/KLdtuEXnXHSMEYs6QBP5jSv/zDsOk="
+  "org/eclipse/platform#org.eclipse.core.runtime/3.35.100": {
+   "jar": "sha256-k2/atDJGk7pg/SOzmj+rhlt2qp5iHum+BwS4PMF/RsI=",
+   "pom": "sha256-pBvkeYwhQ4WgQ1N7q0hZgeLsOvkFyzj70PNBUNRKtA0="
   },
-  "org/eclipse/platform#org.eclipse.equinox.app/1.7.600": {
-   "jar": "sha256-/TUzmINRB2CPVUd5pukYkXJe+5Tg9XVZ0Ks86kthVsc=",
-   "pom": "sha256-cZhnUaan5uJyMJs6ZqySGUPplQlqXIgI1C6aDMJR1eg="
+  "org/eclipse/platform#org.eclipse.equinox.app/1.7.700": {
+   "jar": "sha256-hqgqusq8ioeEEbJqFzksp+NMbY0PANtJoZIQycH92ag=",
+   "pom": "sha256-Ay2lVW5/mcgj0X+GHVUq+fSxfEdfEKMjgKQUZalfEQE="
   },
   "org/eclipse/platform#org.eclipse.equinox.common/3.13.0": {
    "pom": "sha256-+3O5zurY3z4CrkYhA323gKKaURHCIDHszq+BXLmw35A="
   },
-  "org/eclipse/platform#org.eclipse.equinox.common/3.21.0": {
-   "jar": "sha256-JUXtJ9QI8ZiCaVcDCX5ZmL8lZSvQ2sdqjm0Tkewiirc=",
-   "pom": "sha256-ql/o4Q83bnCZ0b0E24UJnK6d8WoAO4uZhqwZ/SD+Jc8="
+  "org/eclipse/platform#org.eclipse.equinox.common/3.21.100": {
+   "jar": "sha256-KHSexk2snQ4g4Avsw9X52sy1Y3RVycVGqwe+MkAR74Q=",
+   "pom": "sha256-6wcPYjkMHDmJ9YvHAm5gm8uJYf6KT4Pokgz2r3PzaqE="
   },
-  "org/eclipse/platform#org.eclipse.equinox.preferences/3.12.100": {
-   "jar": "sha256-/QToGiirMra7BzKG6yk8RLdgF2/PHjXvFWFNYt+CD4Y=",
-   "pom": "sha256-IYxiWoWw5QQU6dGRKFYUtrL+qf9/0TITKm4PkyQzMZY="
+  "org/eclipse/platform#org.eclipse.equinox.preferences/3.12.200": {
+   "jar": "sha256-OQQgQKFMm7gyiEyNh2TCUI/oscXoV1bQamiwVTlWbmc=",
+   "pom": "sha256-7o/BnVbU87mYBbatd+uYTJki3M13wXquscvNlyTEU7Q="
   },
-  "org/eclipse/platform#org.eclipse.equinox.registry/3.12.600": {
-   "jar": "sha256-T4zXJoFEa1mDkKjCTum5mW9uTF+r7QIrUL0m9vWgv2w=",
-   "pom": "sha256-Kwg3b6gZu5Q3vHDKJM6w8NtE3gE/63F9vmmaKU+2MSc="
+  "org/eclipse/platform#org.eclipse.equinox.registry/3.12.700": {
+   "jar": "sha256-gITFUY1/leVSVMAUXm2oqkBxBgu66r5WhD2/AWFdvHA=",
+   "pom": "sha256-6ww1rMUVleZg9zKHNbyFsVu6fpLi8gYtGPSdAnRYjwE="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.23.100": {
    "pom": "sha256-gph5O0PkohKzeJ6c/dpZEqEGTCkPTgr4pUrLSNB5TuQ="
   },
-  "org/eclipse/platform#org.eclipse.osgi/3.24.300": {
-   "jar": "sha256-SncKpKeN9lOvhxBzyLTd1WiEiV9fxx0QxAtCiax8i58=",
-   "pom": "sha256-1veLGCOq+Buu5rHOTqA+7KYUwfVMxe5gkiRm6sX9VaA="
+  "org/eclipse/platform#org.eclipse.osgi/3.25.0": {
+   "jar": "sha256-/mb9Cwcb68fhoSK+Vx7Y7N43PSlm+mseFhqJmzx6BU0=",
+   "pom": "sha256-Q+vqPTt6Je2T9FgajqyhQt6ixEKOjMtMRfjQKiJoyFo="
   },
-  "org/eclipse/platform#org.eclipse.text/3.14.800": {
-   "jar": "sha256-FIFMHxpzf94KLVbEei8Cz0yMXe50h1bEdj5nTK4hQlA=",
-   "pom": "sha256-XUG8QBmthbh+kDS6D/MJbHtmhWoOz2TGGaXQvhxwaCQ="
+  "org/eclipse/platform#org.eclipse.text/3.14.900": {
+   "jar": "sha256-DKO1UshnYZKFuK42x9791sDwE+aSZD1DP9EReW2lXxk=",
+   "pom": "sha256-nTRLrAIxFgYMskSDEd7tlcPOYh1TVsyjCxOJ508Ggfs="
   },
   "org/eclipse/platform/org.eclipse.core.contenttype/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20260907074542",
-    "release": "3.9.900"
+    "lastUpdated": "20261207054912",
+    "release": "3.9.1000"
    }
   },
   "org/eclipse/platform/org.eclipse.core.filesystem/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20260907074538",
-    "release": "1.11.500"
+    "lastUpdated": "20261207054912",
+    "release": "1.12.0"
    }
   },
   "org/eclipse/platform/org.eclipse.core.jobs/maven-metadata": {
@@ -458,43 +457,43 @@
   "org/eclipse/platform/org.eclipse.core.resources/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20260907074546",
-    "release": "3.24.100"
+    "lastUpdated": "20261207054914",
+    "release": "3.25.0"
    }
   },
   "org/eclipse/platform/org.eclipse.equinox.app/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20260309141957",
-    "release": "1.7.600"
+    "lastUpdated": "20261207054914",
+    "release": "1.7.700"
    }
   },
   "org/eclipse/platform/org.eclipse.equinox.preferences/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20251208072801",
-    "release": "3.12.100"
+    "lastUpdated": "20261207054914",
+    "release": "3.12.200"
    }
   },
   "org/eclipse/platform/org.eclipse.equinox.registry/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20251208072814",
-    "release": "3.12.600"
+    "lastUpdated": "20261207054914",
+    "release": "3.12.700"
    }
   },
   "org/eclipse/platform/org.eclipse.osgi/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20260907074558",
-    "release": "3.24.300"
+    "lastUpdated": "20261207054918",
+    "release": "3.25.0"
    }
   },
   "org/eclipse/platform/org.eclipse.text/maven-metadata": {
    "xml": {
     "groupId": "org.eclipse.platform",
-    "lastUpdated": "20260907074617",
-    "release": "3.14.800"
+    "lastUpdated": "20261207054916",
+    "release": "3.14.900"
    }
   },
   "org/eclipse/xtend#org.eclipse.xtend.core/2.26.0.M1": {
diff --git a/pkgs/by-name/um/umple/package.nix b/pkgs/by-name/um/umple/package.nix
index 97801773ebf6..3927394dd3e6 100644
--- a/pkgs/by-name/um/umple/package.nix
+++ b/pkgs/by-name/um/umple/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "umple";
-  version = "1.38.0";
+  version = "1.38.1";
 
   src = fetchFromGitHub {
     owner = "umple";
     repo = "umple";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MLxshoyzXYgbBIoeGiaJE2RVjRR9cvfSWV4ZKSij7kg=";
+    hash = "sha256-YBoNmRnzciNkM9ZzT4kNE83Q2z0S0H6nn2bF2NVVkRA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/um/umple/versions.json b/pkgs/by-name/um/umple/versions.json
index 86fd6247ecdf..529b39d22963 100644
--- a/pkgs/by-name/um/umple/versions.json
+++ b/pkgs/by-name/um/umple/versions.json
@@ -1,11 +1,11 @@
 {
   "umple": {
-    "longVersion": "1.38.0.8919.17b7f22fe",
-    "revision": "17b7f22fe",
-    "commitCount": 8919
+    "longVersion": "1.38.1.9145.3c44ad381",
+    "revision": "3c44ad381",
+    "commitCount": 9145
   },
   "umpleJar": {
-    "url": "https://github.com/umple/umple/releases/download/v1.38.0/umple-1.38.0.8918.bda708970.jar",
-    "hash": "sha256-ZKTIe/g8ipd/foRRGkAGc1kNm2SLTghWfhqG8PlEWY4="
+    "url": "https://github.com/umple/umple/releases/download/v1.38.1/umple-1.38.1.9144.b5290eeda.jar",
+    "hash": "sha256-mh4yCqLNsIEOrcAXFlZJR+u5sEZY0xQ/y5LZYuv8rEU="
   }
 }
