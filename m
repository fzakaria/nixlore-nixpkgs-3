From: "Rohan Datar" <me@rohandatar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkl: 0.32.2 -> 0.33.2
Date: Tue, 17 Nov 2026 06:34:23 +0000
Message-ID: <589352.patch.80e25ecde89e@nixpkgs.nixlore.dev>
In-Reply-To: <589352@nixpkgs.nixlore.dev>
References: <589352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589352/commits/80e25ecde89eec97c889ff424ae97a4a75a9a2d7
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117063423.mNuA7TFimq28iCQZMoK1pP3h2Rba1m-xipBEtwAqsEo@z>

Changelog: https://pkl-lang.org/main/current/release-notes/changelog.html#release-0.33.2
Assisted-by: Albedo (gpt-6.1-sol)
---
 doc/release-notes/rl-2705.section.md   |   5 +
 pkgs/by-name/pk/pkl/deps.json          | 773 +++++++++++++------------
 pkgs/by-name/pk/pkl/package.nix        |  13 +-
 pkgs/by-name/pk/pkl/update-deps.gradle |  24 +
 4 files changed, 457 insertions(+), 358 deletions(-)
 create mode 100644 pkgs/by-name/pk/pkl/update-deps.gradle

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 61a739ef5236..23026c6f6767 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -17,6 +17,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `pkl` has been updated to 0.33.2, which introduces breaking language and standard library changes.
+  These include stricter `Class<T>` and `Uri` validation, changes to `pkl:ref`, and mandatory implementation of abstract methods in non-abstract subclasses.
+  See the [upstream release notes](https://pkl-lang.org/main/current/release-notes/0.33.html#breaking-changes) for migration details.
+  The [0.33.2 update](https://pkl-lang.org/main/current/release-notes/changelog.html#release-0.33.2) also changes reflected module URIs to percent-encode non-ASCII characters.
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
diff --git a/pkgs/by-name/pk/pkl/deps.json b/pkgs/by-name/pk/pkl/deps.json
index cfa6665c926f..327419f4a64e 100644
--- a/pkgs/by-name/pk/pkl/deps.json
+++ b/pkgs/by-name/pk/pkl/deps.json
@@ -1,7 +1,21 @@
 {
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
+ "https://github.com": {
+  "madler/zlib/archive/refs/tags/v1.2.13": {
+   "tar.gz": "sha256-FSWVKgpWdYF5JhOpcjMz1/jMILh6gfkg+4vH4/IlFCg="
+  },
+  "openjdk/jdk25u/archive/refs/tags/jdk-25.0.4-ga": {
+   "tar.gz": "sha256-hZNPRev94AJKduPc6GIYI2w3Emh2ib8A8kxVmsHtDmo="
+  },
+  "oracle/graal/archive/refs/tags/vm-25.2.4": {
+   "tar.gz": "sha256-LyJqef3dEZdJ4VxC2uv96NumUwJAzcypp7n+k8TMpaU="
+  }
+ },
  "https://plugins.gradle.org/m2": {
+  "com/google/protobuf#com.google.protobuf.gradle.plugin/0.10.0": {
+   "pom": "sha256-uOyRzrHqIMBUC7oI9lTRsOgqLL5X8PvyyA9qnf1TEmM="
+  },
   "gradle/plugin/org/gradle/crypto#checksum/1.4.0": {
    "jar": "sha256-GZuCZMulLIpIqibHExIveIFOPB6AGmrwsgoaUdXFsJQ=",
    "pom": "sha256-9JIlgzqyRZYjC9qx+OQyOJFVNx9h7MBLiRUbL/AydBk="
@@ -10,14 +24,6 @@
    "jar": "sha256-unoFHkwVHP4dSoxGCjIA1YemlwwI/yuEMjPa4Sh7FXY=",
    "pom": "sha256-O90zL1i+vYUg2G28JYoh8yLlm1FAcH9xFVxk43qbtOo="
   },
-  "io/github/gradle-nexus#publish-plugin/2.0.0": {
-   "jar": "sha256-lCwaFtFh9kYxkBtOLa1UHS/L/lHPAyOVXavgLiqe8qo=",
-   "module": "sha256-4T/01uEPKDtihxA8mC8Ha9YZ4qRh+znBbUTR0V1x6Pc=",
-   "pom": "sha256-V4e4+lvBAqYRbTWnztW7vPEZ/XJgQxs3kXPuNQU5rQk="
-  },
-  "io/github/gradle-nexus/publish-plugin#io.github.gradle-nexus.publish-plugin.gradle.plugin/2.0.0": {
-   "pom": "sha256-oymrlfS/3VyJEIPK06uzB0H9xroLspsRUqgP4KadYu8="
-  },
   "me/champeau/jmh#jmh-gradle-plugin/0.7.3": {
    "jar": "sha256-1wl+YZVB2Q4KlwsqaFc+Iq0B0pme5TZdVtWYMHZb+Y8=",
    "module": "sha256-NIfRq6JP4K9SfG1feLXw6P1k/ph4cItGDmYA45pHvEM=",
@@ -77,20 +83,20 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.7.0": {
+  "com/diffplug/spotless#spotless-lib-extra/4.8.0": {
    "jar": "sha256-vciax56nfFUzRzZDf6MuhsUW1aCbayIXgORXl2Pe6mw=",
-   "module": "sha256-AFuJ+A/N+YczpVVnUO23+fLPkMBMHMu7+A5RML0W478=",
-   "pom": "sha256-laJic+i5Lo37eI16VItXUsmhRLDZAzJnSwCmv1R+0zE="
+   "module": "sha256-fsJucDAxGawridZllXRA1d9cZ2/jMz8Vktc/lJodN10=",
+   "pom": "sha256-acayk+D14uHw0OiAyNZme8vsJ/Mudtw3+PFKaTw4Zis="
   },
-  "com/diffplug/spotless#spotless-lib/4.7.0": {
-   "jar": "sha256-jF4uWKFEj1pjFvAb7cnQ9N3aOOiEwFYyTn28RDMVRns=",
-   "module": "sha256-49pdAIRCM2IzAulHWNjzEJE8/fmDXiFmEcG/Rhj0ECo=",
-   "pom": "sha256-ngcUx2+Ybr5vFPHHoAMfw94G0IHv6ml7JHSe/hHGTBc="
+  "com/diffplug/spotless#spotless-lib/4.8.0": {
+   "jar": "sha256-/qJP2CUPcEnc+D6cU33KcNTu3fJ/ZWLMBbc5RdVYahU=",
+   "module": "sha256-x5qeZYQK3GICHDbY3j03FCXYZL+TSkWfzxQGxBBBSvc=",
+   "pom": "sha256-g1NaMOkgleCBTo4Y9mGvsc7Q7O/Mk+sI8iLXhiWBhYo="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.7.0": {
-   "jar": "sha256-t2RIUI5I74DVOsiaEDicHfyecL7tgSHNaFVfpsuzLtM=",
-   "module": "sha256-cYKaVUWLRCHqEM18dHuYJVHrhJpNOwL3GkYEidxizA8=",
-   "pom": "sha256-fvGO4r+vYaYWhp3Ifyiyw7roBGXfkbcWhPZheHU2kMI="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.8.0": {
+   "jar": "sha256-4/v5wKvEIhru9DiGAA42oyMIvSNL9ntejx7B84MfVwc=",
+   "module": "sha256-NUNvS9pmAuS19I0Fer3fwb8+HY2kqJwdX8akTskkZcM=",
+   "pom": "sha256-oqjiUXekuEq40FutW8x6s8dbgWyibr2HC2jl+SMaJMY="
   },
   "com/ethlo/time#itu/1.14.0": {
    "jar": "sha256-XPQKsMx3goqyuHWx8+zXHIKV13IZM0dqvC4I/dzqFko=",
@@ -105,6 +111,9 @@
   "com/fasterxml#oss-parent/68": {
    "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
+  "com/fasterxml#oss-parent/69": {
+   "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
+  },
   "com/fasterxml#oss-parent/70": {
    "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
   },
@@ -117,8 +126,8 @@
   "com/fasterxml/jackson#jackson-bom/2.18.3": {
    "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.1": {
-   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  "com/fasterxml/jackson#jackson-bom/2.19.2": {
+   "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
   "com/fasterxml/jackson#jackson-bom/2.20.1": {
    "pom": "sha256-DGRn7UyMc5JSTOcDymzj7YhZbuw5DxOwwmTy+WEwilQ="
@@ -129,8 +138,8 @@
   "com/fasterxml/jackson#jackson-parent/2.18.1": {
    "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.2": {
-   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
+  "com/fasterxml/jackson#jackson-parent/2.19.3": {
+   "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
   "com/fasterxml/jackson#jackson-parent/2.20": {
    "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
@@ -283,6 +292,9 @@
    "jar": "sha256-YauCQ5zvNzQ7FPUxVMRhYZN1NzpWuTOOiVcJ+1Tghkw=",
    "pom": "sha256-7ZcfAJNU5owJQUyWT74aLIXCyLvUYBIrdJenuMXU84g="
   },
+  "com/google#google/5": {
+   "pom": "sha256-4J00XnPKP7yn8+BfMN63Tp053Wt5qT/ujFEfI0F7aCg="
+  },
   "com/google/auto#auto-common/1.2.2": {
    "jar": "sha256-9Qsc6KQfrTGoqBnAUvj/o2LqCj2+nvj3x9yaNtRzilk=",
    "pom": "sha256-A6mS+6T8+7z3ekYJgRgWMARuW64JZzpIGTxuD3YSceo="
@@ -326,10 +338,6 @@
    "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
    "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
   },
-  "com/google/errorprone#error_prone_annotations/2.36.0": {
-   "jar": "sha256-d0QOJwsLyaJJkDxaB2w2pyLEiGyk9CZ18pA6HFPtYaU=",
-   "pom": "sha256-15z9N8hfdta3VMdQHuHchEe3smQsI4LXeCUhZr0zHpw="
-  },
   "com/google/errorprone#error_prone_annotations/2.41.0": {
    "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
    "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
@@ -353,9 +361,6 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "com/google/errorprone#error_prone_parent/2.36.0": {
-   "pom": "sha256-Okz8imvtYetI6Wl5b8MeoNJwtj5nBZmUamGIOttwlNw="
-  },
   "com/google/errorprone#error_prone_parent/2.41.0": {
    "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
   },
@@ -372,6 +377,10 @@
    "jar": "sha256-sqUuNj1R3Yazs40ajdUVOFQbQv8QSHaWhGgcZ2VQ8EM=",
    "pom": "sha256-LXw5Gv+5MNYmPTsYoTmlMLubuvNnIRATrrL4BtEG1hw="
   },
+  "com/google/gradle#osdetector-gradle-plugin/1.7.3": {
+   "jar": "sha256-a0aS+ROiGx+2Axae54uo8+SrKvnXYq+cqIt5EmwcCtE=",
+   "pom": "sha256-hGDJUBJ8o1mHZhYeOLT/jWO01p+4MQoW4As1E1ABDBE="
+  },
   "com/google/guava#failureaccess/1.0.1": {
    "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
    "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
@@ -400,7 +409,6 @@
    "pom": "sha256-K+VmkgwhxgxcyvKCeGfK/3ZmRuIRO3/MPunCSkCy85Y="
   },
   "com/google/guava#guava/33.4.8-jre": {
-   "jar": "sha256-89f1f2f9Yi9NRo391pKzpeOQkkbCgBesMmNAXw/mF+0=",
    "module": "sha256-WKM1cwMGmiGTDnuf6bhk3ov7i9RgdDPb5IJjRZYgz/w=",
    "pom": "sha256-BDZdS27yLIz5NJ/mKAafw+gaLIODUUAu9OlfnnV77rw="
   },
@@ -417,10 +425,6 @@
    "jar": "sha256-Ia8wySJnvWEiwOC00gzMtmQaN+r5VsZUDsRx1YTmSns=",
    "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
   },
-  "com/google/j2objc#j2objc-annotations/3.0.0": {
-   "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
-   "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
-  },
   "com/google/j2objc#j2objc-annotations/3.1": {
    "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
    "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
@@ -435,13 +439,42 @@
   "com/google/protobuf#protobuf-bom/4.33.2": {
    "pom": "sha256-bKXx5DgMUyPLEDsDTt8RYMn7tnau3l2ZifTe8XLHxNg="
   },
+  "com/google/protobuf#protobuf-bom/4.35.1": {
+   "pom": "sha256-CO7Fa9FhG0DEcfS2FG0KZ7wVSzW1XgAU6HKg0rdDc9U="
+  },
+  "com/google/protobuf#protobuf-gradle-plugin/0.10.0": {
+   "jar": "sha256-QhN92PXZUggB6eVAWLa9ZeSjOiM7q7PyQcxIz3OHDyc=",
+   "pom": "sha256-eXblGp381DjApRGWcEj1n5xLCgr35LX3sDV5uJEWz1w="
+  },
   "com/google/protobuf#protobuf-java/4.33.2": {
    "jar": "sha256-xbWCqhJ/tixfwwdzKdUi37eTC06aYlwIdgtoGyulqrc=",
    "pom": "sha256-GnLGjsB6XAN3R0sZl6NjrYNHpfIGuHHbQLOIt/LngZY="
   },
+  "com/google/protobuf#protobuf-java/4.35.1": {
+   "jar": "sha256-pDRboqoAmRL/b5BGf+otEEYFJWtyxQhA118TJWY4pHI=",
+   "pom": "sha256-W/G5f/P5p1TjRhmziOM8JGJBmFSPv7Yu2Asypb9m62c="
+  },
   "com/google/protobuf#protobuf-parent/4.33.2": {
    "pom": "sha256-yMIhEseGDm7dx+ywHOkXb8u0BJ7aWwomvj1LufvYAhE="
   },
+  "com/google/protobuf#protobuf-parent/4.35.1": {
+   "pom": "sha256-u72BnBMG4ie3ZvTwIx9tXZGGcxVOfWzu0Gu7rKQVwVs="
+  },
+  "com/google/protobuf#protoc/4.35.1": {
+   "pom": "sha256-fTwy87oBNFvxEcnPFtae/9LPAiUVKGlrnwHI1aXNyno="
+  },
+  "com/google/protobuf/protoc/4.35.1/protoc-4.35.1-linux-aarch_64": {
+   "exe": "sha256-YIVGNn3WRQXzpnbzD/+1RpQcgzqqsK4QAsYVgngH1U0="
+  },
+  "com/google/protobuf/protoc/4.35.1/protoc-4.35.1-linux-x86_64": {
+   "exe": "sha256-0sZcPqXutZQn9oTtPgoM1Fg4YSL8nxuY3pRqckK1PTE="
+  },
+  "com/google/protobuf/protoc/4.35.1/protoc-4.35.1-osx-aarch_64": {
+   "exe": "sha256-2BxtkkD3640Y1BxqvJzWyniW43DHtXWt/PL6HWAHJ94="
+  },
+  "com/google/protobuf/protoc/4.35.1/protoc-4.35.1-osx-x86_64": {
+   "exe": "sha256-jdyBN0uw/WqnqoZ3PNNeIyG2mETa1ldMb6yAhTg5NxY="
+  },
   "com/googlecode/concurrent-trees#concurrent-trees/2.6.1": {
    "jar": "sha256-BONySYTipcv1VgbPo3KlvT08XSohUzpwBOPN5Tl2H6U=",
    "pom": "sha256-Q8K5sULnBV0fKlgn8QlEkl0idH2XVrMlDAeqtHU4qXE="
@@ -450,13 +483,13 @@
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
-  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.4.2": {
-   "pom": "sha256-xeVASrUAnkLi6EiGHO1La2vPMFR2QoHiDaNzyfry9S8="
+  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.5.1": {
+   "pom": "sha256-Mi1vdR/j/QgX4xsZnQzx3MbwOZvJ1IfE7ad+/4kGqac="
   },
-  "com/gradleup/shadow#shadow-gradle-plugin/9.4.2": {
-   "jar": "sha256-QiPAjWXkx+HxILSpbnMZ34/j36ZV3fJmH2C7VtrPkaw=",
-   "module": "sha256-QLLd0qhM9ov7ur/ED8XLlNQvDTzrglMb8/eQ/xdeu9A=",
-   "pom": "sha256-TPRHwc6WyuND5uDnRPnOnD5jz+e9GQ9j/qbSdPFeKrU="
+  "com/gradleup/shadow#shadow-gradle-plugin/9.5.1": {
+   "jar": "sha256-6Qv/4KUXI4nhG/Js1Zy1AFyBGJIo9QA5UL/jQ0VPMmE=",
+   "module": "sha256-64DurOvM0TfqSwoYSZB/rmDtt6rkAuZ2pN0zynsIbJk=",
+   "pom": "sha256-/t6danx5fZsl5xwVwj0DkDVrUwlqMM1CclE0MHs6LWM="
   },
   "com/ibm/icu#icu4j-root/75.1": {
    "pom": "sha256-J+pmH2aKb+FPpHFtJteuS6lMtnIyxtuNAO9KwDQE8Io="
@@ -474,9 +507,9 @@
    "jar": "sha256-4Li663j9G6AnRU7jl02KAvVER+qlENMFKCCn0hYNmuQ=",
    "pom": "sha256-E+TTJ9RfM5jr+A9HfiRw62rCY/Qj0okCO7sq1eacJ4w="
   },
-  "com/palantir/javapoet#javapoet/0.16.0": {
-   "jar": "sha256-vEtqFqBqmOz/ylTiEW8rxGu1MHkjZYfPRuWg3RdBmfI=",
-   "pom": "sha256-G8Syms5srqBP9jOpVjJ70VNcC5YokpxhcLPXjg6dmVA="
+  "com/palantir/javapoet#javapoet/0.17.0": {
+   "jar": "sha256-g6rmv9myOjelkyhpOnu8CKSZE3aaWdYlvE5BVL2DoYQ=",
+   "pom": "sha256-3aOzvB3dEvnaVblrODWbER1CbmOhxfDMkLVlxwqAy8A="
   },
   "com/squareup#kotlinpoet/1.6.0": {
    "jar": "sha256-gIXrTIsezk8yJZsi8mv4gLxHt09UjikBCwFGqms48ks=",
@@ -521,9 +554,9 @@
    "jar": "sha256-gkJokZtLYvn0DwjFQ4HeWZOwePWGZ+My0XNIrgGdcrk=",
    "pom": "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA="
   },
-  "commons-io#commons-io/2.21.0": {
-   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
-   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
+  "commons-io#commons-io/2.22.0": {
+   "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
+   "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
   },
   "commons-logging#commons-logging/1.2": {
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
@@ -575,6 +608,10 @@
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
   },
+  "kr/motd/maven#os-maven-plugin/1.7.1": {
+   "jar": "sha256-9Hru+Ggh5SsrGHWJeL0EXwPXIikuMudHCCEixiKJUuA=",
+   "pom": "sha256-S3WABEIrljPdMY8p54Tx0YC9ilkgzVCvGTCGH21qVHY="
+  },
   "net/bytebuddy#byte-buddy-parent/1.18.3": {
    "pom": "sha256-kOpTFzFQjup1/5KVFBxQjX+aU9GgX0W4D49JmVIUJu8="
   },
@@ -585,10 +622,18 @@
   "net/java#jvnet-parent/5": {
    "pom": "sha256-GvaZ+Nndq2f5oNIC+9eRXrA2Klpt/V/8VMr6NGXJywo="
   },
+  "net/java/dev/jna#jna-platform/5.19.1": {
+   "jar": "sha256-Ozhk9bRJ6cPCSxaGFSS2IrCGVj9E4M2DhMjvxaYFL4I=",
+   "pom": "sha256-PpYD9vDnpJyIN40qgryvU+M61n28kKjVon4JqXNvzlA="
+  },
   "net/java/dev/jna#jna/5.14.0": {
    "jar": "sha256-NO0eHyf6iWvKUNvE6ZzzcylnzsOHp6DV40hsCWc/6MY=",
    "pom": "sha256-4E4llRUB3yWtx7Hc22xTNzyUiXuE0+FJISknY+4Hrj0="
   },
+  "net/java/dev/jna#jna/5.19.1": {
+   "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
+   "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
+  },
   "net/javacrumbs/json-unit#json-unit-core/2.40.1": {
    "jar": "sha256-rbfoK/91XIqQw7dBIibzpy7UqLvbDNs3JrRpBQNgUdw=",
    "pom": "sha256-fQRVja+97tYnCxaDBh2k+nj76qhlAgQ9IeRldagofhE="
@@ -612,9 +657,9 @@
    "jar": "sha256-wW6MiyS/b6Fl4B7KaSiMtkNf2TW4s19WeFjFl8yLyrQ=",
    "pom": "sha256-t/yqK4yQwOrPBGivdO71cu/ehElg1JeTwyXFXgYE3Mk="
   },
-  "nu/validator#validator/26.6.24": {
-   "jar": "sha256-z3bPal9Jiwp0Gkb9RIiuSBVgi9Z0+xrUy+uB4x1xsU4=",
-   "pom": "sha256-Mqc9wnw/yr6itcRIopom+JUUaSdZ3g97xebVjJcOIzU="
+  "nu/validator#validator/26.7.3": {
+   "jar": "sha256-LxQn6AGLGnKINBlyrSprwmRCAtPpFH669WieciYj8Oo=",
+   "pom": "sha256-hAJIvAKBdz0TR1RkiWdFhm9GUhjrR2D11dNJ5Qi3gOg="
   },
   "org/apache#apache/13": {
    "pom": "sha256-/1E9sDYf1BI3vvR4SWi8FarkeNTsCpSW+BEHLMrzhB0="
@@ -646,16 +691,16 @@
   "org/apache#apache/37": {
    "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
-  "org/apache/ant#ant-launcher/1.10.15": {
-   "jar": "sha256-XIVRmQMHoDIzbZjdrtVJo5ponwfU1Ma5UGAb8is9ahs=",
-   "pom": "sha256-ea+EKil53F/gAivAc8SYgQ7q2DvGKD7t803E3+MNrJU="
+  "org/apache/ant#ant-launcher/1.10.17": {
+   "jar": "sha256-9uPeBtwOo5ZjgATxoAP1X9vSDD58z7m3pST0n9CuhWg=",
+   "pom": "sha256-9AC2o10TvZ5x6sSDWfHZH799QMhtnHduwxZ/cQh5Xs0="
   },
-  "org/apache/ant#ant-parent/1.10.15": {
-   "pom": "sha256-SYhPGHPFEHzCN/QoXER3R5uwgEvwc3OUgBsI114rvrA="
+  "org/apache/ant#ant-parent/1.10.17": {
+   "pom": "sha256-mp73BzK+4Ro0oIZDqmlGPRwlhlhAHXJ5pU9zrQoVqeQ="
   },
-  "org/apache/ant#ant/1.10.15": {
-   "jar": "sha256-djrNpKaViMnqiBepUoUf8ML8S/+h0IHCVl3EB/KdV5Q=",
-   "pom": "sha256-R4DmHoeBbu4fIdGE7Jl7Zfk9tfS5BCwXitsp4j50JdY="
+  "org/apache/ant#ant/1.10.17": {
+   "jar": "sha256-i+aS4Cg39BpHo9Ic3mZVeSFC/fQv4jvLFtcSnK2bIoQ=",
+   "pom": "sha256-Y6briOLg/NdpZ6rn5vWBGwLz+cUtltt2a2tJBXaPxis="
   },
   "org/apache/commons#commons-lang3/3.14.0": {
    "jar": "sha256-e5a/PuaJSau1vEZVWawnDgVRWW+jRSP934kOxBjd4Tw=",
@@ -689,9 +734,6 @@
   "org/apache/commons#commons-parent/84": {
    "pom": "sha256-kjn7lxAdsnBw5Jg9ENM6DpHPZ2ytkb9TgVQiw1Ye+bE="
   },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
-  },
   "org/apache/commons#commons-parent/98": {
    "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
   },
@@ -738,24 +780,24 @@
    "jar": "sha256-sNikyKtPuLGIjQCVgicDsObUeTxBlVAgPanmkZYWHeQ=",
    "pom": "sha256-HirO8yILKb4QrgmXKLFYsY2UP5Ghk8xFAbtC+SnB6Io="
   },
-  "org/apache/logging/log4j#log4j-api/2.25.3": {
-   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
-   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
-   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
+  "org/apache/logging/log4j#log4j-api/2.26.1": {
+   "jar": "sha256-8YEKRwTMzgGdArugKdwCpPKsDJl/ZHtGXn1AnBkn+CI=",
+   "module": "sha256-Xtk/b7UzS/fuUpQ9GmVLw6Hz8Qdlri/Uu9OHMzvmZ4o=",
+   "pom": "sha256-yKuGj5xTIjO9EvMRzqkKP23mXqB6eqRww+K7+Dtcefs="
   },
-  "org/apache/logging/log4j#log4j-bom/2.25.3": {
-   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  "org/apache/logging/log4j#log4j-bom/2.26.1": {
+   "pom": "sha256-RBWtGJ3QTbVJWKQ+I7N8w5eh7e6eiIIUuL1H++gZBy4="
   },
-  "org/apache/logging/log4j#log4j-core/2.25.3": {
-   "jar": "sha256-Nit/y2W3OqRsxLxTq/TrIW9ESoO10aA3y2/f/wrp8Pk=",
-   "module": "sha256-ChRnoKtPxLJSc7VVHGCL15UguZ/SgRGgM9M4jwJVYwA=",
-   "pom": "sha256-ysGDRqDJErAmrVF/SE78POgyZ/LPambKhGmRL/GYaw0="
+  "org/apache/logging/log4j#log4j-core/2.26.1": {
+   "jar": "sha256-LsjDv1ptfIm+hiARai/Jc/fdoa0CYa05PE1HJu39Pcs=",
+   "module": "sha256-A7/Yrb4wasRgAeyd5mj45dJPZlnyEvxk5iobZypaL2o=",
+   "pom": "sha256-Gj/ZpEZ8OrmxJ+cUG+8Sm2JCj+Ey9/klw69/Uk3XqLU="
   },
   "org/apache/logging/log4j#log4j/2.17.1": {
    "pom": "sha256-lnq8AkRDqcsJaTVVmvXprW8P9hN1+Esn1EDS+nCAawk="
   },
-  "org/apache/logging/log4j#log4j/2.25.3": {
-   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
+  "org/apache/logging/log4j#log4j/2.26.1": {
+   "pom": "sha256-6kcFcl/ZS/XevikR1Op68giYYD9oNU5kskYaDySeRF0="
   },
   "org/apache/maven#maven-api-annotations/4.0.0-rc-5": {
    "jar": "sha256-H3MlwBoKxaUgbK/wn6OIUgxlBdq4UBePRS0saq09PIM=",
@@ -790,35 +832,21 @@
    "jar": "sha256-xKRFQmw8KGFmaGO4QsxOx7uxxCJv79NwttL+g9bE/w8=",
    "pom": "sha256-laENz7O6mq1NC16cUjqNWDN3vuXs1Lo34Z5Vo0Zn8Hk="
   },
-  "org/bouncycastle#bcpg-jdk18on/1.80": {
-   "jar": "sha256-N5mg1TURuGB4CvQ8RK6OBRmvq7JjGVr0AXT0YxLNWL0=",
-   "pom": "sha256-B6JGwq2vtih4OhroSsGNTfQCXfBq42NN/pOHq5T56nQ="
-  },
-  "org/bouncycastle#bcpkix-jdk18on/1.80": {
-   "jar": "sha256-T0umqSYX6hncGD8PpdtJLu5Cb93ioKLWyUd3/9GvZBM=",
-   "pom": "sha256-pKEiETRntyjhjyb7DP1X8LGg18SlO4Zxis5wv4uG7Uc="
+  "org/bouncycastle#bcpg-jdk18on/1.84": {
+   "jar": "sha256-wOYwOg11iQQPQAlQ7O6HoUuBMS6E7RXlOQ67DEVm3as=",
+   "pom": "sha256-JCtTnGIwc2CGYUD9b3KOt7ARqFStRf9DZ9yDUtOhnjA="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.80.2": {
-   "jar": "sha256-szIn8H3OJk2vGqwueY7xCaSQHzGr7axTY1dG3ZNnnTs=",
-   "pom": "sha256-EqUFpxejvHZH99jt6ndzLJxty1PE32Kju1i3pUIooo8="
+  "org/bouncycastle#bcpkix-jdk18on/1.84": {
+   "jar": "sha256-yH8W7Z5exhvJQVHp82RqxE5QzUSBIc6ENn+kt+x+wbs=",
+   "pom": "sha256-wSge1er48+QFVX56UgXLbzzfdT+E3psagVx16965mSo="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.80.2": {
-   "jar": "sha256-vHjTLX/7FB7ifk+3ffBCWdhCyJnn6Or5EvmQ1yU707Q=",
-   "pom": "sha256-Joi+GvSZ1SUJYRTML1HHp6TKI8PScxe3HhjByWvsA9E="
+  "org/bouncycastle#bcprov-jdk18on/1.84": {
+   "jar": "sha256-ZNbFphIfzZJxUt0YLL7Tmv4P2mQalw2bzAycsYWLJzE=",
+   "pom": "sha256-znq7SpG6XSpz/fF6PfR2LjYFoDksx5g+8vGuFs04TMM="
   },
-  "org/bouncycastle/bcprov-jdk18on/maven-metadata": {
-   "xml": {
-    "groupId": "org.bouncycastle",
-    "lastUpdated": "20261111102806",
-    "release": "1.87"
-   }
-  },
-  "org/bouncycastle/bcutil-jdk18on/maven-metadata": {
-   "xml": {
-    "groupId": "org.bouncycastle",
-    "lastUpdated": "20261111102808",
-    "release": "1.87"
-   }
+  "org/bouncycastle#bcutil-jdk18on/1.84": {
+   "jar": "sha256-s3ThaWNCH7nPsBzCDXrY/S+LgYjj7vDsColl4kX3YZo=",
+   "pom": "sha256-Cwy4GmXuFzfVEoY1Cp5WSJM2uPmQgZj+vQSUJD7qKXg="
   },
   "org/checkerframework#checker-qual/3.12.0": {
    "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
@@ -834,9 +862,9 @@
    "jar": "sha256-QDi5T0pY9YlaGd3pycBO5MyL8l6D1O8QFSQo52B4P5o=",
    "pom": "sha256-MHAZFq+kHJtUGHSAsZrK+09uOwjf612+fxZ8fx7nn6I="
   },
-  "org/codehaus/plexus#plexus-utils/4.0.2": {
-   "jar": "sha256-iVcnTnX+LCeLFCjdFqDa7uHdOBUstu/4Fhd6wo/Mtpc=",
-   "pom": "sha256-UVHBO918w6VWlYOn9CZzkvAT/9MRXquNtfht5CCjZq8="
+  "org/codehaus/plexus#plexus-utils/4.0.3": {
+   "jar": "sha256-Qh/27RRsU6nU6q3o9im1KxKvcYcQHxvQbCxk6QQBnzw=",
+   "pom": "sha256-NXNmWPP+Hvo5UIbJHfJZJmT6+iTD8mCP2roRNtF/02A="
   },
   "org/codehaus/plexus#plexus-xml/4.1.1": {
    "jar": "sha256-4JsfzEbadEoOTavnA/KHzhM7Yx6pXG4aioLrrSsaKBU=",
@@ -849,16 +877,16 @@
    "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
    "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
   },
-  "org/commonmark#commonmark-ext-gfm-tables/0.29.0": {
-   "jar": "sha256-8mPShMB5Ww3dYHHU+pafZ9RgZEwggo5RlXrVrsDXVhI=",
-   "pom": "sha256-IKZ4MLqW03gm638zVKnzkMqifh9mr2cCn/ae98LzO9E="
+  "org/commonmark#commonmark-ext-gfm-tables/0.30.0": {
+   "jar": "sha256-Xii0jmb3aXvuTf60yPjwioSign2RtTu9m9VEXoLRS9o=",
+   "pom": "sha256-OPol+1hZzqOSYlxjZZ6Ds6c3MehC062zN4lCXgYn9Rg="
   },
-  "org/commonmark#commonmark-parent/0.29.0": {
-   "pom": "sha256-EYuW9nM4jSi8bDNRm7mxl3C+WfWJNfIwvKnrCwgvbhk="
+  "org/commonmark#commonmark-parent/0.30.0": {
+   "pom": "sha256-KESGw6PrD0LgNSbz+Kzv8AavyEyQ12osIdHiv2li8HA="
   },
-  "org/commonmark#commonmark/0.29.0": {
-   "jar": "sha256-TJsPpIHjbXF2845XLBNGVkJM+WAbwZCFXQ+JR435AcY=",
-   "pom": "sha256-29OXmkXlxrTctXwOcZYcPezbfgifW49bk3VMLI4XiXM="
+  "org/commonmark#commonmark/0.30.0": {
+   "jar": "sha256-CQ8KdYrC9PUaqG3/nf8P33QDZm0O/Sn1mIbcjoserFM=",
+   "pom": "sha256-z3VU3n8N7DnPnXs2Qt3v/2p14Iew0IGFFcSmNczywFo="
   },
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
@@ -1004,104 +1032,140 @@
   "org/glassfish#json/1.1.4": {
    "pom": "sha256-2j9Tvh1F7zr2Z/36JvVMPrwOGWuMTftkZJHb4+Mcsgs="
   },
-  "org/graalvm/compiler#compiler/25.0.1": {
-   "jar": "sha256-wIPqATVEMYTLZ1Oowa61uWFl3PK3gDA4qiREWqfwsww=",
-   "pom": "sha256-9j+2Bb7/m3TFL88579nSttQ9LAMTOAYpKZVGuiwvDPc="
+  "org/graalvm/compiler#compiler/25.0.4": {
+   "jar": "sha256-Fu+37fUDudvZNmbD+T4Dunb0Lw0e9BDTlO+Kv26bbZQ=",
+   "pom": "sha256-1OwgqYjvP9zFx9s/Zqsja1ZWPQ1TiqN+qsRgj7PL2PQ="
+  },
+  "org/graalvm/compiler#compiler/25.2.4": {
+   "jar": "sha256-aCgKUtnZ2EzzT00Bg8U9efNOnUawK7Fo8Yx2SLP87FE=",
+   "pom": "sha256-BnNIg5bFVCUaKyBsolI9l8IGWgtQt5NDN8OEoa9zpgI="
+  },
+  "org/graalvm/compiler#options/25.2.4": {
+   "jar": "sha256-zZlkYs6d/RuPUTZAXqciQ38JyxeB6ahKkGRuExQyWrw=",
+   "pom": "sha256-RCtJ7kHSd5ihI7c8bV7r5VwBGYWzZSp+yHTAne9QzCo="
+  },
+  "org/graalvm/espresso#espresso-svm/25.0.4": {
+   "jar": "sha256-rqmDGBogXrzy2jT67GM7leoSVH54pXPgxapqeMtWbvs=",
+   "pom": "sha256-jsjw4pG8fGOBVEKrjkdhAOc/ZGhNGlabKgPw5G4Q1OA="
+  },
+  "org/graalvm/js#js-language/25.2.4": {
+   "jar": "sha256-C/CyUj1lIWrq15e29BwMofGvwi9NdLSj8rQsJFJSyk4=",
+   "pom": "sha256-59bdLQO2FZwcWIF7FBhP7P/lLw17iXSeNNW1+IjcaPw="
+  },
+  "org/graalvm/js#js/25.2.4": {
+   "pom": "sha256-cDMXQLK3xufsHn16RJ+kossnC7pjUcr7HVrQ19gqvbg="
+  },
+  "org/graalvm/nativeimage#native-image-base/25.0.4": {
+   "jar": "sha256-YiaxJfqeyOuMOgjW1TIxQ3VxenjDAaEuKatPG7mdLvU=",
+   "pom": "sha256-pyWpmGJTgvSvp2DaHa7MWNjBVRo8pjgLVi/+TaJa2yU="
+  },
+  "org/graalvm/nativeimage#objectfile/25.0.4": {
+   "jar": "sha256-DWGy9RNliUR3jLB5NHtDVzeYVN8RuYQa4JUeOmcunaY=",
+   "pom": "sha256-MYwgZJpXdBZZxc0qFgMKtE0FXg3UH9mdRhEPBdepwcc="
+  },
+  "org/graalvm/nativeimage#pointsto/25.0.4": {
+   "jar": "sha256-kenbgiZqOcBwCbNgwxUwWFqagzRBdJWl4kHBth6ku/Y=",
+   "pom": "sha256-YlauB8+0dIZdXQPVxBGZAMcHncCIEpso1skhWT69f3A="
+  },
+  "org/graalvm/nativeimage#svm-capnproto-runtime/25.0.4": {
+   "jar": "sha256-HbayoxNd8/1KfqSmDSkYmyFfPJsoZjKqyMkoOQOZNuM=",
+   "pom": "sha256-s1C1aawBrLDU6aZnMz147xrVhc33e+mHJ33iBF1E0+U="
   },
-  "org/graalvm/espresso#espresso-svm/25.0.1": {
-   "jar": "sha256-zLZoZgxUphjsxR3BGDGaQ6+4lIuJm7T71uQds+9h1SI=",
-   "pom": "sha256-RpxYjrlAp1J9mtzbRZn7g9JpbGviqJmB+z+j37Uxnkc="
+  "org/graalvm/nativeimage#svm-configure/25.0.4": {
+   "jar": "sha256-hbjwSAk+/vGECQZ5uKD6zx5pNIH4YXku/bpmZi200e8=",
+   "pom": "sha256-7r5EwslXeklWUzUOEdqh/Dkv+w06tArmJFQPi+fsbfI="
   },
-  "org/graalvm/js#js-language/25.0.1": {
-   "jar": "sha256-YKSKH1TasQbf/NGOU29fJy7C7pm1yWDul8VmbLZc3p4=",
-   "pom": "sha256-72kkfMnF8QmzXr4a7v3z2Esv8w73tMOZI8Tc++4IMxk="
+  "org/graalvm/nativeimage#svm/25.0.4": {
+   "jar": "sha256-ORh9+Uxy9uZjTarZ/AB8o9kYmS2vsfNNoNzfs7HbBDc=",
+   "pom": "sha256-kT+oDgTfDonBAobjH2KT3vcjHAlFHv67X6etBDXIXs4="
   },
-  "org/graalvm/js#js/25.0.1": {
-   "pom": "sha256-Bqw/ZiuiGes2zQffMp/FWT3mgklDzx+ZFQrFKCkaNC0="
+  "org/graalvm/nativeimage#truffle-runtime-svm/25.0.4": {
+   "jar": "sha256-M8AxaudJMoFsCMz8IOWBVBbrh+OOIuG8K7oTyI1h5Vo=",
+   "pom": "sha256-W09r+wSX9ZMmze4zzMJYS3oWs6ky6lbwZ3EZJ2NU5hE="
   },
-  "org/graalvm/nativeimage#native-image-base/25.0.1": {
-   "jar": "sha256-dnjTyetVJfDTKiaiuQfUEqvsucq14xkkqZp80qdkakQ=",
-   "pom": "sha256-8H9Xst0vdnRh+s2OmGY6dEb71rnW3j+/Nb3MgxgAj+s="
+  "org/graalvm/polyglot#polyglot/25.2.4": {
+   "jar": "sha256-zi4Reh4vfglVOM+aQtcuZc1Wup6u3y5MW/O7VCvYxFw=",
+   "pom": "sha256-G4GZMopGtHl30Hu74+/5G7YYfo7ZmfpejHPbSQChuTc="
   },
-  "org/graalvm/nativeimage#objectfile/25.0.1": {
-   "jar": "sha256-R18rZjc6Da4/Dy8AHD4uUekvWNjwU7ieqjhR6xOFiNQ=",
-   "pom": "sha256-dQ8Jv4nE32jQStkb5JoLTChd7+hy7RXYMTcaMMz0QgY="
+  "org/graalvm/regex#regex/25.2.4": {
+   "jar": "sha256-NCHNwnEu+gEBObQCA0YTRtDB3xgE16zfPiTO7nZrLDk=",
+   "pom": "sha256-4K3HO7vSqv69j59bJDZmNwm+QRHQOQudBbMw6vWd0VY="
   },
-  "org/graalvm/nativeimage#pointsto/25.0.1": {
-   "jar": "sha256-nwKxNDoAUmPzAI7A1FEFo/B+L402sytSV58qiK5HQ3w=",
-   "pom": "sha256-MyDdydYKlJlxs1Zo07A+tgGlM3N9zJGQRgaofZgZPK0="
+  "org/graalvm/sdk#collections/25.0.4": {
+   "pom": "sha256-KtlTituN30IqsNsbyvUitOACqutZHLqhUdx356IqNeg="
   },
-  "org/graalvm/nativeimage#svm-capnproto-runtime/25.0.1": {
-   "jar": "sha256-DKnzoBhP2azb/37sWfd3BZWg1Zy4P6ztsqmKZH0eexc=",
-   "pom": "sha256-wCbaPEkemE7DzhyFaq09DY0cIx2WubBoovMPbx5NZ6Q="
+  "org/graalvm/sdk#collections/25.2.4": {
+   "jar": "sha256-wCcQYA9+X93M6aQicm5kdD6PR4QWyZKIoqYi0WqdeXY=",
+   "pom": "sha256-g20He5URx54jZXHxyGoS9vRE6izlx+TKqc3obj6/c4M="
   },
-  "org/graalvm/nativeimage#svm-configure/25.0.1": {
-   "jar": "sha256-rJNbCuI72sLQDmr8sC8830uJL2pKmQuK13vK9MmUQSM=",
-   "pom": "sha256-o3vjquaT9qV47LCLfKfR1hgTVPB2qvQvZXWuHk6HXI8="
+  "org/graalvm/sdk#graal-sdk/25.2.4": {
+   "jar": "sha256-WmgwulqOpBvALWMdrfbOHJluEs/tImDPNgPIIEyZVso=",
+   "pom": "sha256-YLvPuo/4neN2xqHgpyfM6KZO1exnWfYCrLpap9uSvx0="
   },
-  "org/graalvm/nativeimage#svm/25.0.1": {
-   "jar": "sha256-7noVIwBCnVq56et+RGqOb6308n0tKAtsvXhQadvpEhs=",
-   "pom": "sha256-qtCHE/Tlv4gegVEz0sp9StccqtqWbKdCueyI+atxYyQ="
+  "org/graalvm/sdk#jniutils/25.0.4": {
+   "pom": "sha256-WJT3CIaKok2cOysNT5aFHzdXSvpJ1x43PTb6yiFRGEI="
   },
-  "org/graalvm/nativeimage#truffle-runtime-svm/25.0.1": {
-   "jar": "sha256-9dq/6sUjQGgHO9c+cp2AZnzlvnQUUsLiirViio7SCCA=",
-   "pom": "sha256-28FxQAW6dwfnYKcBmcb2L9AthSM/oQTCde2xA/92dqg="
+  "org/graalvm/sdk#jniutils/25.2.4": {
+   "jar": "sha256-iMXXqfM00VKOg/X6nRARCfpVsjL4W4cs+GYZgHnWeSk=",
+   "pom": "sha256-msKt9RU2fKKqOwaV6E1PjIgoyCJ66ha9B4w5Gez83b0="
   },
-  "org/graalvm/polyglot#polyglot/25.0.1": {
-   "jar": "sha256-mSCZ04q2ThqOu5dTwZWdQxxIiZBf+ejslGkRaS8IecU=",
-   "pom": "sha256-SAW2vChKn7TvRs++E+k1LNcudb664sjYf7wFP1E+DlI="
+  "org/graalvm/sdk#nativeimage-libgraal/25.0.4": {
+   "jar": "sha256-+nYDcoQ9G7VrDikF0pivvuIKy1LgL1yFc9mlqFU8cSw=",
+   "pom": "sha256-b2sDemtb0w8IkyMwrRKw0aY4g0S+M2xvKfaH80bSshU="
   },
-  "org/graalvm/regex#regex/25.0.1": {
-   "jar": "sha256-ZnbQaiePOfcavC9Nx4UaIzys854Qfq/+bj0yN0mezAQ=",
-   "pom": "sha256-tt5FiquEVNXHj/VDA5elC6WDBjd1izgxprb8oL1nC5A="
+  "org/graalvm/sdk#nativeimage/25.0.4": {
+   "pom": "sha256-IqmnAGM1GrK1icTTP/6Xoq7tmXNE7d0fsLot9a4EqJ8="
   },
-  "org/graalvm/sdk#collections/25.0.1": {
-   "jar": "sha256-/wYQSPIKk7CvUdipSFVtU2+zaa72uFHmmP+HQ6O8Tn8=",
-   "pom": "sha256-7hzy/CFafyUqAfE4Ly50lfd7pcILBL+QfMCK+k2913g="
+  "org/graalvm/sdk#nativeimage/25.2.4": {
+   "jar": "sha256-I1N2oU9B1QMhno6BzDyt591FVlkXu1xpNnaFGa3Af+E=",
+   "pom": "sha256-Oyib1Nf62x/Hi0tOlibn7+mB0VdrdyWzrLu7sCF1yPY="
   },
-  "org/graalvm/sdk#graal-sdk/25.0.1": {
-   "jar": "sha256-67STgSJlzXhDeLQ2rmqMFPrJfv2ieQ8IZNPRgwM/RAo=",
-   "pom": "sha256-Fhcd1hCIrClLhCugEeipAiZ9Nsc+x7GTK8jJmOSXiHA="
+  "org/graalvm/sdk#word/25.0.4": {
+   "pom": "sha256-OZBuPgAuvwfL3Z2EoEPoRq/LFyHL5FRKstMfzfjQ5F4="
   },
-  "org/graalvm/sdk#jniutils/25.0.1": {
-   "jar": "sha256-psQY3oJnYpJDeH272FQ+I86PXLoXRKOp//NlXmPEUYM=",
-   "pom": "sha256-AXpL6HDZmIYUUJSRq+83VkWh14Z3eTjQWH4/epg8gis="
+  "org/graalvm/sdk#word/25.2.4": {
+   "jar": "sha256-/WTRiv2YEzRqzzwr46GcxVPts8SAw2g/2oD+MkaHvWo=",
+   "pom": "sha256-lEabtGd6FCStCA+irijvIq7E5ZkziujsjD1btoF8C44="
   },
-  "org/graalvm/sdk#nativeimage-libgraal/25.0.1": {
-   "jar": "sha256-HUymdNMTnlIupXSDdBr5Te7dUmUsTcvbgrg5JArvNvQ=",
-   "pom": "sha256-bfFV0YtS7tCB2oTjgRdswepYkeDeQJONE10muF2ZndI="
+  "org/graalvm/shadowed#icu4j/25.2.4": {
+   "jar": "sha256-IzcxLPJvJrDTwutzwVXEOXlEpuTlptoEbJQhp7UC1Yk=",
+   "pom": "sha256-YpBQvP/zqAxnDj/fcr09zI70h8EQk64oUUCtUvim57I="
   },
-  "org/graalvm/sdk#nativeimage/25.0.1": {
-   "jar": "sha256-RYvLqvRmJMntpJwOSZ/TKvHDd0xvjkEqUJocQizAbPg=",
-   "pom": "sha256-JzW15EowqVY2uJ0oBKW4A07RJqVUdCbklbeb9QmU7AA="
+  "org/graalvm/shadowed#json/25.2.4": {
+   "jar": "sha256-BERs+JJN7p+BRCtS5DchDYLERI7EFRZMwRPNQYZ+o4o=",
+   "pom": "sha256-YhjkE5U34CmQSXEZxjw74dAsJz6++K1fWrlL7RtyRZY="
   },
-  "org/graalvm/sdk#word/25.0.1": {
-   "jar": "sha256-Bx9KSpaZd/Y9w29EbguQsZxjH1RmpxW6fV6PCrn1/Ic=",
-   "pom": "sha256-qZijaYc1Zi0sArPokqqPecdOi/iZNhyVznaO8K8tiTo="
+  "org/graalvm/shadowed#xz/25.2.4": {
+   "jar": "sha256-R+GNZSS+ni7uXb2UfizI/3T/3Gip9cwrfEYeQDC8GXY=",
+   "pom": "sha256-fXd0jZZW0//51HdFqhOqo6lkDi68S++N/8FmOPy29Yo="
   },
-  "org/graalvm/shadowed#icu4j/25.0.1": {
-   "jar": "sha256-u7lfXyuKtXCLUv1iba4lNBEXKGZTpEYY7yA4QvlgK3E=",
-   "pom": "sha256-AjF3RGU5bR3GBIAmSyLkHjBdh2JgrA5HF9tQChRrz38="
+  "org/graalvm/tools#profiler-tool/25.2.4": {
+   "jar": "sha256-BXfhf7pQ/xkJu7Ay8x4sciMAjRcPWu14/KIPjKPSSwM=",
+   "pom": "sha256-KsWOS3r4DgopXrz0BjRt0ACL7mo+hdOngRCUdoaCGVM="
   },
-  "org/graalvm/shadowed#xz/25.0.1": {
-   "jar": "sha256-2w7mdmk09Yu7angmxYaDEyuDOG70Zr66YJgI9tG5eZw=",
-   "pom": "sha256-5wBQEi8gm/SznrnHpXt2Nr+EhFmi2zw+tuq9piS2IJg="
+  "org/graalvm/truffle#truffle-api/25.2.4": {
+   "jar": "sha256-rFrLDpi34FmDw0vK/IDs2q61rg3jJHDUZFIYLdgGhig=",
+   "pom": "sha256-3211hEhw8KubJ7ZRx0g7UXZVcgdSn7cnTrwTomeqa+w="
   },
-  "org/graalvm/truffle#truffle-api/25.0.1": {
-   "jar": "sha256-msQphnXnqwaQyhM4mZqJNqtaEaCJHuaGS3Z0/aXblOU=",
-   "pom": "sha256-nnj2gYOpbXSreRdeRY/p2ihP3VzEkJ7v7oARrZGxv+A="
+  "org/graalvm/truffle#truffle-compiler/25.0.4": {
+   "jar": "sha256-Pplzd1rbL2wnb63/8u8SrE8g5x+LvBLHc9NskMhHHAA=",
+   "pom": "sha256-FQOqESVizmvnwTxbHwCDX5gLkCP8SxCi1zHwUZ5hp+A="
   },
-  "org/graalvm/truffle#truffle-compiler/25.0.1": {
-   "jar": "sha256-XY7q4mR4Qc5ebxoL+ifvkTQ7nlwBeNUVO+QJ95JQfSw=",
-   "pom": "sha256-vrdMiLDIZbMbzxz64593Hot+OfqD8oHvb94W+yfWAuw="
+  "org/graalvm/truffle#truffle-compiler/25.2.4": {
+   "jar": "sha256-6ws4SGxSurDSVQdYC3cLaDqicEszyC8mFuHMel5GTH4=",
+   "pom": "sha256-5VzEZgu8ZeQ8nhtI3Syc1RZujDmhXVQniTJFIhaVl/o="
   },
-  "org/graalvm/truffle#truffle-dsl-processor/25.0.1": {
-   "jar": "sha256-CY2huRGYW0YA9g1ham4FEuodR3gK+PCL3KVQfcdfUv0=",
-   "pom": "sha256-Dklx42Bcz52b5vk+OEi6Bh0pJKYk8XsTXYKAmof/dSk="
+  "org/graalvm/truffle#truffle-dsl-processor/25.2.4": {
+   "jar": "sha256-42awzZ62G5FpT149RvP8W8DAwR0Jvg8oJE7l5AjPUMw=",
+   "pom": "sha256-wuufWwJcVOWIPOT+NGhScRTUflSenioM5B1Jl+kWkrg="
   },
-  "org/graalvm/truffle#truffle-runtime/25.0.1": {
-   "jar": "sha256-D+pzPsusehCW9wFjaY+v1mMiQgOk83tOpHn+x7auByE=",
-   "pom": "sha256-0vYeobR6zREr60UZsmj2043Lh6xjuLPAwFc2fNyDe78="
+  "org/graalvm/truffle#truffle-runtime/25.0.4": {
+   "jar": "sha256-YR476pgzZsGwQUaHCh3fdlvImSAeA0jeil68+947rmQ=",
+   "pom": "sha256-/KpIHkcLDu5OayheJDX5I2FWnkpkWwp7x4UpnzbKrrg="
+  },
+  "org/graalvm/truffle#truffle-runtime/25.2.4": {
+   "jar": "sha256-9PN68yQmPEQPZ8LEpGNUGhd2XhhGycfYSfZkJsWaQPI=",
+   "pom": "sha256-HRUJyKkoGoVWgVaIQFALK2GPX9wuDy9jOHBNPDXcSiA="
   },
   "org/hamcrest#hamcrest-core/2.2": {
    "jar": "sha256-CU9dkrS32ciiv1PMadNWJDronDSZRXvLS5L37Tv5WHk=",
@@ -1154,20 +1218,12 @@
    "module": "sha256-2/rnqoU+teoe66MYllOKhANkb1XFmpkZHWh/wDe9rDk=",
    "pom": "sha256-EeUuCmQOVKSzsjDRSFyVukuneyx7H8KENzkPngEicUc="
   },
-  "org/jetbrains/kotlin#abi-tools-api/2.3.21": {
-   "jar": "sha256-3HIcf6qETff11utiAh3J6t/RmY4ejfkYNB8W6zw5Guo=",
-   "pom": "sha256-c5V4i6yoKSFpTSZh9L6mc32eeFRbO1arpiQQDgUF2MI="
-  },
-  "org/jetbrains/kotlin#abi-tools/2.3.21": {
-   "jar": "sha256-Z2FlYgXDUUBQ9o/efDKyvrRyRnhiR9rPsnnbQypwVis=",
-   "pom": "sha256-4sAPASdLb0ZFpyikxuSpCnydRjlAlqMDJvfDGvCVZ7M="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.0": {
+   "module": "sha256-vRCVQQi4c4E37bzXvL5tjcmT6wxtzvqAaHPPt25YDMA=",
+   "pom": "sha256-ohwl7V22fi+tc3rc0mjGBAX1WFGdBSvleQb8d+i6PN0="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.3.21": {
-   "module": "sha256-jkdTFzSm1uiWG04P0a6GefvL0SRxPdLP5+mhLEe8c44=",
-   "pom": "sha256-BY3N0jaAFCxnal7LzCDFSPmuCyDwD8+UGbnLADcRc7o="
-  },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.3.21/gradle813": {
-   "jar": "sha256-czebOE2dpmQZtfTVyD3hqZ3X8ZVmK8RcOUQ4WeY+GLI="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.0/gradle813": {
+   "jar": "sha256-Ay0kUy1kjkIwI0iiyApQRtyfRSDGS70gPn4EDfbIaR8="
   },
   "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21": {
    "module": "sha256-MJC06HMFTNwpmRrpTJL6Ra+0wUXUYEQdgDuvbvFlu7g=",
@@ -1187,41 +1243,41 @@
   "org/jetbrains/kotlin#kotlin-assignment/2.4.21/gradle96": {
    "jar": "sha256-AhC2vp84ZPA5MDGyciABIAfwU4JTdSGNUGYdcjDwlNY="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.3.21": {
-   "jar": "sha256-Ey1sgC5F3rpMXtoa+WAcZpXa8TR9Xcs4hH8YfhesM3g=",
-   "pom": "sha256-djN952QHddu7bAhmK+vhB1UeC7Us2nG1xYk8MVuzpVo="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.0": {
+   "jar": "sha256-zZacykIuFEd04opr5Rsjae5F33ZTh358B0mDXCvW7yA=",
+   "pom": "sha256-N7xZONAY7PPyrdumJQvXcZh3xJsJ7WUFXnwkoHcxpoA="
   },
   "org/jetbrains/kotlin#kotlin-build-statistics/2.4.21": {
    "jar": "sha256-+RckmZf+SNHrEgSQa0yryCML8yodn7OF5SMRrKpuvGg=",
    "pom": "sha256-Ssn+OicGn5rYfcNu3hX8BjNWY9SuRvrAmha7CQ4WA4w="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.3.21": {
-   "jar": "sha256-suXMJmbBAAee00NhhSjrgg3PpQlQleMPLdGcYN/35GI=",
-   "pom": "sha256-cfil/z5A5xkQT1Mw4oMyDhnYWINO+S0Sv6DQZtvDcdc="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
+   "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
+   "pom": "sha256-lob6jxaGeyq6LlwOTPxKCu7PWf5t5Bn4n3vYOP3ejnQ="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.21": {
    "jar": "sha256-xc1qSb0HK1Ka4QgJERwWp6oPkhR+ldKINUAX/WV5lGE=",
    "pom": "sha256-S5CeQtVSQlICeNU5fsoe3ViSH+EolC7v+VptonnC6yc="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.3.21": {
-   "jar": "sha256-mWMrd3uKhaej+EMd70l+MfdgShR1u6PAEavjBfWF2NY=",
-   "pom": "sha256-gA3wZQgt3NhJXQvNT6EF0uXYDJ1864UaR8CiRFEEeas="
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.0": {
+   "jar": "sha256-H+c5emCyMKgv/cotWWFd3nrFcgzsCJIgSpgY8w6AwWw=",
+   "pom": "sha256-QskIndnJV55MErLOe1oT9GednpOcfEaa5LC1AymyfdQ="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.21": {
    "jar": "sha256-nnG6ibbSbkagh9T4tkvC8Kd0KC6nefwIsmUn0KgNT+g=",
    "pom": "sha256-nZtGJ9W3u4YxRXBhJ18hUk2HS4ZVUK3exPOwKdgmWBc="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.3.21": {
-   "jar": "sha256-z/CptmWFGjJcIZWFfi4aWnR5VMlDfQDeC6FVGaQpTEY=",
-   "pom": "sha256-Z1U7yyHpwRZ3AOwyd6x/q5cuays2j5W/bUZ+BGTb2jM="
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.0": {
+   "jar": "sha256-UWi4ZpRfasH/y21MiM9YJJcklGnC5KTq/AvNNbWiZKk=",
+   "pom": "sha256-hW1ZOVSJJ26T7bQ5DJk5feg+INJ1csUjjFbtIeQ0M9o="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.21": {
    "jar": "sha256-0YSfm5gDP1MzkFQJB0ypDmoOFyWM0OuL76R9eV5pWEE=",
    "pom": "sha256-V/PEMN/sLldbsbZAVUEqzhLU7V2aAuuXqF3Uf1NwHvE="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.3.21": {
-   "jar": "sha256-LNcDlkBKDkPAWq95qLNf86j/Lilq7fdw9uWSP7+srjs=",
-   "pom": "sha256-0F9jI8F/lhholWgx+dWvrTEQNbGMP1Q//S88hGaT2VI="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.0": {
+   "jar": "sha256-B2wKf4TTA/HjkHdEEMhni4tYT6o/ZCQ1+T0uToHavnw=",
+   "pom": "sha256-SFyj1RGqOEIH21cG4HQdx5rORdQOBIn57ylzGq+xT3w="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.21": {
    "jar": "sha256-MVKz4fuqTUjzaBc0osDvxDg1mkjIo8XKwA2HRnDeE3c=",
@@ -1231,25 +1287,25 @@
    "jar": "sha256-lYj6aWrFUHr3ZP1WYN9olBheEnBOwbw/XLdyr0mH8pU=",
    "pom": "sha256-CzPGTyYiujvIKDN4vbdQXyvjMKInWAcDitVDWbM935s="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.3.21": {
-   "jar": "sha256-0+cPsBFnXnfvAPGmiRjTzZHu0mBYl30ePqKjeikyM68=",
-   "pom": "sha256-lSPI/q3LF/QtBP+pf+KpwI5dsY8JD225A9ylw2x65cQ="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.0": {
+   "jar": "sha256-wrJejByT7EFrpDJ/XjHq7A8MiEckG5NT4pS4253OVk8=",
+   "pom": "sha256-9deFQBCOe7yRYiU85SxCUH6tLlMJRSE90qO3k7WQxTw="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.21": {
    "jar": "sha256-7xlBnHZeeshARGX6Amyo/E27ioIt4Px5qlPI3OKfHQI=",
    "pom": "sha256-4WINKxgxnPdJXcZ2l6sDuiOn1tnaaFKFiEp6iqCK6JE="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.3.21": {
-   "jar": "sha256-bbcIYinbidBxg6m0duCZL4YSDbwh9mCSzRJMftbXRDQ=",
-   "pom": "sha256-H6VIXunMzI6TOZU0scUqB1/NRj1poinJyqYBzAkdwog="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.0": {
+   "jar": "sha256-rZYIFSdA6S2Uoni0/yyoLEv1/47yGSIOPAeutVRjjO4=",
+   "pom": "sha256-Xh7RVsuNOLYeLMxUbb2LK953g2frKY+Idb2CD7/QsPI="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.21": {
    "jar": "sha256-dc1ZVkBWl1WeaSXrxYCESaLhIALU8BcnUoGtPUwMeYU=",
    "pom": "sha256-YZ0XyIUyGUnqoWevCELK2Peqg6SpyhBR5d4E0RpsD0A="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.3.21": {
-   "jar": "sha256-+nZ8m0DQafFkxhem5r0wJkPHuowHkujtnkEsGPhLUL4=",
-   "pom": "sha256-1wqhMeENnEDUT/s9iMhcrFSmSjBUIXn4R/gD7HGuG60="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.0": {
+   "jar": "sha256-9Ubws2mcSYTzIN0DCA3gXK1hBkIIuo833w0/j0p/0Uo=",
+   "pom": "sha256-FDeTYnOC2QXtqT4VKijJk/YyP8S3SDcKRce63JmRShM="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.4.21": {
    "jar": "sha256-CVkDxMRxO/kaVi0ibXugRkz1Qk52NC1Ife7ElEUasps=",
@@ -1259,28 +1315,28 @@
    "jar": "sha256-kcBnPCLkSwVK4DFNMjhg6+Hzr/Pw68dP/4LEcz3eCb4=",
    "pom": "sha256-Fwvb7LpX/wCiuNF+8seeCLhfZ99p2FO6CiWaQYO/uSM="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.3.21": {
-   "jar": "sha256-Ii/BCjwi500wNpv4oMpsT5Ny6sfUoAgeKQwlb6TTD7I=",
-   "pom": "sha256-9cV3dsXsNQSkFjZBZGALDL6F6+qPFuvvYH6trw/Wv0M="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.0": {
+   "jar": "sha256-ODCTr14HhDW2AEPRm/qD62GRvg9NE6KPscig86sk/mY=",
+   "pom": "sha256-yzbngPyznuCaq245j5vV6if5grtuGTKXQqIOsuvcKTY="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.21": {
    "jar": "sha256-ez7yRnTlvP/K38TkMgLqMUGUk57LzdkKR3Cy8bBODQc=",
    "pom": "sha256-lSNqOn6ZU1ReL/fG3A6n/+snVgAA8gq+idxTeQ/sPH4="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.3.21": {
-   "jar": "sha256-4k36gQu102+DvzIPJcIwNLLSgMx5A+KQFMS3vRJIUGI=",
-   "pom": "sha256-Cm4AthBXLfGe60hgsjzhyUOJfShqfe9LPg3nqgi+KAw="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.0": {
+   "jar": "sha256-jIXC7zGApcTqZGoVXgYePWXjnQb0k4urvcU9rayHWXY=",
+   "pom": "sha256-dkUGiahm+XTBxafIFhER0Uqf/Muam07rGjWKfh5F190="
   },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.21": {
    "jar": "sha256-XDhrD6KHWESXsH1ir5VOMNBZB+bahnIhEk0LuTaYm70=",
    "pom": "sha256-sPa4ejXUvnrgblVO/bJh6kvF1Z+igsI+4oBh0wgF3dY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.3.21": {
-   "module": "sha256-TIDhxRjiLuhPQYns4T12swL70HhraSZGnNGdLg97x+U=",
-   "pom": "sha256-U8Zbb7K4HfO712wWlK/3ISURMaRbWPEJJLpLbBriVDc="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.0": {
+   "module": "sha256-EJTFEVALe86CZ+trw/NbVzF4mHmvnlOxo4hoza9bhGc=",
+   "pom": "sha256-0kH1FZczzgOpb5zKL2Vh629yzjxTzYw57aft2xdLB2Y="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.3.21/gradle813": {
-   "jar": "sha256-rVjSY47gQfbOTnPpeC6/Uo4Yz5ADsQmapwReyVjjwZU="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.0/gradle813": {
+   "jar": "sha256-DX9Uu9HMNo0SmJQGepPFj3pYDjFnl61YHwN0sfG1MvE="
   },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21": {
    "module": "sha256-uK4cnuWXYUXU/XklAS5WmeLfXff+lhO6xB1ZQEpY6BU=",
@@ -1289,30 +1345,30 @@
   "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21/gradle96": {
    "jar": "sha256-Q7jHPz5PEjsaXkvI5ivZsljfqEEp5lZL67A8X62oTSM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.3.21": {
-   "jar": "sha256-ASEJ0X4MrSA7Y2OFDUZ7hqA0n6f0BPwRMGqrbGOjIjI=",
-   "pom": "sha256-dMlhFwLfjLOgpRGBfBWQ/u5z0tIIQTHueLYghLTYgpE="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.0": {
+   "jar": "sha256-uG+K48G5TfEwQGz7t9poNUgF+RTByowICvnb7qiGR3E=",
+   "pom": "sha256-Tbz4N1ejUNzecedLsZXFuBaYTmZdsBVd5ORoxdH41so="
   },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.21": {
    "jar": "sha256-RVnZLFwXWKPh7FcogisFmy60rr7xPHAe6Gx2iKzxZNU=",
    "pom": "sha256-PG7/IWbrRqhHS3vMyqfRylB0JgyGbMS7K6NnghanvBU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.3.21": {
-   "jar": "sha256-lS5zlI4qINOYwmuHprtwzPZkGPuvFSfDUVsYjqnUvWA=",
-   "module": "sha256-AchKGocd5pwHAiKZIL09Dfy0YEXg3YMOUc82GffzdiY=",
-   "pom": "sha256-SepLd1fok3YudcKXj73A8kujUhqU7nETc49ihUoDC5E="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.0": {
+   "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
+   "module": "sha256-fXQA95kzkwbz7D1gkcJntHGKsQlwdCrjMjN8QZ6jYpY=",
+   "pom": "sha256-tNmg1qRQ1e2sApCGskRT70QLI7QYU8gg9i30SG+C8EE="
   },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.21": {
    "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
    "module": "sha256-3dK7jzGafEaLovtaQEt5XGngZr1a0tVltHuG+iozdgY=",
    "pom": "sha256-fN1ptF14bsCXunuUbNvH1ac2SG8/WnoY9DGuhsyHIjA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.3.21": {
-   "module": "sha256-4E06ViPPjdAf6cdLkYPuJBhQKYuoodz9J0b5SS3zprg=",
-   "pom": "sha256-am4v5xyYMtD2a+do4gIozgJSUUnqkvJ0K2YSXjl6WMk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.0": {
+   "module": "sha256-e3xdqLwLYuP2855Dlg53diXb89oVelXDanzcAhbTBvo=",
+   "pom": "sha256-RucrbRI4Gt+AqNJtqKCfRb+ujiA6br/KnmdAipzehfc="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.3.21/gradle813": {
-   "jar": "sha256-tX+s5dvRXJ0G7RfNccMSqCQcl1lVB4KsYo6FebztU/4="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.0/gradle813": {
+   "jar": "sha256-ylkDojahmlSog6hpWVjYUW+eOcwzO9HjB3+SrjgnHNY="
   },
   "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21": {
    "module": "sha256-pBKuyru0DH7S+tUxHQEU1MoOOpaQZYrTxMrtYZ5ADZQ=",
@@ -1321,41 +1377,33 @@
   "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21/gradle96": {
    "jar": "sha256-0KEZEpNsiAHxdzpH6PxRg1pqtWjXPk4dGIKBlVp/V1s="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.3.21": {
-   "module": "sha256-XyDoze3JaVuIQAsDCwVkGWDhASORd2974f4k6gRNEtI=",
-   "pom": "sha256-et8h026Tdq1EUInhkadxXJqx+VA6IxJAlGQdhO5fy30="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.0": {
+   "module": "sha256-Rt3lC5BJdRei9TIG79bp4Xu8NNbTPiNP/8Xq1WMr6c8=",
+   "pom": "sha256-gGfaWX9ucFwO3FDcTwApPzJrobCF17ahiHHFabHo7D4="
   },
   "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.21": {
    "module": "sha256-BPanOiw0IXrDFZm47V/yS4Xr1BDTIkLrJ5ZceyE/VsM=",
    "pom": "sha256-YkwMhps/zxZlr+ycXFGoB74KjJg5MeuxiFSN3NsFV4A="
   },
-  "org/jetbrains/kotlin#kotlin-klib-abi-reader/2.3.21": {
-   "jar": "sha256-xFQbDaJUUqjqZFWv8N1ZC51WfR2mj2WyutsoH/0UzrY=",
-   "pom": "sha256-bDTzpbw28/2ZIG0q4au3NP4iVIga6s8pFUHmq8qIlLc="
-  },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.3.21": {
-   "jar": "sha256-fBGSL3xsinXyF0bvj8oAKu5Zdl92713/8bvYRtdaOOA=",
-   "pom": "sha256-dNC5uiuwtCpMjWTGoqJzBRHsYutpA2rkqxnX2rVLC68="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.0": {
+   "jar": "sha256-7FKjYD8cfNo+CPkF2immI9YkQSL+bPMj2+2FBNkwJwk=",
+   "pom": "sha256-e7NAqXtcsOLoczpca2/MiEcU01GzFidXGdViwujIY2M="
   },
   "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.21": {
    "jar": "sha256-YuvjL89pYAElsoOI8KgHgSdnhNkOFNMzu9UIC0gHIgw=",
    "pom": "sha256-GGpTzm8hjkNHKAjcMsq2J+GcFE3yUXOYeUvbU9LfFKA="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.3.21": {
-   "jar": "sha256-VBJEACe/WlffQbEgitWexffHthJHOjDiiZiCyY/gcd0=",
-   "pom": "sha256-75BsX4qPlQB8qhUQpGBDQkzHOrf1+CJDwu+FtuiN3zA="
-  },
-  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.20": {
-   "jar": "sha256-FyZLlpD+7TSqi459VW+y55UfaABGLxFyQ/upYgEBT30=",
-   "pom": "sha256-DF/7/5dG1Ca56GasBWviiSizGKJc3FaDkIHsRJspzZc="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.0": {
+   "jar": "sha256-IQr85Hku1iu16oPeVXm2HGnlkgGvd0ayFigHadLc9+E=",
+   "pom": "sha256-8QNCSOvGtOV2ND94zeelUDg7joYYZJIf0yOPcBiCSEo="
   },
-  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.21": {
-   "jar": "sha256-AFkPJqWnaHd/BCUsbPk8AWozYaa8k2Nt9nN1rU0ZVX0=",
-   "pom": "sha256-g7erCwEj57FCij1fdNwVHpBKEMjNMgY5kaYGUIvCHoA="
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.4.0": {
+   "jar": "sha256-mq3FHFiOdsjPPYPUCQ5GpLaH8u2qH99lqp/kQiMpSSc=",
+   "pom": "sha256-chmTkfj8cneq1l3owN3xiekzupPXw21DBBuEVqPITCk="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.3.21": {
-   "jar": "sha256-CA6LPO7rLvzlHQI4T14i/w2N8am7qUrpAV4wrCGhdJA=",
-   "pom": "sha256-uRJdcl70/Xj8L0pLc1G/apS8G7OeZT9p+u4o2FgH8n0="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.4.0": {
+   "jar": "sha256-gko899QY/E1cFNSUmvVN1hmp060eFkeg3dv2HYvNS0A=",
+   "pom": "sha256-B2L6j76PSy0aTJ/0iLvNguSAVdLrNZEGjOsdb9yxuYw="
   },
   "org/jetbrains/kotlin#kotlin-native-utils/2.4.21": {
    "jar": "sha256-4YWL8ftbuxc4xPoPnPtQK5Ecq/MTpd5MrmhtbFDXSBQ=",
@@ -1388,9 +1436,9 @@
    "jar": "sha256-KxUZtCe1FNFTbBtCVnSwP+kUr2N5JAKOmVnGYlRC31E=",
    "pom": "sha256-h2elQPxdviC34Sg6lfUQKX5sDJiy6sLtxNBhKi0PLq8="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.3.21": {
-   "jar": "sha256-7GG/EinIN/qfQlXzTKaYFhOLcxWOeum42WTPkspt/S4=",
-   "pom": "sha256-LPXREj2KYovMXudPWwewjFWoetTpyR4T24O7Wi/2qi0="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.0": {
+   "jar": "sha256-GW6Oy/Y9r0d+NOZ8L4ce4jKue/izd0Mth20bv50nPeM=",
+   "pom": "sha256-znBcUOfgr7IimKz/Cpg8226g9/4tG0c87kKzhAW8NX8="
   },
   "org/jetbrains/kotlin#kotlin-script-runtime/2.4.21": {
    "jar": "sha256-pljPWQKhUloGwmSl5CtDfpemZ53e74ymQSRvJwz2oBM=",
@@ -1400,9 +1448,9 @@
    "jar": "sha256-QU7ZHD9eRJKyPLlTeEK0ZRA44l2thBB5OfQ0wiA/KpI=",
    "pom": "sha256-7CWpeZRRdbrSFlRqSEsLj0SoZwVZGV4kCzR/H9oXcN8="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.3.21": {
-   "jar": "sha256-aYhXUb3OfU4dG5dYuvS8D+A7JIJ6vXt2h+WnwLTQKe0=",
-   "pom": "sha256-vs1qSEFg/hN/BtdtNflbZ3b6Ca5vdR5TlOaTWa7i9fY="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.0": {
+   "jar": "sha256-WQLlzQEE+aO9ZaoDZ5xYmNHOs2zgFlGkij22BruXraM=",
+   "pom": "sha256-lIWwejKPhi8/IMTaDlTP8Yp7PiqED+ZBUKcpFKRI8K0="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.4.21": {
    "jar": "sha256-Z4F+7uE9ofgn96ublh4wDCpsYSwpDf67Etsur88IE7M=",
@@ -1412,9 +1460,9 @@
    "jar": "sha256-2TS50MJGvAliS3Bor1itV87xHb4q3bx7GdJQzOQt4ck=",
    "pom": "sha256-EUhmLJXzbgCYEXj7LYldBrLs59BX7YRTLdNTu9bDVlA="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.3.21": {
-   "jar": "sha256-oE/wbvtKWuB6ko2pT5tdBhIwyW1/69rri8dDjhqjGBE=",
-   "pom": "sha256-8aTyFh2fPULJrE7Lm5zuKhmQNoE1CdW1pP85oRy7n+M="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.0": {
+   "jar": "sha256-x9GvvtwPtONnMW96tTXZFisUFDs9L7amJLQx4UK3DH4=",
+   "pom": "sha256-rjJ1rZkr2HX5TRoZ8Q5PZVOs4VUKdH2vCt1BzGul4uw="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.21": {
    "jar": "sha256-qaL0qrLQHr7DqLqRxMwHpFiSBYZzeOmIVPKj0Ozw8xo=",
@@ -1424,9 +1472,9 @@
    "jar": "sha256-eIowYMjnmX+K4WulwCgNBQBa8KQgKfGMsQxWJbl5+sM=",
    "pom": "sha256-DKT5XDLUrpVOF06kHlutYseNvJOmTEUHb96czISrNgk="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.3.21": {
-   "jar": "sha256-ieeKMybhIFqUIKGUQaTzgvenIkHVLJZCXonlsTA4coY=",
-   "pom": "sha256-L3wkrV6C4ttdtdqNwHDub8D1bCDpkGOaVMppB2vOPm0="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.0": {
+   "jar": "sha256-Y++p3+7Fp+vSOfZD26FCVI4YLBQlsDnrl6obA/yVUd4=",
+   "pom": "sha256-xzoOxukmkt4CzLZGkce33KMAi0LGsXxW4oGVTVb19FM="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.21": {
    "jar": "sha256-V5ToS7g7hVVAwRBZl6WWN0XXwV0SZUuwcwS7EVVkp8s=",
@@ -1444,24 +1492,24 @@
    "jar": "sha256-g4IMX8xdKPBF+RTs1ZALu8+BFbDXAHM03gaf5scGaeY=",
    "pom": "sha256-nR1Dsi27irmp3yJ6bVRYNB2v/sFQ73WV12XMXsvxeQg="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.3.21": {
-   "jar": "sha256-jLY3Ey/H+lEccA7n8rY7KCYwFn9evWmaJjoLZ7XUhqs=",
-   "pom": "sha256-WAssmFfzpmLFOj3rSFHXoa+jvV9Ku+mQX1tV+1Ih+BY="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.0": {
+   "jar": "sha256-cmOOLEPvCgiYGGMBd4CxMyEhk/uwv9D181okMhdkEF8=",
+   "pom": "sha256-CvgZ/+OPTFTEDCiEfA1lNZkuubTEPx9MkZ5MBUCmh9o="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.21": {
    "jar": "sha256-8AvAU4ZdfChk4mCHzlC2Dui90w+aJSiQ0ho04105jxc=",
    "pom": "sha256-+d5oz0nzViUv5K+RhfHdOipc9sojbaA0Uqg1E+Ij2/w="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.3.21": {
-   "jar": "sha256-VCo2/lrlw1t7tMwpcQDzY007X5fHtfeM5ENiGDC7vvQ=",
-   "pom": "sha256-xARZ8GJeuKt2KJcbQvqint7UvIdcJe+7owkmlLD/vpE="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.4.0": {
+   "jar": "sha256-Jy1BnLEumoq6Tm+np2v8SG+X3A95oy7xOXsfF1vDXFA=",
+   "pom": "sha256-3xhednDfe6ApWzpGMS9d/i5WpB15VP8FWEpCHFfbrMM="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.3.21": {
-   "module": "sha256-Zh45Pz6mchz5ZcIDHUZgi713Y55ImdV1H1c04j83RUI=",
-   "pom": "sha256-ThKQ9JKxREoSZtO4OKCzHUo6cVOs1KfMo5BwZP4MNKc="
+  "org/jetbrains/kotlin#kotlin-serialization/2.4.0": {
+   "module": "sha256-uRA03LeLMkqJQHQVxCJ0X+CuKJP0kzIX2bCZO0F3B6w=",
+   "pom": "sha256-D/nnGq2d9ACmIFcbCs26bbPJEYmXHr0mYpvuIxDI7c8="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.3.21/gradle813": {
-   "jar": "sha256-DhI+4919qUppjA+SqmDyRESVJKzeYu7KSjbixgcbM0U="
+  "org/jetbrains/kotlin#kotlin-serialization/2.4.0/gradle813": {
+   "jar": "sha256-KLHlxjZC8f1kc+QtPJQZyno1JiM1qbfZg1flNFwUDpE="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.21": {
    "module": "sha256-rq5PJGiOHdfr7mSKsrEr5oXL4z6ccrwUOXMKeU1uLVs=",
@@ -1486,50 +1534,57 @@
    "module": "sha256-v7xlfd06jjfkyK1BeWjV6wsLFxyfzkj5YsKtMu5DTCE=",
    "pom": "sha256-zzH5IxlsY67ezQpXwkJpvTcCpOR8C/C9ZLWtpd5SInI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.21": {
-   "jar": "sha256-b2TqxzbblDTdaSW0pRi50dFxd2UjIMN5Fs+bo859fXo=",
-   "module": "sha256-e06ksiQrsXektKu2PD89hXMx1A01hl42/MPbZm7BAXQ=",
-   "pom": "sha256-PgtI2qFNxz+AKdjZ4V7TKUA3fK97kVUQ+I0zIZs1AYY="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.0": {
+   "jar": "sha256-zLFP+D+ryxFFi3mNvJgkdIzN/+7HnJq6eJ5u0c2oaxw=",
+   "module": "sha256-wkpH3L2Sldd29EO+Qdd6wkUwlgHtBTcR3uKwJUvgLbY=",
+   "pom": "sha256-gZT/eanuJKf6P3SmsXnAShhZ3ouYek8JgwVuWUUXId4="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/2.4.21": {
    "jar": "sha256-vYJQIQWEy2WYR9zpzaZg+OmQbl3vf7686pPcbctqiKM=",
    "module": "sha256-A7DfZ8DNdKlIpFxbA8S7z7MaubmHn7OArffBh7ZZS38=",
    "pom": "sha256-uSsj7JxESyV4uYUkR1Ze/HLCSz6ne0w79OZE9oXu7wc="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.3.21": {
-   "jar": "sha256-NnFCeBKZvA+RIMHe7A5ik0oa+ep/AaqpxaU1TcXY19k=",
-   "pom": "sha256-bUmGsDzsaBW3sTLst2rWwLcczaeQSzoRTPOXAOnKyOQ="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.0": {
+   "jar": "sha256-WeowU3LjordBd2Tc/s9kUGag2bF5KrQK/RXBzIU1tYo=",
+   "pom": "sha256-eYTfzTtLw3UYauCe/rtIEviW26AFbQ3NbjbIM5aHCRs="
   },
   "org/jetbrains/kotlin#kotlin-tooling-core/2.4.21": {
    "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
    "pom": "sha256-smsctkgAAVGdRlBYbNxgVOotLUhv8zJDHFQ+uPdvQc4="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.3.21": {
-   "jar": "sha256-t2hAXLhDvDAOzhpegDI+cPEb3hLw2RUG0MyZARvi8tc=",
-   "pom": "sha256-n0P507get+JPh6EIDggL+R7DedSpElEzm/QZ2oVbB8o="
+  "org/jetbrains/kotlin#kotlin-util-io/2.4.0": {
+   "jar": "sha256-vP0n+n2dTTRDFz6/A62JD00XZN7S1JL4/K7DBrgAQ6w=",
+   "pom": "sha256-eOBZy5ScsDGgePYgoSh1QJUZLYGXIZE6JlLoc/Z9o8o="
   },
   "org/jetbrains/kotlin#kotlin-util-io/2.4.21": {
    "jar": "sha256-WCEXXyRXjKjx70BbyYKzZo8/QPGl3Si7MoPdUhWpItE=",
    "pom": "sha256-oW+JiqjGhtwLg9VWrErez8rbtmYspUf8p4Ar9TbW09M="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.3.21": {
-   "jar": "sha256-dqEKVcpEgx6gapkjhNiAgF8qkyAW8ebBSsc0UWPSbiQ=",
-   "pom": "sha256-dd/VZv0HoRFxxNibG2cFFHXpbwUsKv/NgUNipx97tFE="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.0": {
+   "jar": "sha256-PNew/RrxCamTnbJPiuOwO2VV8C4jCvTi1u4Zjd0gYQo=",
+   "pom": "sha256-H2DxDMLBuTKYp0+vGMK1Ud+yohpa/YOhAxfdtFLiZmI="
   },
   "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.21": {
    "jar": "sha256-pH+IO4L8O5n+PWZkmLIjEmKK+1zBubJugYgXW+LaYGA=",
    "pom": "sha256-oPfzFcn2C1NFjMHgNKfFXhdhnOfbUdtD77fTzay7XGw="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.3.21": {
-   "jar": "sha256-3goaZsoKH5X4WACtwMdxnAhGB2zE7Ne+SFd7dAvub7s=",
-   "pom": "sha256-Bi70j2uBMJw4sqBER7ysF3OyWG6NPWvv6Qi+l5Rto10="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.4.0": {
+   "jar": "sha256-WwWNJyG0xYyvVLJlf0+tQqOyNkFJHm23Q1i4I3f0r9Y=",
+   "pom": "sha256-IbvIjVgTqEPysfiQULDuZ+Yq/VsqSAXtFf+m/DBBfc8="
   },
   "org/jetbrains/kotlin#kotlin-util-klib/2.4.21": {
    "jar": "sha256-8B951UlolB36g6Ulrhc76TRgu4WwvyzJ/wb26whkaR4=",
    "pom": "sha256-l7WUld6Sx4nGlj5OcNVUXOzNLw+rZ9fOcvfFqHuUgDA="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.3.21": {
-   "pom": "sha256-yIhTYIUUX6NyHzlWQ7PIDLYim9iayrC4etXTYuOd7Gk="
+  "org/jetbrains/kotlin/kotlin-build-tools-impl/maven-metadata": {
+   "xml": {
+    "groupId": "org.jetbrains.kotlin",
+    "lastUpdated": "20261222083350",
+    "release": "2.5.20-Beta1"
+   }
+  },
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.0": {
+   "pom": "sha256-ZKXUpJSwTSQNGMq3Px7CcfEgeZcbOBRHAaHgRe/GR/s="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.11.0": {
    "pom": "sha256-9lhgvOWKK/rfBf3FFtODM0IfDjh/74fiREnAOUyA0lQ="
@@ -1577,24 +1632,24 @@
    "module": "sha256-T8E+xBK3uaIToX39qjNkV4Ab4W/BZa2GsLcxT9CW5ww=",
    "pom": "sha256-mUGX39Wqub9VhVbCFW/eIoK6b8OtR/RmoIznk1zPR2Q="
   },
-  "org/jline#jline-native/4.2.1": {
-   "jar": "sha256-LCOQFScOoAAxVm/cI51rQmBa+vTP72wrNKw/LHqjQ8o=",
-   "pom": "sha256-lZGbL9C3p1AQP5IfINDunwHuf2sbfWzQU8XgjMnKYSk="
+  "org/jline#jline-native/4.4.6": {
+   "jar": "sha256-lFINp0rSRTwOsbBBJWyZykGq93edKHPE4lHnJrr36VY=",
+   "pom": "sha256-7sqw9fmE2gt32/swoYZ8czPx0NXgylWdnYSkhqIsZJ4="
   },
-  "org/jline#jline-parent/4.2.1": {
-   "pom": "sha256-fqGaOOSQX4Nqa1Sor2HNi5u1yIhrEF5Pk1kX4kXZd70="
+  "org/jline#jline-parent/4.4.6": {
+   "pom": "sha256-zJzlerTqqqwoXe8ekK7AOwDHSYmztTgPE/ktuVNBvGk="
   },
-  "org/jline#jline-reader/4.2.1": {
-   "jar": "sha256-PhV5yu8GFYTgK9fBtKb4eztnZ4Gc05TUJf8OY5kJ9uE=",
-   "pom": "sha256-hQNQxfP9xfuf7rESHJPYwDHomcK+0jtwqVjIJ7T7kfA="
+  "org/jline#jline-reader/4.4.6": {
+   "jar": "sha256-5q25CpdLDLZjN0uqeKtVWUO7NuqC0tAaek7+B70JLgk=",
+   "pom": "sha256-rH5Hyes1me5VQZlEZJwX1/qIVor8dqxbkJ7+9d4ggS4="
   },
-  "org/jline#jline-terminal-jni/4.2.1": {
-   "jar": "sha256-Pl3YxTDBv71dldtTUqO3VUeLe6DOOA6Yu9XLa7qp42g=",
-   "pom": "sha256-0we1BY1TucBCSb7P0OTKSU9mC1peLT4clqewQApisPE="
+  "org/jline#jline-terminal-jni/4.4.6": {
+   "jar": "sha256-hcANaazSOvIjtndHn54RLbR25g72fLcR+BuB9YHSpPA=",
+   "pom": "sha256-fGbAr5lk5/qTcuEifdwr4GMuQ4jGxfh0j+ZHHp27c3U="
   },
-  "org/jline#jline-terminal/4.2.1": {
-   "jar": "sha256-998+scd6OVCDXmuS1KM+NbtvqvDXsoVeNEd1pAgjQRg=",
-   "pom": "sha256-n0mvzwn33v9iaEETt+Z5IuV9x+DSwapaoL1utzHm1yI="
+  "org/jline#jline-terminal/4.4.6": {
+   "jar": "sha256-SMkNGTo9VYl5dwcXU50RgB9PrHSxk9m2QpkUS9oAwR8=",
+   "pom": "sha256-uzVqWHnxkXySmuCzIzkHxYmu0cB7qWNXr9cGE0PgY6g="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -1629,10 +1684,6 @@
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
    "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
   },
-  "org/junit#junit-bom/5.13.2": {
-   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
-   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
-  },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
@@ -1649,39 +1700,39 @@
    "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
    "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
   },
-  "org/junit#junit-bom/6.1.0": {
-   "module": "sha256-SCB/lc3sO/tc5sy/GNUqzlHoFfIRBp3BbgKDslWmTZo=",
-   "pom": "sha256-97Zl5dVzsBr21DTT0kUKpbdBtoPz8QFy8etEo9DQrAw="
+  "org/junit#junit-bom/6.1.3": {
+   "module": "sha256-n11X2tz6B/ezjvz7IrBS7OGIkiod92tamORKHfencBs=",
+   "pom": "sha256-qQAAQ2EKPpDIUud5prGo63JKnzEs9ffd1XhisBDGXcg="
   },
-  "org/junit/jupiter#junit-jupiter-api/6.1.0": {
-   "jar": "sha256-UPl+uADC6Ij6ojegb1oO9EX67VVn+ZTawMK50niprSA=",
-   "module": "sha256-HQFsKC2GuCGvWz2zd7cJrZI4tUyJSzMjzRsj6lMSl9Y=",
-   "pom": "sha256-000J8MyNqqQOMC26REEyf8BF+gvV39qC0ho3IBj3i4c="
+  "org/junit/jupiter#junit-jupiter-api/6.1.3": {
+   "jar": "sha256-VV1s8g+hcQiE3QG4bMV4U5e6c+Ia2i1LeE9fGhTcr8Q=",
+   "module": "sha256-rZkJwfqIpXmyghoJGhlsRahLzQ9PxzV5kP3HPTgByKU=",
+   "pom": "sha256-qdY0faAym/EY6YeGF+ULVTfrnsPF/NCIUmUHE4MtGsE="
   },
-  "org/junit/jupiter#junit-jupiter-engine/6.1.0": {
-   "jar": "sha256-6nB7lkcIRhmg/JEc77JQN1QNWLKAD46tH8aiuvWLHaU=",
-   "module": "sha256-qxcPpDeU24cKcgzDt6LWdi3MRXcyjv2vizCOaNLH79E=",
-   "pom": "sha256-h+13EyLIt6c55oZct+WGTqwoj9IL1qP8Vjtiov8sSVo="
+  "org/junit/jupiter#junit-jupiter-engine/6.1.3": {
+   "jar": "sha256-QUVZ54u/o72y6rAJrDqx4iNprDERfCcKC9Zm2hFcXGw=",
+   "module": "sha256-Ymop8obDbQ9vNkCWRDceEqP+K/y7iB4T+CZayd6Wu3c=",
+   "pom": "sha256-BR/GXZfBXnzWRoMTaK+K/sWQsAjIBNKTr/EUx0oeJTA="
   },
-  "org/junit/jupiter#junit-jupiter-params/6.1.0": {
-   "jar": "sha256-uYfuoyBRhadvNlmjnmdQPLe2gti3vgO+S5+StxDw7sA=",
-   "module": "sha256-evPVYvC8fWUmA2HlcT5vzVVQuZcqGA1vxM2itoJM4pc=",
-   "pom": "sha256-ZOXfB1ZYuUmh2lSyEp6jHOY87fodJTEHWgBxlJnOwEY="
+  "org/junit/jupiter#junit-jupiter-params/6.1.3": {
+   "jar": "sha256-BcUc7bosBql3Bwc5HgBs7oJYdpN96lgLlKJlzhRdSTk=",
+   "module": "sha256-nsd5X0rrklePtNQ7anPDJP/yFsqXHzkQM1BziCx4oWc=",
+   "pom": "sha256-EPfoW1zlMBTJRrFMdQsJCXvtGJLsryzqBdEqq26Gd9I="
   },
-  "org/junit/platform#junit-platform-commons/6.1.0": {
-   "jar": "sha256-HZBGqxfsftr7C8eUXS5Z1xgP/08oxzS4I7UQAedp9xs=",
-   "module": "sha256-eVv++8OD8DMoadK4AUJSK65GKjkFu6ntSbe8NcQf64A=",
-   "pom": "sha256-yRmWB2BYBu8YXQT9RpVRsrShUQos6twHTbRBvXf23TY="
+  "org/junit/platform#junit-platform-commons/6.1.3": {
+   "jar": "sha256-pHdK6SPBCVRANK6ufHYs8Bf7zdE0JAO6kOCSGYS2CMM=",
+   "module": "sha256-pvEhhhY0G1mfaqApo3aMb5VqsdMhbtclDkvl15rfzn0=",
+   "pom": "sha256-paOhrslhE7HpU1RcPYxRF/8CIMVvcpPG//fTWxzTfBQ="
   },
-  "org/junit/platform#junit-platform-engine/6.1.0": {
-   "jar": "sha256-P7a+dsJqsPlP4ITj/Qo54dJeIhKZKaYbKb2AoFK5PqU=",
-   "module": "sha256-OnbyFfpzfJbOlycTqva0UYePpzOVX/IbDNao+I3LIhI=",
-   "pom": "sha256-NgVWdVmFVdSVuvtVezXukYzbF2pnUxALABtO7thfJsU="
+  "org/junit/platform#junit-platform-engine/6.1.3": {
+   "jar": "sha256-Ia1606Nb7aFjh5eTF74YM6cqcdgS+aZu5LmnuvtWM0w=",
+   "module": "sha256-cPUCCttMkVdQJUmagEsmbo/C0Ceqbnj+v6NyvjqIzvU=",
+   "pom": "sha256-UZTa0l2HiYVkaknfcb2YXo0t1Ma2dlcXCTrIoxvbMuQ="
   },
-  "org/junit/platform#junit-platform-launcher/6.1.0": {
-   "jar": "sha256-CZXm7SRNZhlsvaAZ4vh5UE0LSJce2unMPepGobMcA3c=",
-   "module": "sha256-f4PRJdcb5Z4JVD1LUGn6h9jKchyqQ9FKq+gm+x2xuME=",
-   "pom": "sha256-on93QpSA4V22Cwlf21lfULa6VylfIqXCZEuo1BitM54="
+  "org/junit/platform#junit-platform-launcher/6.1.3": {
+   "jar": "sha256-HexksfwLfEehEwKqW0032BYMBBs5bicGdwnOd1YBp7Y=",
+   "module": "sha256-YtIZijp3nFQxa76DnlFiOzpr0RHmctWG3Zo7uyIlaeY=",
+   "pom": "sha256-La87Q2C6ngc0QhDM8ptr6XA9Crxm3kEh9l2QEZ/plso="
   },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
@@ -1758,12 +1809,19 @@
    "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
    "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
+  "org/slf4j#slf4j-api/2.0.20": {
+   "jar": "sha256-fhRGSZs1lnXYqr5q8t6GuF5yrooqkywLQNDlulcJdDk=",
+   "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
+  },
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
   "org/slf4j#slf4j-bom/2.0.18": {
    "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
+  "org/slf4j#slf4j-bom/2.0.20": {
+   "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
+  },
   "org/slf4j#slf4j-parent/1.7.36": {
    "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
   },
@@ -1773,9 +1831,12 @@
   "org/slf4j#slf4j-parent/2.0.18": {
    "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
-  "org/slf4j#slf4j-simple/2.0.18": {
-   "jar": "sha256-gmi9AYpXCbByCeDYymIho3WEuhvBK6mFuDNagsZIvdA=",
-   "pom": "sha256-Pujj8RjAy41D7iyW2Q2CXGnYSSP0muShTVM6AHAkuZk="
+  "org/slf4j#slf4j-parent/2.0.20": {
+   "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
+  },
+  "org/slf4j#slf4j-simple/2.0.20": {
+   "jar": "sha256-jnAUBHhqT4chnTnUhTyG3+ToaumTdqOXSd9sCOdQIuA=",
+   "pom": "sha256-rh7kQFmIPJIXDCjkVImY+QXCoWmYKAk2ZCzjwpsZYFY="
   },
   "org/snakeyaml#snakeyaml-engine/3.0.1": {
    "jar": "sha256-C2OMiAYRIhXgLljpXL2emmnUvVQJkfR1U9BTkZmUzJQ=",
diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index 66385ae97bcb..40de0cbbd26f 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkl";
-  version = "0.32.2";
+  version = "0.33.2";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "pkl";
     tag = finalAttrs.version;
-    hash = "sha256-7z2vFfFaZD2APcijl9AWepD4YmJ/YKyDJ6T0KTbPbAk=";
+    hash = "sha256-D2IeqzcjP0UNs0OwZWsXn3HC/E5x6Jlm0wV+e0UCDFg=";
     leaveDotGit = true;
     postFetch = ''
       pushd $out
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # Nix's Gradle init script realizes archive tasks before processFiles is
+    # registered. Refer to it by name to avoid passing a null task dependency.
+    substituteInPlace libpkl/libpkl.gradle.kts \
+      --replace-fail 'dependsOn(buildSharedLibrary, buildStaticLibrary, processFiles)' \
+        'dependsOn(buildSharedLibrary, buildStaticLibrary, "processFiles")'
+
     substituteInPlace pkl-core/pkl-core.gradle.kts \
       --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
   '';
@@ -89,6 +95,9 @@ stdenv.mkDerivation (finalAttrs: {
   preGradleUpdate = ''
     substituteInPlace build-logic/src/main/kotlin/pklAllProjects.gradle.kts \
       --replace-fail 'failOnDynamicVersions()' ""
+
+    # Collect platform-specific tools and skip unused, unavailable artifacts.
+    gradleFlagsArray+=(--init-script ${./update-deps.gradle})
   '';
 
   env.JAVA_TOOL_OPTIONS =
diff --git a/pkgs/by-name/pk/pkl/update-deps.gradle b/pkgs/by-name/pk/pkl/update-deps.gradle
new file mode 100644
index 000000000000..c690e14cff21
--- /dev/null
+++ b/pkgs/by-name/pk/pkl/update-deps.gradle
@@ -0,0 +1,24 @@
+import org.gradle.api.artifacts.VersionCatalogsExtension
+
+// Only used by Nix's dependency collector, not by the package build.
+gradle.projectsEvaluated {
+    rootProject.allprojects {
+        // Neither artifact is used by the JVM CLI, and both are unavailable
+        // from the repositories configured by upstream.
+        configurations.matching {
+            it.name in ['muslSourcesTarball', 'shadowR8']
+        }.configureEach {
+            canBeResolved = false
+        }
+    }
+
+    // The protobuf plugin normally resolves protoc only for the update host.
+    // Keep the lockfile usable on all supported Linux and Darwin architectures.
+    def libs = rootProject.extensions.getByType(VersionCatalogsExtension).named('libs')
+    def protoc = libs.findLibrary('protoc').get().get()
+    def protocPlatforms = rootProject.configurations.create('nixProtocPlatforms')
+    ['linux-x86_64', 'linux-aarch_64', 'osx-x86_64', 'osx-aarch_64'].each { classifier ->
+        rootProject.dependencies.add(protocPlatforms.name,
+            "${protoc.module}:${protoc.versionConstraint.requiredVersion}:${classifier}@exe")
+    }
+}
