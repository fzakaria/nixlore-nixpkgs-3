From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] keyguard: 3.15.0 -> 4.0.0
Date: Fri, 18 Dec 2026 01:56:24 +0000
Message-ID: <604029.patch.93fd0f39bd64@nixpkgs.nixlore.dev>
In-Reply-To: <604029@nixpkgs.nixlore.dev>
References: <604029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604029/commits/93fd0f39bd64e7049894f47c6fbf09b6eb1b3f72
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218015624.fdibP_TnrkI8VSHtFan7wqZvpcrEspBgYOBFwrSKpas@z>

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20261228
Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/ke/keyguard/deps.json   | 1197 ++++++++++++++++----------
 pkgs/by-name/ke/keyguard/package.nix |    8 +-
 2 files changed, 743 insertions(+), 462 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index d79319adcb99..01959a29936b 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -2023,13 +2023,13 @@
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
    "pom": "sha256-yRq1qlcNhvb9B8wVjsa8LFAIBAKXLukXn+JBAHOfuyA="
   },
-  "dev/detekt#detekt-gradle-plugin/2.0.0-alpha.6": {
-   "jar": "sha256-/bA68yvECfp4zomu3+mS5fIUVDUgfM0b9OASAGVN7Ik=",
-   "module": "sha256-o1CWRZEOzjM66YFgJt7DfE9NBK29CZib5/qp6evp/YE=",
-   "pom": "sha256-x0pao/ARfEw3WesN2iz1BxiSJ1Iyo+/NyvPWTuFxQ5U="
+  "dev/detekt#detekt-gradle-plugin/2.0.0-alpha.8": {
+   "jar": "sha256-i7CwS1yMfvqmX67aG5icPnw/xFw/eMQbeJbo78fs6r0=",
+   "module": "sha256-QLmJc+06VIsG/flPXDe0vTMin0Q6hgcKsFVqRAJlYBQ=",
+   "pom": "sha256-7vLu72gBOCdaQXWIYmxHT+Ib9QYwE3otViVz6/jm0nM="
   },
-  "dev/detekt#dev.detekt.gradle.plugin/2.0.0-alpha.6": {
-   "pom": "sha256-K2c3xXdGi1oOwv81nHeD9CJMOOeUdbRkqVYz5W4ownM="
+  "dev/detekt#dev.detekt.gradle.plugin/2.0.0-alpha.8": {
+   "pom": "sha256-LHktyv1dQS7AgDomwZzxvC2DOOqd+NQx1mev16bhYHE="
   },
   "dev/drewhamilton/poko#poko-annotations-jvm/0.18.7": {
    "jar": "sha256-5U2qgc0DiSljOuxZYGAi4eqjQyo8pnNJS78a5V5CI00=",
@@ -2058,19 +2058,19 @@
   "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.67.0": {
    "pom": "sha256-2vAtXwxdFR9nG4GI08/n1z2T5/FBpb4oNgmgKYm0SO0="
   },
-  "io/github/detekt/sarif4k#sarif4k-jvm/0.6.0": {
-   "jar": "sha256-s6yW3ZesuoMY2+JvakMtbG25HEbHgIBeiSi4ED5XY9w=",
-   "module": "sha256-Lf6fe4j3KOGtSFq5cXrwalWeAl7NXwGb6LUy6TUrmHU=",
-   "pom": "sha256-i5D8N0XwCPUQiGznB1Ofa7cbvdG3yduP0dsK5WahwK8="
+  "io/github/detekt/sarif4k#sarif4k-jvm/0.8.0": {
+   "jar": "sha256-t6nJJikjyJQPsdVRnEnfz2jmtwJwHBjAWTXh+zjIW74=",
+   "module": "sha256-Mu1ULhWQLfZue3bIlBsbvoOhxz9hYsxr1Ef8ncLDkcg=",
+   "pom": "sha256-xAXyaJYT1m6gOWTE54R1iOj+isp6rN2RZXzI0yY9Rko="
   },
-  "io/github/detekt/sarif4k#sarif4k/0.6.0": {
-   "module": "sha256-aK4T0fQBTLjEZUdLo/GgJGAWo0VcJV5u3udUjxUPqMU=",
-   "pom": "sha256-QFP71kaAT/u2ebMSGQGyI+3B+OQbNcp8KR4qjc2pwsE="
+  "io/github/detekt/sarif4k#sarif4k/0.8.0": {
+   "module": "sha256-xBp5jwsrx0s6GWdumMIT0SPDBOLGWKxGdeoq3M8xawk=",
+   "pom": "sha256-JQ5nnQ00CyIfRZXR8YmwjIDwDCpZh1qzzrHufb4WH8g="
   },
-  "io/insert-koin#koin-compiler-gradle-plugin/1.2.3": {
-   "jar": "sha256-rca8bteK/JSweK+etkTgzOU67P7sCAw9kidXfvoZdgQ=",
-   "module": "sha256-/xFsKYbVtfOwg02gudVZ034MevuG+5zJC4nMu4OCQzI=",
-   "pom": "sha256-uZ42HgkVL2seeCxFnlbkCTJI2Aq/ZPHjU386gu8S+Fo="
+  "io/insert-koin#koin-compiler-gradle-plugin/1.3.0-Beta1": {
+   "jar": "sha256-ctiPA3rjmeu670IwHCd6jnWhG1A+HfaYOilD8e1jgu0=",
+   "module": "sha256-7nD3SZ8Hu3+FDkMY+bjg5mxh954bPZwveeiQa+RQ4Gk=",
+   "pom": "sha256-gldep6YTvmZxnGjOAzlzVam7ik1lSLzdxrEvNj4pgZU="
   },
   "jakarta/activation#jakarta.activation-api/1.2.1": {
    "jar": "sha256-iwoPUvqLBcVDGSGgY+2GbvqkHa3y46fuPhlh8rDZZFs=",
@@ -2311,12 +2311,12 @@
    "module": "sha256-iyLfZwQCaxK4Fa5nlCK7VbCKz5XpvUq1fLXNbDZ32+g=",
    "pom": "sha256-6XRmpEpUa1DbiH1toTnfbtbnNhnAaB5l0FTWj6jLq2g="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21": {
-   "module": "sha256-57xh2r1DgfSo9Tx74wv7XMzZca8n1Vt8ObCjeyi+8k0=",
-   "pom": "sha256-aoXA6P6zVYbPvHI9+liIIMmQOreGXWZ6+AQz07jWE/A="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.5.0": {
+   "module": "sha256-eayA+S5ldpHZqoQOzy4LAYLMrZva0fIdgjqdby48vA0=",
+   "pom": "sha256-6pzqEhwv2GtbrWK3PO75MvfqoRlx9JqjjeREpn16zlM="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21/gradle96": {
-   "jar": "sha256-F7fTXlPiP0gg4PufOtcferRjlw1ovNi6f41xSYtQOV8="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.5.0/gradle96": {
+   "jar": "sha256-pVL5VMN6skQ2xYkEOK/drQfoVBMfFeHM6MriIl1RmW0="
   },
   "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21": {
    "module": "sha256-MJC06HMFTNwpmRrpTJL6Ra+0wUXUYEQdgDuvbvFlu7g=",
@@ -2325,6 +2325,13 @@
   "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21/gradle96": {
    "jar": "sha256-RKB7kgPrLHXOstMzJ/ibmR8tNQlalqDxwiSgEsVGU2c="
   },
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.5.0": {
+   "module": "sha256-T/b+7YiICIbPTiXLHTRSJ1xJaWELTBd+XCpu2CdnU0s=",
+   "pom": "sha256-/zz2IDzjT6M8f/WRsOyQEq1Ui0jK22XtuI5ObEZMxag="
+  },
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.5.0/gradle96": {
+   "jar": "sha256-zfyFVN5Yq+D2yxuVAuPe/ebsm07y2w2FPb4bSJOoCBM="
+  },
   "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.4.21": {
    "jar": "sha256-I96HZATQXwjsQL0fYoRZpvQhTyPoIDP773C5m3HSR78=",
    "pom": "sha256-pc9ZG3isfe+Dueh+A6+/9HITa+NH8Wrj5j5Lnr2ozgQ="
@@ -2340,10 +2347,18 @@
    "jar": "sha256-+RckmZf+SNHrEgSQa0yryCML8yodn7OF5SMRrKpuvGg=",
    "pom": "sha256-Ssn+OicGn5rYfcNu3hX8BjNWY9SuRvrAmha7CQ4WA4w="
   },
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.5.0": {
+   "jar": "sha256-E7xQFcs/EqlPegNAJG2CNo1tQwqr5Llws37BLKXDwdk=",
+   "pom": "sha256-OVv8UzoO+H2xA0z2mCVY2spj6Q7DeGXlQRk4WZvdiZg="
+  },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.21": {
    "jar": "sha256-xc1qSb0HK1Ka4QgJERwWp6oPkhR+ldKINUAX/WV5lGE=",
    "pom": "sha256-S5CeQtVSQlICeNU5fsoe3ViSH+EolC7v+VptonnC6yc="
   },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.5.0": {
+   "jar": "sha256-aAd+SNpv6OvK8DNx634LAQPnUlboo39Xtg/Y5I0+a3o=",
+   "pom": "sha256-k4TdYDZXtgYm4aHbNIVLEV5KBtiYrsHyXq1Aq7tsA9c="
+  },
   "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.21": {
    "jar": "sha256-nnG6ibbSbkagh9T4tkvC8Kd0KC6nefwIsmUn0KgNT+g=",
    "pom": "sha256-nZtGJ9W3u4YxRXBhJ18hUk2HS4ZVUK3exPOwKdgmWBc="
@@ -2364,10 +2379,18 @@
    "jar": "sha256-dc1ZVkBWl1WeaSXrxYCESaLhIALU8BcnUoGtPUwMeYU=",
    "pom": "sha256-YZ0XyIUyGUnqoWevCELK2Peqg6SpyhBR5d4E0RpsD0A="
   },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.5.0": {
+   "jar": "sha256-A9GcUaQN+YPDY6GRhMF2xGFZ+Fs42A9hWLuvbrKA5vo=",
+   "pom": "sha256-AIWBeFcpi98PDT2tiYehU6N9ZqgUji+rV6PhDxmahzg="
+  },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.4.21": {
    "jar": "sha256-CVkDxMRxO/kaVi0ibXugRkz1Qk52NC1Ife7ElEUasps=",
    "pom": "sha256-wvGAZfoY9eku/xTzQCnk9wBSARBwZVEgeWrbznFnrWU="
   },
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.5.0": {
+   "jar": "sha256-COnsvwpG/QKo5pNtY+wH3q2WA8UW+/NliiB+hiZmbkc=",
+   "pom": "sha256-i/DfLEsuwj3h0otB1kVvWoiqhu2VKp3KNAGbgsxGWg8="
+  },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.21": {
    "jar": "sha256-ez7yRnTlvP/K38TkMgLqMUGUk57LzdkKR3Cy8bBODQc=",
    "pom": "sha256-lSNqOn6ZU1ReL/fG3A6n/+snVgAA8gq+idxTeQ/sPH4="
@@ -2376,6 +2399,10 @@
    "jar": "sha256-XDhrD6KHWESXsH1ir5VOMNBZB+bahnIhEk0LuTaYm70=",
    "pom": "sha256-sPa4ejXUvnrgblVO/bJh6kvF1Z+igsI+4oBh0wgF3dY="
   },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.5.0": {
+   "jar": "sha256-Mz9kHayOsTYVI6p8x2aCpHyAu5aHRIm574G9Rb8oavM=",
+   "pom": "sha256-KBR4QKmSaMfyZufcqV6uqcpc3bmDjOtp8Pr/iJHVlgY="
+  },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21": {
    "module": "sha256-uK4cnuWXYUXU/XklAS5WmeLfXff+lhO6xB1ZQEpY6BU=",
    "pom": "sha256-KnfqRcIebOBqzp8lEW2YnpCQjaROtwH/ftp9vNunshk="
@@ -2383,15 +2410,31 @@
   "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21/gradle96": {
    "jar": "sha256-Q7jHPz5PEjsaXkvI5ivZsljfqEEp5lZL67A8X62oTSM="
   },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.5.0": {
+   "module": "sha256-aqCQ8+XuRd40trEKptMTRDDMJemU5KLf1N7t4gyXmP4=",
+   "pom": "sha256-/CY2tqBeMqIBwd/uYluYKOh0euKaerTmWpT1CFDCniE="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.5.0/gradle96": {
+   "jar": "sha256-HSOt0XSOxJQQljBOMaATZ4qpijUrn7qbjRkSnE23drA="
+  },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.21": {
    "jar": "sha256-RVnZLFwXWKPh7FcogisFmy60rr7xPHAe6Gx2iKzxZNU=",
    "pom": "sha256-PG7/IWbrRqhHS3vMyqfRylB0JgyGbMS7K6NnghanvBU="
   },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.5.0": {
+   "jar": "sha256-VCDa+PHHe+C3c2muJbsjfr4nzQ9ToZXyvwAIQLV1WD4=",
+   "pom": "sha256-giS4LlYdo/S6Ih29nfUYRMEJcTmCQ9ODaEohQJvBgiY="
+  },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.21": {
    "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
    "module": "sha256-3dK7jzGafEaLovtaQEt5XGngZr1a0tVltHuG+iozdgY=",
    "pom": "sha256-fN1ptF14bsCXunuUbNvH1ac2SG8/WnoY9DGuhsyHIjA="
   },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.5.0": {
+   "jar": "sha256-FrrBR2ctZpTPgHPx+Qod0k7+k87TJl/lRxUL9j13TmI=",
+   "module": "sha256-VT/A0yJDryG2Ug0kvZOgHK+BPKYM/2q2mgEr7/5eDA4=",
+   "pom": "sha256-HbMSvzqDfUf4/9jbcw1MvTpj1J+ILOwqk9WZDx1JXuU="
+  },
   "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21": {
    "module": "sha256-pBKuyru0DH7S+tUxHQEU1MoOOpaQZYrTxMrtYZ5ADZQ=",
    "pom": "sha256-ITieEcdO3FUrBhW7y5bSRz3O2SYX6qtZbY11V5GPbhc="
@@ -2399,18 +2442,37 @@
   "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21/gradle96": {
    "jar": "sha256-0KEZEpNsiAHxdzpH6PxRg1pqtWjXPk4dGIKBlVp/V1s="
   },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.5.0": {
+   "module": "sha256-HO3oZRFtTQWXNuNzxeXTxuOgdfiAMvbaPPotsLY6hJM=",
+   "pom": "sha256-LWgpYX+aHePDd5otUi/XNegbSXrNTLFl0UFClavXjeI="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.5.0/gradle96": {
+   "jar": "sha256-DAVLWqAWm9+XZ/4sBfZJvMoXgncmDr3I24nf67+42e8="
+  },
   "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.21": {
    "module": "sha256-BPanOiw0IXrDFZm47V/yS4Xr1BDTIkLrJ5ZceyE/VsM=",
    "pom": "sha256-YkwMhps/zxZlr+ycXFGoB74KjJg5MeuxiFSN3NsFV4A="
   },
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.5.0": {
+   "module": "sha256-OeQy6gNJe1o0hkDgZvWf/iwtI1uDga5DFk0yi+xbOhI=",
+   "pom": "sha256-glfKcefd/o330ZTnA05+GPTI2S07pB67I8AybMxSivY="
+  },
   "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.21": {
    "jar": "sha256-YuvjL89pYAElsoOI8KgHgSdnhNkOFNMzu9UIC0gHIgw=",
    "pom": "sha256-GGpTzm8hjkNHKAjcMsq2J+GcFE3yUXOYeUvbU9LfFKA="
   },
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.5.0": {
+   "jar": "sha256-yDTT7qliJATm0lKUronJjtzWvi7R95ba3p/ZG1a8qfM=",
+   "pom": "sha256-OtrBW9A9JbdFkgeQVR1CoT4PGbjA/ApmO7iIsdbjio8="
+  },
   "org/jetbrains/kotlin#kotlin-native-utils/2.4.21": {
    "jar": "sha256-4YWL8ftbuxc4xPoPnPtQK5Ecq/MTpd5MrmhtbFDXSBQ=",
    "pom": "sha256-mIIVYRPZb3kREBpyHM4q3v4sjZrMiET7Y5e4UjU42zc="
   },
+  "org/jetbrains/kotlin#kotlin-native-utils/2.5.0": {
+   "jar": "sha256-6aq8ohu3yUIs2Qhn+rQubd9AvE2DJTUKrYFVgHWfOoo=",
+   "pom": "sha256-ckkpqgFC/hsNRnpW64u8E13L8aH/ITD+R3KWPOSAM/Q="
+  },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
    "pom": "sha256-V5BVJCdKAK4CiqzMJyg/a8WSWpNKBGwcxdBsjuTW1ak="
@@ -2450,12 +2512,12 @@
    "jar": "sha256-8AvAU4ZdfChk4mCHzlC2Dui90w+aJSiQ0ho04105jxc=",
    "pom": "sha256-+d5oz0nzViUv5K+RhfHdOipc9sojbaA0Uqg1E+Ij2/w="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.4.21": {
-   "module": "sha256-0jYPNTq5rE3IS/vIyaHTntabqX61fGhiUhPoZ7ZlSrw=",
-   "pom": "sha256-jxY5Ij4YCWkq/zt2c1ovWBj3Gd6w+/iZkb8ooeq/R54="
+  "org/jetbrains/kotlin#kotlin-serialization/2.5.0": {
+   "module": "sha256-A+LKtWiF9yRuu+KstEEcQKFySuZy1Heiukmid0+A1dE=",
+   "pom": "sha256-uVs7i30kD8fsApJrD3rDZi6tWsc7g4toydF5dGH3msc="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.4.21/gradle96": {
-   "jar": "sha256-9bb1/fZOx65XFoFunne6qe2mrnYpHKF7OP5CQemarTw="
+  "org/jetbrains/kotlin#kotlin-serialization/2.5.0/gradle96": {
+   "jar": "sha256-0U508lQIZYYM9YYe4AxEHKAlaA9L//s5IHKsxzDCI4g="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.2.10": {
    "jar": "sha256-z5XszGzHhN/0ed7guINPNYS5MpLMXZGXLoL117nhPjs=",
@@ -2477,32 +2539,48 @@
    "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
    "pom": "sha256-smsctkgAAVGdRlBYbNxgVOotLUhv8zJDHFQ+uPdvQc4="
   },
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.5.0": {
+   "jar": "sha256-TcXsVKkkwNZtb5GOZ6oopWknWmTN/aqxEGHJ65uxa2c=",
+   "pom": "sha256-KQ2FcZQ926A7YgoFwLWNOICiGXmxr/nRdERhAisbEIY="
+  },
   "org/jetbrains/kotlin#kotlin-util-io/2.4.21": {
    "jar": "sha256-WCEXXyRXjKjx70BbyYKzZo8/QPGl3Si7MoPdUhWpItE=",
    "pom": "sha256-oW+JiqjGhtwLg9VWrErez8rbtmYspUf8p4Ar9TbW09M="
   },
+  "org/jetbrains/kotlin#kotlin-util-io/2.5.0": {
+   "jar": "sha256-pcmZ3Iaf0hzqyYLTMz6zI70ACaSVGy1cTeYDU/D5THA=",
+   "pom": "sha256-D6PtXCdLc+Y6ZMRjBYFtIjeHoFLaBU0xZy8jCn/VfDI="
+  },
   "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.21": {
    "jar": "sha256-pH+IO4L8O5n+PWZkmLIjEmKK+1zBubJugYgXW+LaYGA=",
    "pom": "sha256-oPfzFcn2C1NFjMHgNKfFXhdhnOfbUdtD77fTzay7XGw="
   },
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.5.0": {
+   "jar": "sha256-toNliuMQZKasJ/vtNZXoNH8BIlsHDaQzfJ94HF6EpOs=",
+   "pom": "sha256-bibQtBc2k8g+fKomgP2YcUHHcST6+Y9h5CMG5fPfHDg="
+  },
   "org/jetbrains/kotlin#kotlin-util-klib/2.4.21": {
    "jar": "sha256-8B951UlolB36g6Ulrhc76TRgu4WwvyzJ/wb26whkaR4=",
    "pom": "sha256-l7WUld6Sx4nGlj5OcNVUXOzNLw+rZ9fOcvfFqHuUgDA="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.4.21": {
-   "pom": "sha256-wlAEfbHLq28NgBxEYVFyiSvTiSqpvJzI757KpBSf2mc="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.5.0": {
+   "jar": "sha256-kenNdzTypPhChyyvJx3c75oP6h4Ri90mpHJCd8IEBhM=",
+   "pom": "sha256-TYdf1LR44eRTJnj2eg5yKTpb62ttwOfKtkTVLWKEPWU="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.4.21": {
-   "pom": "sha256-Ka2cRuja6OehDnc1stRPXAHEXsTkOnW9oUhnyL1ek3I="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.5.0": {
+   "pom": "sha256-807lHGGUYXhhGz7r8oMYt90u9SGikXc8mXbFjD/fh/w="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.4.21": {
-   "pom": "sha256-L71Z3lSN3bCYKO05UhvenvPBwFNo1wxL4i8zXHwraCU="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.5.0": {
+   "pom": "sha256-m5S4OauLdavqdFpEIclhUzcDQmT8gc0bXVdUAeRax7k="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.4.21": {
-   "pom": "sha256-+sDHd6v5ajUkjPTv3OaFLTPl0Q3vlJDDDsavSycrD1o="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.5.0": {
+   "pom": "sha256-jVO6pZkGi7tIzjCny3zPhpJ05i4QPXXNsaDLjzwtutc="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.21": {
-   "pom": "sha256-jY3g+l3UAlw2qxUVEmOLNBEYRurCGULBvhkgH/4+vPk="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.5.0": {
+   "pom": "sha256-NT1n+NVhWbE4MWKARS3OVBkAxrPbFcYsUrsNGzk9HIA="
+  },
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.5.0": {
+   "pom": "sha256-L7SWFZeg3xD+/sSgGjAMDegxEmHlP8AfSoyKx2AhgHY="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
@@ -2524,27 +2602,65 @@
    "module": "sha256-rVNANKlTtOEsvuuHTGat+LHKFN8V/g0uZUeqNOht/so=",
    "pom": "sha256-dw8nk9BeKwJ7nHmZOOwdLU7xQc5YGceAwyw5lcrbCkc="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.8.2": {
+   "jar": "sha256-PagF6dov88sRn3RNzRHeahjjKluTNRjxdBi6V5XPp3U=",
+   "module": "sha256-zLwAxm9EwR025LLI3him8gFK409V2vIarbRpXuB5qjs=",
+   "pom": "sha256-FRY1+uo9dZloCkuDrXiLcAAmFtXFdnSdh+RNgxM3iQU="
+  },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.8.2": {
+   "module": "sha256-Rr6OR2rNrlReNYRmWuWDzEqYr8YU6Ms9DGTI1Puvk7o=",
+   "pom": "sha256-VNISwY3EmqVjNq7MgqP2u09ibxRiS0xZ3WQQifP15e0="
+  },
+  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.8.2": {
+   "jar": "sha256-YQdwzIVe3xxX2fzXxp/QQK9Xra+INFBfkYBd5oB4PRM=",
+   "module": "sha256-CwPCv3wseY6naj73f/gPOYVNOFhBsefR/jbFxQpRXd0=",
+   "pom": "sha256-4gGfv0x3cnzBGQLazKfnHBBtW/ALFBrnUqYZjakVscg="
+  },
+  "org/jetbrains/kotlinx#kotlinx-io-core/0.8.2": {
+   "module": "sha256-5HEw0i3rmVYcjoMa96o4FP0ZjjMKCm0RbFIVN2j9ocE=",
+   "pom": "sha256-yXvIo+dC1U/J2Vp2EfeXDYVTrM4zvhdfGnyCEK5sGiQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.8.1": {
    "pom": "sha256-APNVWudiSFHGfbEsMIvJziauMnzw1yR2akAeW6AGCMc="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.8.1": {
-   "jar": "sha256-NWW21NeJv3BoPEVWaUQof8HY3HXCPZi9h9AQWcx28rM=",
-   "module": "sha256-++GdWIrX1fZGZmaCA0/0Tglo0iBx/mzPn5ngPHpe+lc=",
-   "pom": "sha256-RGZV6NQ4KL+7OHzp0VGpNxowkrSLkJ6AYGtT/FiXnig="
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.9.0": {
+   "pom": "sha256-bX/zZcDvHNN2+1SxoWyAoh7Vj+tGwz80ULbPIuKxNT0="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.9.0": {
+   "jar": "sha256-Hwr6FyEQ5FpyMe8bRK6P2Eweuv+W8/w61o74xIEgtZw=",
+   "module": "sha256-cMh+MWGSq3cpqmOZIgKQ98jZ/dTZNC3J+cDkKFarNG0=",
+   "pom": "sha256-hxkNQ05icv7WBa8PztFfa8CC2KVQQMUZjm1LLWovysI="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.9.0": {
+   "module": "sha256-jNEYEwvyIIAgKeI5l0oz0nL00COlYQ9Vfs5rD4mV+J8=",
+   "pom": "sha256-lTt2Dcs2Ooqgz+X5GMPd0SRmh4XZGKw/QAsZGZasrJ0="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.9.0": {
+   "jar": "sha256-mKuxMrA+EbgDGNRTUOyeu7VFPSZQXoEzG/LupxQ7b74=",
+   "module": "sha256-Ulyljv7R1umPyqpU1SVREZDtF7uOVnP4TSiZnwi8Zbc=",
+   "pom": "sha256-s3U1BAhN78b0c6JYIz1gPtoTPEe40oYs/olDHNKcxfM="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.8.1": {
-   "module": "sha256-eL3oMFSUrxs445ZrUleskINAFkk/i60hm4iGx/vbJdU=",
-   "pom": "sha256-Rz8Ko+Sheqt4YNykkNxC6rthJPHSlT5qmVoIcX5QxxQ="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-io/1.9.0": {
+   "module": "sha256-vcVd2t2bARaFIanBk+KDkkGLOdZKalVdDbw163Jpltk=",
+   "pom": "sha256-qLTanfNROjgysRYUhPrwPiKCN05MsOWvy1LLqX1RhOE="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.8.1": {
-   "jar": "sha256-h2nlZHVX43AJGcMtUI9cXa1TxdgjTNEIRjVPvP8UqiQ=",
    "module": "sha256-uZHLSTQAwdlgut+oYhcVjGN+XsqIgbIM0BJbtOz8+DE=",
    "pom": "sha256-1mXWtB/gWPZmpvOGrS5JzBAe+P0u7+/vy8ER6R7oJDY="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.9.0": {
+   "jar": "sha256-2UzDTK45JGoa90/aY/nEgSzhIhbvZB1fo7u7U5ppItg=",
+   "module": "sha256-u634x2urP82I/ORbO7tj37FIfzgCHhvdg7+5MQ735po=",
+   "pom": "sha256-azQzwqqesmYo26vxbJYzTKqzD24HcQ0Q7n+HkGznMN0="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.8.1": {
    "module": "sha256-f33wBUM932BPUqq9avsh65YJMZfLS90Hk8SEydPEtnU=",
    "pom": "sha256-x3AMmcg94CtGVBo9fktps4h0m3wPV9zrRU0UPyzYens="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.9.0": {
+   "module": "sha256-T8E+xBK3uaIToX39qjNkV4Ab4W/BZa2GsLcxT9CW5ww=",
+   "pom": "sha256-mUGX39Wqub9VhVbCFW/eIoK6b8OtR/RmoIznk1zPR2Q="
+  },
   "org/jgrapht#jgrapht-core/1.5.3": {
    "jar": "sha256-oCajRSMobhv1EOS9RiWTXjyXzg/EDhiR9CYjCfO2TD4=",
    "pom": "sha256-gDu/oYzzyZwI32w0Wv+Vqk++xON9Qkva2RStJF8/bVM="
@@ -2556,13 +2672,13 @@
    "jar": "sha256-SamJjaN1hlk4jxMzxTzK22+9FCp9GKp7GjNXcJBoQnk=",
    "pom": "sha256-Fge2IOHytOGg9IkQELNJCx+0qD5xOsTTiwjcLGf6PlE="
   },
-  "org/jlleitschuh/gradle#ktlint-gradle/14.2.0": {
-   "jar": "sha256-WMxIGwe7rddf1+c87DS1dzwp0WM8JW8qI+bmeARyeNw=",
-   "module": "sha256-eC0XPhFJbSQU8FGQyGT3h3XwKtsGiZzsL+720Lewd7Q=",
-   "pom": "sha256-tmalHcI4zwIjXaA2Cf+5OQoCCL6Oda4LoApZGN5mWW0="
+  "org/jlleitschuh/gradle#ktlint-gradle/15.0.1": {
+   "jar": "sha256-otJ3KERaBgXHcjh9kHSUOXlRs7S8W7atQ2Nh6a6mynk=",
+   "module": "sha256-mGf4LRk1NffOyx/dncp6IzY6m/REpw9W3BaxVgiS5Vs=",
+   "pom": "sha256-LO0x6r75HajuA+wb+vCYUtwHEvbT5aCVqgdeSbNDrXA="
   },
-  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/14.2.0": {
-   "pom": "sha256-kSTjQ0TcqavqHihhioOjpxTtj6GT2skL9zVhruF3z4s="
+  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/15.0.1": {
+   "pom": "sha256-qJZsvFROeyUuziCRJxPu1UK7Bj/02+0qIUs+WUZZKFs="
   },
   "org/junit#junit-bom/5.10.2": {
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
@@ -2837,16 +2953,16 @@
   "br/com/devsrsouza/compose/icons/feather-macosarm64/1.1.1/feather-macosarm64-1.1.1": {
    "klib": "sha256-FYmgRSzQChrUGX7sd50Ikwp5cYG68NzMh8o1VbEcMZc="
   },
-  "ch/qos/logback#logback-classic/1.3.5": {
-   "jar": "sha256-nWi52vL7uYoJsEReDGSsMJ2dDhVraFELY3kTl8l+MuQ=",
-   "pom": "sha256-7HWshxo9E2HbsPjbbSUDW6uJpeqXPxhKse+pHO7oRsU="
+  "ch/qos/logback#logback-classic/1.6.8": {
+   "jar": "sha256-P7Yjo90gvMAHkGFhZaDVO0Czp0B9eOVtmFrTp70dLvA=",
+   "pom": "sha256-kjEQB5Hown8WkEQmPmfEgrjnuogWMXmojlu8MKf847E="
   },
-  "ch/qos/logback#logback-core/1.3.5": {
-   "jar": "sha256-sfDsOT8vW7rx3sthYk3hg4ZjTDGX6e7WnRwSNN3XVvM=",
-   "pom": "sha256-HgdGJT8D995vW70VQzaqTXWGlCEPac//bo61+O/DVSg="
+  "ch/qos/logback#logback-core/1.6.8": {
+   "jar": "sha256-3FmnMsP8tguaXfAcRZpwX8z32+O0hYJnJl/8cnBmhfo=",
+   "pom": "sha256-r+vpSYb9GVhYst4lMDwpaqp5maJIll8fh45AFJfTu90="
   },
-  "ch/qos/logback#logback-parent/1.3.5": {
-   "pom": "sha256-EYAKLQpLzUQpZNpWHBGhHxbkS4n+prEKiRoQkigHn1s="
+  "ch/qos/logback#logback-parent/1.6.8": {
+   "pom": "sha256-HKtphCHbcBJ/f0Nm44/wv9DHOV2K4Ip4KikaUWGlMtI="
   },
   "co/touchlab#sqliter-driver-iosarm64/1.3.3": {
    "module": "sha256-qo4i4sSFXWwDbw6Lnk8qEm5zry72ePxwtWyuA6vuZfQ=",
@@ -3127,6 +3243,16 @@
   "com/ensarsarajcic/kotlinx/serialization-msgpack-macosarm64/0.6.1/serialization-msgpack-macosarm64-0.6.1": {
    "klib": "sha256-+f4SaDSe6lz+HJrog++J/HoZ7fpos1CADKL7UmL1UmE="
   },
+  "com/fasterxml#aalto-xml/1.3.0": {
+   "jar": "sha256-qnz0dUSEBLH0ilZnRU7fg7YLlnEZFBXO+bqonq1bCx4=",
+   "pom": "sha256-1ltXUFB44IPlIR9Q1n/Vt18pBmHG5B2FJ/+WnePK0dY="
+  },
+  "com/fasterxml#oss-parent/38": {
+   "pom": "sha256-yD+PRd/cqNC2s2YcYLP4R4D2cbEuBvka1dHBodH5Zug="
+  },
+  "com/fasterxml#oss-parent/41": {
+   "pom": "sha256-r2UPpN1AC8V2kyC87wjtk4E/NJyr6CE9RprK+72UXYo="
+  },
   "com/fasterxml#oss-parent/58": {
    "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
   },
@@ -3140,6 +3266,78 @@
    "module": "sha256-ujmAw4GOCFgtyLsMoPk7VhW/k9lWTL40Vm+ZP3T0Ni4=",
    "pom": "sha256-41EWXbe3va3HmtEc+uKLld3wZnaeimKvU0V39Q2eqWE="
   },
+  "com/github/ajalt/clikt#clikt-core-jvm/5.2.1": {
+   "jar": "sha256-RyrQQ/cxdNe5Bjxw66dDTOwdJUGX0cy4CODqjNj7MMw=",
+   "module": "sha256-JbZjgEPF9l9cqhv1IZ8BXg2ADv2wpYREvd+xoig+eNQ=",
+   "pom": "sha256-uiP5MOuK9LLYeaWWgQsMPyH3ART9hU/SPdLxpN+bMgY="
+  },
+  "com/github/ajalt/clikt#clikt-core/5.2.1": {
+   "module": "sha256-CP8Egv0jTEAmKjWO7GlW7nwTtksh4/zd1qPwsGRuUuQ=",
+   "pom": "sha256-XAOOtrKwgbEBJWQNBn8RZJRba5YV1P9ipWmNZ9rl4bg="
+  },
+  "com/github/ajalt/clikt#clikt-jvm/5.2.1": {
+   "jar": "sha256-c4HoMTtSM3+A3/8B2sgkQ+uv8jJDP0uU880ouwhl3vc=",
+   "module": "sha256-in1iWxcJ0+5QqKU9K4a+dB5d/S2u5E2lQqpo8ScjSQo=",
+   "pom": "sha256-oftQdZg3FLr14bT+ZZh7OTZx6lcJR7pc133Ka+AiahQ="
+  },
+  "com/github/ajalt/clikt#clikt/5.2.1": {
+   "module": "sha256-egi7SguJ/FOtIORoNULzKE1sIteAKDMS7uFhgS3E0f0=",
+   "pom": "sha256-CSzs2f0ibqAVmOUxF3BnqmrR56TgULDUHxMmW/1opqU="
+  },
+  "com/github/ajalt/colormath#colormath-jvm/3.7.0": {
+   "jar": "sha256-4V8E8KttoMv6QzJtEvxeWdFZIA4o1y/b8qcrRyJ3kX0=",
+   "module": "sha256-K4twPl9j1U7OTa9FAkywLzPxdnJPmgKbOR0U6epvf6s=",
+   "pom": "sha256-KluWizWcM4/VdESkag6itW784droRFhsbn91WHrp6Es="
+  },
+  "com/github/ajalt/colormath#colormath/3.7.0": {
+   "module": "sha256-CSo9wxuSRYaASHHCgRE48MSAyjoch0z0okKwZ//bJ9c=",
+   "pom": "sha256-EmzbZ7MLBwT/ykf8sJ2efpojmthR9W2flbDhjJ+Fc5k="
+  },
+  "com/github/ajalt/mordant#mordant-core-jvm/3.1.1": {
+   "jar": "sha256-cgpxe+xByVX6d179VXp5YGOG0CTDWeFfDAqZRttBNKY=",
+   "module": "sha256-spMhV94BlU9PmNT1TYXhpU32f/KACqBHF2uCzGdiGEA=",
+   "pom": "sha256-HRHI+Pw8WXQIbLAs2uEicgMQ9UNeRYXhp5koIEY8sco="
+  },
+  "com/github/ajalt/mordant#mordant-core/3.1.1": {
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
+   "module": "sha256-Ov3/g+7eYf8s9qdOdGjy+CNeEEN3nsa0cHtpVbVt8Wo=",
+   "pom": "sha256-TqPMDa+s0yk/vBdlDa9qjJuFM6ao/fi7XAlUTopdzGo="
+  },
   "com/github/ben-manes/caffeine#caffeine/2.9.3": {
    "jar": "sha256-Hgp7vvHdeRZTFD8/BdDkiZNL9UgeWKh8nmGc1Gtocps=",
    "module": "sha256-J9/TStZlaZDTxzF2NEsJkfLIJwn6swcJs93qj6MAMHA=",
@@ -3172,7 +3370,18 @@
    "module": "sha256-g+BIUZ6SabxaoUofzPplmBaI2Vwb0JLzwbz/vJMSDIo=",
    "pom": "sha256-a1y8I/7yL74ngzvzTBfDDFybP058Xj5uSYphzlny3+0="
   },
+  "com/google/auto/value#auto-value-annotations/1.11.0": {
+   "jar": "sha256-WgVc5CVTM7M0bhqHA9pb+P8ElTIob9zTFxLWJKvhEd0=",
+   "pom": "sha256-KuwW406j4BFiGgMi9PNvj5v5iLtURitVcJduieoHsSI="
+  },
+  "com/google/auto/value#auto-value-parent/1.11.0": {
+   "pom": "sha256-Wg0dcYVS6KRdzOASjRtrliP6lxqCzSRXUyM7pyCMsp0="
+  },
+  "com/google/code/findbugs#jsr305/1.3.9": {
+   "pom": "sha256-/quRkTEcPXru8rZtYGSvyA09HVLZgPsHrkPHjJh7qTo="
+  },
   "com/google/code/findbugs#jsr305/3.0.2": {
+   "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
   "com/google/code/gson#gson-parent/2.11.0": {
@@ -3197,7 +3406,6 @@
    "pom": "sha256-j2IpI3nKfBy4xoptw429HSXMihahEbXZe0WNsREsh5Q="
   },
   "com/google/errorprone#error_prone_annotations/2.10.0": {
-   "jar": "sha256-oknU0l37htQebIL8M131gBifDJ/uq9xTIz/B5QYHJKE=",
    "pom": "sha256-1oDcn1eKd6bc2ZKywyUOsWinIUzyf48MrB8GUmcQwMw="
   },
   "com/google/errorprone#error_prone_annotations/2.11.0": {
@@ -3207,6 +3415,10 @@
    "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
    "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
   },
+  "com/google/errorprone#error_prone_annotations/2.28.0": {
+   "jar": "sha256-8/yKOgpAIHBqNzsA5/V8JRLdJtH4PSjH04do+GgrIx4=",
+   "pom": "sha256-DOkJ8TpWgUhHbl7iAPOA+Yx1ugiXGq8V2ylet3WY7zo="
+  },
   "com/google/errorprone#error_prone_annotations/2.49.0": {
    "jar": "sha256-OxAD5RuK5W/b18cQc+gdFoO5fmxN/1qRURZNWbdp0Tw=",
    "pom": "sha256-YB1nPLc2zK3syKzKXUfYjTHY6Hdb5FrmvtzYsjWcnMU="
@@ -3220,30 +3432,50 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
+  "com/google/errorprone#error_prone_parent/2.28.0": {
+   "pom": "sha256-rM79u1QWzvX80t3DfbTx/LNKIZPMGlXf5ZcKExs+doM="
+  },
   "com/google/errorprone#error_prone_parent/2.49.0": {
    "pom": "sha256-cxO9siLRf/PNAq2gHD80TpoNitEhqTriaWTtKGJ5Ao0="
   },
   "com/google/guava#failureaccess/1.0.1": {
    "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
   },
+  "com/google/guava#failureaccess/1.0.2": {
+   "jar": "sha256-io+Bz5s1nj9t+mkaHndphcBh7y8iPJssgHU+G0WOgGQ=",
+   "pom": "sha256-GevG9L207bs9B7bumU+Ea1TvKVWCqbVjRxn/qfMdA7I="
+  },
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
   },
   "com/google/guava#guava-parent/31.1-android": {
    "pom": "sha256-chYh8BUxLnop8NtXDQi7NjJ/vUpTo+6T3zIUNjzlOXE="
   },
+  "com/google/guava#guava-parent/33.3.1-jre": {
+   "pom": "sha256-VUQdsn6Iad/v4FMFm99Hi9x+lVhWQr85HwAjNF/VYoc="
+  },
   "com/google/guava#guava/31.1-android": {
    "pom": "sha256-ZikplWROlVN+6XqJ6JkBcdjzwmrPmEgwp3kZlwc9RR0="
   },
+  "com/google/guava#guava/33.3.1-jre": {
+   "jar": "sha256-S/Dixa+ORSXJbo/eF6T3MH+X+EePEcTI41oOMpiuTpA=",
+   "module": "sha256-QYWMhHU/2WprfFESL8zvOVWMkcwIJk4IUGvPIODmNzM=",
+   "pom": "sha256-MTtn/BPrOwY07acVoSKZcfXem4GIvCgHYoFbg6J18ZM="
+  },
   "com/google/guava#listenablefuture/1.0": {
    "pom": "sha256-U4c8rya8HtilZ+psk5qyqqP0el4y1creld31CA0jI4o="
   },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
+   "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
   },
   "com/google/j2objc#j2objc-annotations/1.3": {
    "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
   },
+  "com/google/j2objc#j2objc-annotations/3.0.0": {
+   "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
+   "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
+  },
   "com/google/zxing#core/3.5.4": {
    "jar": "sha256-cd5diTQbX89d2J2n9E6E2CXQ4ITN8+x3yaviaw8M6xM=",
    "pom": "sha256-UCxzaK6GnxVCjAIKJDLuyd3nQ2RU8+3RgW4NSz0GCb8="
@@ -3432,81 +3664,6 @@
   "com/mohamedrejeb/ksoup/ksoup-html-macosarm64/0.6.0/ksoup-html-macosarm64-0.6.0": {
    "klib": "sha256-DMpp7kDysvVOF8EI11735lqT0ki1NIjfhecPlDYQxRk="
   },
-  "com/pinterest#ktlint/0.50.0": {
-   "jar": "sha256-7CWcpykfh4WEoEEY562sT03sVbB7sOb19X6kH+1PL18=",
-   "module": "sha256-JHpeB5x3M8H8rZ4FbHwdF8I0il9+oHInB8iWOQ1xA9w=",
-   "pom": "sha256-bJr8x4DNLeUW5qZ6PiCEuhAB7QPhSrQwdJHchnULm8s="
-  },
-  "com/pinterest/ktlint#ktlint-cli-reporter/0.50.0": {
-   "jar": "sha256-Ni2cSQth35xiTp7LbJmjSHY3Fojdb78FxvxcrGrl7JI=",
-   "module": "sha256-24NFW0zp70+nvScsM/6GdCVFIc7ZQJmme1ZZ6tfgmI8=",
-   "pom": "sha256-9yg0vTgUJ3bJltYdrEf9EMwyVISRymBFgdwDjM7Ehgk="
-  },
-  "com/pinterest/ktlint#ktlint-cli-ruleset-core/0.50.0": {
-   "jar": "sha256-BJX89fozA8QO0Xg6YiOQqx+K+0WJ0AU9Tg6nmEHQcsk=",
-   "module": "sha256-MB21fJJOZrBOXwy3M6C51pIVJCcW38bypeOgHRKvQZw=",
-   "pom": "sha256-sYu81gMdkJ6HTQWGe3HLr9Vdbm2kG2dXSC/as870NBg="
-  },
-  "com/pinterest/ktlint#ktlint-logger/0.50.0": {
-   "jar": "sha256-G5p1fnKqHbHVaYyQTLtRtJupUXB/3P/O9GvBuAbCi5Y=",
-   "module": "sha256-d6l5m0AN0Okdb9B93GC+lqHfTQofPjOs52hezvZ1KzA=",
-   "pom": "sha256-wUVdVqIjEYZVJ5A8qMWMH6iWiSIA7tACwJbk1+sbsoY="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-baseline/0.50.0": {
-   "jar": "sha256-ZBNUxtwwK0nN0eOiA0OL/+NHGtoouBh1ZEfSzWrtA7A=",
-   "module": "sha256-yUh8DdUn/dj4s7pSOPmGB122tV8FbWRQJ+qJI8rPGBI=",
-   "pom": "sha256-4bhocC3Kefu4oOyfTQe4JUFqt17xhE482GBWmTUgm+s="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-checkstyle/0.50.0": {
-   "jar": "sha256-FHdyRKIlFOCNb38uA8yijIjwU1b08WFgC9gnyWVdHUE=",
-   "module": "sha256-ham4eKDpa+S+TtaIkQzb1vA4kaLrvfm1yU7CUZp026E=",
-   "pom": "sha256-oQGO+llHcQp76bg/cFRFX05b/b0ZAELlpGU0ygZn/NE="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-format/0.50.0": {
-   "jar": "sha256-e1C6oPAwZMoG575MgaEDRqv88hzbLoAwgVc0Ib2m5OA=",
-   "module": "sha256-I2QIHvalckTeu8h8QfOpKtJl+T9TTVRO6jLKZ8VuSjg=",
-   "pom": "sha256-sbczYlKg0lQUt0S3yQZu5s1in6A9YagtAIN2e3+mfIU="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-html/0.50.0": {
-   "jar": "sha256-nV85mSsqgn9bLqNU0+ApI8fWPmrF4cvCA6/dcY+5IIs=",
-   "module": "sha256-qHBYGwZik4bPFy97pyPYU7FzvmQ8+f/8qXZRg4YAUqY=",
-   "pom": "sha256-ZrLT4MSkoq9KcyRcDS3AbixUGc8sH9HTjPVC1CUeFME="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-json/0.50.0": {
-   "jar": "sha256-KCdcL8RnjYuaOL6zrpWY23tiRcxwh+IzZfwhaErlve8=",
-   "module": "sha256-P0JltxlmjK/RRDwv1K+bhxRJTezknTgKZVDWM3ICtBY=",
-   "pom": "sha256-OSgqyL3Ghs+mnoXFAhrNTH0Qqa4MGTJu6fe/ZJXY250="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-plain-summary/0.50.0": {
-   "jar": "sha256-v3V4vn0gJqrYr2uAu8MG237X4/m3kiTBZe/GrOrF3dc=",
-   "module": "sha256-l4/qpt7Q963DXOUaPPvdyw3jw5otYKMLfu3/5XDZfEY=",
-   "pom": "sha256-FILz/e2FrKyttka3krysmILFlZ8uC9xpNHOkdR0WSX8="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-plain/0.50.0": {
-   "jar": "sha256-j5sQIuYEUVq5VgvdmuIjWjkyqFney4VVL2H6wNvgrLo=",
-   "module": "sha256-8pHpq94BxOMtf85OB+8fG9jG7q8om0f3n5UA3a6cHXE=",
-   "pom": "sha256-oGggK3WzAYs0ONJd2h3UzZ/kNuFPKkPL1YDPwiDvXoA="
-  },
-  "com/pinterest/ktlint#ktlint-reporter-sarif/0.50.0": {
-   "jar": "sha256-l1uxNpvxKm1aJCQ5ZAXZuRP7hGdHypQ4U+NtX5Lq1iw=",
-   "module": "sha256-mwW+CI+UVvYBKmaGX52Qj2Fm3lNnStIhF/WE60IyIhc=",
-   "pom": "sha256-YgRNIiYBA1t4q0GqBmwpl2kQ/y0jhnSpgEEk/eS/IjY="
-  },
-  "com/pinterest/ktlint#ktlint-rule-engine-core/0.50.0": {
-   "jar": "sha256-UoahWaULs9fElGRDjWU4dFWs+dfk68vY9I0Mi+4byTA=",
-   "module": "sha256-d0qvFz+/wvEJP03hEZZenV6vq4SZVoi3lEcBIfkM+Zo=",
-   "pom": "sha256-H4YTZV/L/Y09YF6yb1pwvW7QwRBmJObU+je8OYm66sk="
-  },
-  "com/pinterest/ktlint#ktlint-rule-engine/0.50.0": {
-   "jar": "sha256-3fe/nxzWGyu//kYfjJu9Ynf8oYpQj1eZ6hlQr3H6zTw=",
-   "module": "sha256-OIr5HmYRpuIkwYqDOAMtb85WiNIZhwi7U62bjkIk9zk=",
-   "pom": "sha256-4hcZtZpz9opCyyr3K+m4ucouzIlb+7vvJKkXHsUiY+4="
-  },
-  "com/pinterest/ktlint#ktlint-ruleset-standard/0.50.0": {
-   "jar": "sha256-ZaXKNABe0uVAGKl/d33cmp5ubSWkCjAEFD/EUc9gPgQ=",
-   "module": "sha256-Jb6pNN5fCXWrGdfhJsRWMvu64yF3tLcqQjuS4Itzr0I=",
-   "pom": "sha256-QmHhUu47F0Es0UeM/2fF8JLwlooT2eDWb6M0ZJWznwc="
-  },
   "com/squareup#kotlinpoet-jvm/2.4.0": {
    "jar": "sha256-6VPEJaooh7VN+im0dJFfelC/n12M0kMgncmgOairOvA=",
    "module": "sha256-2evpJx2mE9uXjKn0XO0OgWyXPeA1VbmIkRyTlGNJIbU=",
@@ -3777,134 +3934,134 @@
   "dev/chrisbanes/haze/haze-utils-macosarm64/2.1.0/haze-utils-macosarm64-2.1.0": {
    "klib": "sha256-xkEq0yJiUPwv8WuVTEvYzj2++324UjUZDSLpsJKokdg="
   },
-  "dev/detekt#detekt-api/2.0.0-alpha.6": {
-   "jar": "sha256-jwA0/uefyGIAqOD8/i/055hT1YpbyGIBiE5hPg91sCI=",
-   "module": "sha256-ODUh4yfzG681EeCEmef1p7jLtOlgXjRsV9P+kQR6kFA=",
-   "pom": "sha256-GYWCj9k/QT3K8WDy81JNk1oLuzUOVFo2WL+uFBwBh4k="
-  },
-  "dev/detekt#detekt-cli/2.0.0-alpha.6": {
-   "jar": "sha256-tyG+aMHPb/xr6c843VVOw4ZWIqURZOM4XnYC5TLgtn4=",
-   "module": "sha256-7USeWTqHBL6q052OXuYOn+ofv02gkHXIVsQuNos2VME=",
-   "pom": "sha256-b+Ep5dbrD6tH8iYXOMHV7fHL7TBmWGw84kfgbROsvIw="
-  },
-  "dev/detekt#detekt-core/2.0.0-alpha.6": {
-   "jar": "sha256-ivmVtqThZIJ+sidmDY2UhrWW1r1dcIuzDLjW9atbtpc=",
-   "module": "sha256-4+JbGgrX84TwXPx9Tc6GBMCXSQ2Uo1K4oqNaz0u68E4=",
-   "pom": "sha256-HGBGslPZPHBwSjmn7yOhMAUSsa+iMTs/5SOI+XvQNFE="
-  },
-  "dev/detekt#detekt-kotlin-analysis-api-standalone/2.0.0-alpha.6": {
-   "jar": "sha256-CP5UK6SxVSr3eFSQNVieVVQLXRZwcsPCazORj7z+NJs=",
-   "module": "sha256-Lvw46q1nwHf63ZSWkboiRNBF9CdPV1EhpKp6eybg1JE=",
-   "pom": "sha256-I89DtHbJGfKxf9+79XanWozRZi9mNrKs1HggNrLLKvg="
-  },
-  "dev/detekt#detekt-kotlin-analysis-api/2.0.0-alpha.6": {
-   "jar": "sha256-sN/+mOB4MiAtGcDLsqJALjoYWAoFT+BhZar/yDmWsvY=",
-   "module": "sha256-/GZHDe8/ylOHQ4zRyg8EVf8TnLEkr+uo/SPqqSR902M=",
-   "pom": "sha256-3BOHZeqXclrmdUC6hbn5EK6Nj5GbqabzKN1rt8i5Z2Y="
-  },
-  "dev/detekt#detekt-metrics/2.0.0-alpha.6": {
-   "jar": "sha256-55ZtUUtA2ryPW0hf111ktN1h/ZwlBvxb5hJqbJ7YR2E=",
-   "module": "sha256-tdJp7h7DmxlaDZLj/0HOUnRut4IOxED3VDrd43X9Dkk=",
-   "pom": "sha256-qx9H0SqsQKslkq+Udv4+V2K3t2uDze6Xcr1l6EZNZmg="
-  },
-  "dev/detekt#detekt-parser/2.0.0-alpha.6": {
-   "jar": "sha256-y9PjbjVC9WYhiQ8454ijJYX38gX6rTAxDvtBryDeszY=",
-   "module": "sha256-1vsiNpYb8FLBSwxSMA00rWDQHhRstIGninobYaC6wTU=",
-   "pom": "sha256-abWbjRbSTx/WL2FdamHsXZN+xGbc4s9NS8Ym0SGRH5w="
-  },
-  "dev/detekt#detekt-psi-utils/2.0.0-alpha.6": {
-   "jar": "sha256-KoQHEJhtmLEAuevEdLFaaZ4YZEAZSns6CLaS6WaPZow=",
-   "module": "sha256-M+r+T0KoCIF11gj3drbqyCE/L0PbU5CBRueCi1ppPmo=",
-   "pom": "sha256-kOvUBu3yaXmCf1IlQKoS36cs3y5/4EfHzqqMVNxD34E="
-  },
-  "dev/detekt#detekt-report-checkstyle/2.0.0-alpha.6": {
-   "jar": "sha256-18cRVEoaDTa4U/Ct3joR62px/iuaqM5ZoCLZa46SznE=",
-   "module": "sha256-Qv1z3cPzjZrFiHJOKflVVcS88/REwJruP0Pr0VXv0FI=",
-   "pom": "sha256-wbjNfRm4kCJtS5PMD1If8QYgEu4eoI9+mxc4Ckhx5Y4="
-  },
-  "dev/detekt#detekt-report-html/2.0.0-alpha.6": {
-   "jar": "sha256-4agWmwsL+v2vc0JMKkBHtP+mFxYrVfMMXnFexWTMXj8=",
-   "module": "sha256-N7iLmejFocHFdZAQB3XaBM0LUbZVLcaeIVFsFWMDtJw=",
-   "pom": "sha256-+iW8Jx89B2r8RWIYDPUG7S1pKPgRAb0JQPtZSp2ttfg="
-  },
-  "dev/detekt#detekt-report-markdown/2.0.0-alpha.6": {
-   "jar": "sha256-csqjiigXqGG7g1tBjk0KGkAQKT2tl454+QrHash0dqI=",
-   "module": "sha256-er61Ia5RYJ7Wa5z0kg0f1pdhHdNqtlk3wEx/2OKqa6g=",
-   "pom": "sha256-0oeyQgLXp5FL8BcHWT7hiT0+lyPaQ0jqyzaz5K3mH+8="
-  },
-  "dev/detekt#detekt-report-sarif/2.0.0-alpha.6": {
-   "jar": "sha256-1Tmb49SEAaDOXur7cXrLbIOA/E+uhFYl5b5CZX0HJZ4=",
-   "module": "sha256-B6Kuzngz6rR1He4oAVHnvhhU78XP/B4UmdEszIuWQyk=",
-   "pom": "sha256-sF2rI5QP50s+ipyPkpc8cs/6arteHFcZgcpaCCFKVwU="
-  },
-  "dev/detekt#detekt-rules-comments/2.0.0-alpha.6": {
-   "jar": "sha256-247nDE8acLVdfgrVp63N4OuFtcweNFKWzfmwGqIzag4=",
-   "module": "sha256-wTL+IEAzUFsphgwCLr7R/qU2jSmzudrE1K/M9j8JEmA=",
-   "pom": "sha256-gypr6yG/4oXjaa6tlgggBSp5HYRMA4s5A3FFkWwQ7Fw="
-  },
-  "dev/detekt#detekt-rules-complexity/2.0.0-alpha.6": {
-   "jar": "sha256-05IXDUxS0HkPYaYpgATns/WwHfn+mcTbLfEQ19HHjoo=",
-   "module": "sha256-/Rbu1jSJI85IDI1GkoMRPlRaleGsqijpcijxpRuSDCs=",
-   "pom": "sha256-OYQY14hFAoRh5PzIwr+r0i3DIUi63l46sG9uT88FpZM="
-  },
-  "dev/detekt#detekt-rules-coroutines/2.0.0-alpha.6": {
-   "jar": "sha256-+Ceur3zsN2xGnoXuB2If5bhuLlePDHlql9JGX4GsuUo=",
-   "module": "sha256-GyHCEgPOZJmSR+BLJJyUUV3qRzCa2PzXi9wZNF19H0I=",
-   "pom": "sha256-TI2IHVRZ5okr7CHnSyn+okbx/9OGGeShtbyw8wOmH0Q="
-  },
-  "dev/detekt#detekt-rules-empty-blocks/2.0.0-alpha.6": {
-   "jar": "sha256-ukVn7iKf1BGpUtbGL0RbF0aahEGQtbnKp+K4M/z4XPE=",
-   "module": "sha256-GfIsNg/yqalCevsblgnJsxCJIqVNeCeT4dxVOigRX/k=",
-   "pom": "sha256-UBb5Qh5daP53eDYxvzDw0QyufgDEZQOUiy79tqKWEnE="
-  },
-  "dev/detekt#detekt-rules-exceptions/2.0.0-alpha.6": {
-   "jar": "sha256-4dt4lNcufOOwys9ZW+7OF46UJ9JVBZfRfowwLqJAWFA=",
-   "module": "sha256-sLMy3Wzn08ALdGKkPNOO0K29pFvhBky0Hi81IcpnWY4=",
-   "pom": "sha256-kjSbWKqbkU+4DhBVOAHTpbXpVYkHAAqMpgCVrKNRJs4="
-  },
-  "dev/detekt#detekt-rules-naming/2.0.0-alpha.6": {
-   "jar": "sha256-L9rJVGmE7WhkVWMtNTgH3Oi4Dbr9Y1gemYIX2djSXnU=",
-   "module": "sha256-eyl5/3ZNQDsJhAOVLIfGhIPBWFmnZa0woL00crfFOGs=",
-   "pom": "sha256-gfcEaPX7dSz3APBjS8ltPrWXQnmGzgJwpBfjQitd++c="
-  },
-  "dev/detekt#detekt-rules-performance/2.0.0-alpha.6": {
-   "jar": "sha256-rNnu35HsrUejb+pH+XkxDFJf5uUyk2vp/TNBwKJM0w8=",
-   "module": "sha256-oKaXcaElNc3W8BuyjIO7sktWiQQgqiIsgL+3LkNPfJk=",
-   "pom": "sha256-uXD3cjKsnF57STrqLQ9qb4vKbMHmT+aKKwN0Ai3qGYE="
-  },
-  "dev/detekt#detekt-rules-potential-bugs/2.0.0-alpha.6": {
-   "jar": "sha256-i74tv+rzldHqsMCkwcIum5uaOhK95R7XVEJEq8kDmv4=",
-   "module": "sha256-BNlojjy2auZ+iWnrawQZyVVMEFrz3gxULI7RMqjBdt8=",
-   "pom": "sha256-Bn2DxbVmqwtSoIhpD0u2zOsbrkbqkfmBjpf3syWMh3M="
-  },
-  "dev/detekt#detekt-rules-style/2.0.0-alpha.6": {
-   "jar": "sha256-PMBVwZ/HtUL13+gUzkQ/QdGcjCRiWy2aba6yctO/HDc=",
-   "module": "sha256-7pP+Q3D0hPPNfwJY72UjNLClun9hlzbdehpim09oH5g=",
-   "pom": "sha256-x3t3UxtCesBDRBTvKauR6l4EaclryMr7ULZuRmlvpIo="
-  },
-  "dev/detekt#detekt-rules/2.0.0-alpha.6": {
+  "dev/detekt#detekt-api/2.0.0-alpha.8": {
+   "jar": "sha256-CCaf0Kw3hwTUjd7JMay5stTb4HAvq9kHVSz5MQXwCoM=",
+   "module": "sha256-9rtIaA4s0Hp8lYQEYK+d6zp/EQ0QU5pjkTXI0E8WonI=",
+   "pom": "sha256-dgx59Wkk4nrUIL1hORLjTQRzUPnu4ilIyGH7mjB0wrQ="
+  },
+  "dev/detekt#detekt-cli/2.0.0-alpha.8": {
+   "jar": "sha256-WFt7sYa+A9FLWD1cwbnv5n9YmVn/iuQUoYZecod1G3w=",
+   "module": "sha256-BY+Wj8LnTtUoaal/Fh+oBoPodGX3R6l8V5odgVdZzO8=",
+   "pom": "sha256-nfLb/F+WEJ0eLueE0LCX2l2CK6kq0spt51usmcyXv/s="
+  },
+  "dev/detekt#detekt-core/2.0.0-alpha.8": {
+   "jar": "sha256-f+dIyNDGJ/nfQN1ZgeVTXYc4iSoe6sdTaRLxX4fdtPY=",
+   "module": "sha256-DSy+8f4OafulycVEUNJGOUObkb4ltql3vH+UVY5HA64=",
+   "pom": "sha256-1cytGyrms/pLXYanBhD5Z0FRMxFzDy95jaaySRGP3P4="
+  },
+  "dev/detekt#detekt-metrics/2.0.0-alpha.8": {
+   "jar": "sha256-PV72bjZv9SyGSYjhOV8skePly4qiB82IRFSPfJbc/2A=",
+   "module": "sha256-z/2EeoQR4/IKvgknEbnKr36fhtOB6dtlKiPbMZJoh6o=",
+   "pom": "sha256-8lKGDasmxhU6lXzmNAzmyfXk2rjANcYr18NmxCGPeZs="
+  },
+  "dev/detekt#detekt-parser/2.0.0-alpha.8": {
+   "jar": "sha256-MER+SAzz0CChe2vAbl53AyL5/ytWozlN0kRIxLypbLo=",
+   "module": "sha256-N/9debjh5EWUWx7aHYcbhKjyZmrTSb4rWzKWiwhzaaQ=",
+   "pom": "sha256-WZBAxcth5rmpHjq+GaSPYc++i4JuPlS4CY2bwCJQzD4="
+  },
+  "dev/detekt#detekt-psi-utils/2.0.0-alpha.8": {
+   "jar": "sha256-boG19b1rmWGl1qEvxjqXf720HYz2ZBvrX8/cBEJeMkQ=",
+   "module": "sha256-bpgMqbPQjAQpzDPl01HmTr2WEp38WbT/7H63p+25KgA=",
+   "pom": "sha256-rGyDxDrvY61XJveBtaj7aPmHq/nO6OWQ+ql6hfsNEnk="
+  },
+  "dev/detekt#detekt-report-checkstyle/2.0.0-alpha.8": {
+   "jar": "sha256-p3CJgqaw9mIU3lNPBkO5fpRkSA0zU1S9lHTx3ks7ld4=",
+   "module": "sha256-DddPxF888+l6Q4ql1DF3RlVi85IMZN9wC5P5a2ZedXU=",
+   "pom": "sha256-FF/gLaDx6C7yZp1Y9WDg/1LXSjV+JcNi2N5WYeDNDfM="
+  },
+  "dev/detekt#detekt-report-html/2.0.0-alpha.8": {
+   "jar": "sha256-4q9gvSATYrEHwZ7qgxJV/jC8e1ZwCKmrJYWdOzeKiJk=",
+   "module": "sha256-Efml/z6vWd7akUxJDsUTNvLILK8AaJhTeLeIPpGSipk=",
+   "pom": "sha256-+7hvYX5ljs5eJ/UwqA6JHbKp+MlLsYhyLG1jnyl8jFk="
+  },
+  "dev/detekt#detekt-report-markdown/2.0.0-alpha.8": {
+   "jar": "sha256-4uq3qxRjhaaL/HW2rWrf7g8XkrCqYNJO8BGAAiRRWFE=",
+   "module": "sha256-MknMPcd9pUovhv8iOYbDmnSIXEBjyYxZwPkxhVUy87g=",
+   "pom": "sha256-uiJ2fH8jd0w3zr3/gGUvYznpZnrRa0F0x+ihsuB7+h8="
+  },
+  "dev/detekt#detekt-report-sarif/2.0.0-alpha.8": {
+   "jar": "sha256-GmSAMws+FbTrSBK+HrGHsIrYQg8CMyPeog+3+1hForg=",
+   "module": "sha256-e2H+2/cAFL3S9psTDc03V3604rWMXD31omSDR9fh8AE=",
+   "pom": "sha256-5xN99KXM59iRlkKonWL6BdlOaJ0kVtvvUElh3VpffLs="
+  },
+  "dev/detekt#detekt-rules-comments/2.0.0-alpha.8": {
+   "jar": "sha256-Apck3AWnHvfAW9Du+Pr1+PVdrNsfPiMSm9Z1foJRAXk=",
+   "module": "sha256-RGVwSaygLbsm26VzkiEAbfrxmqhpFZbIbO4KCtPUgi8=",
+   "pom": "sha256-F6CSokkpaEm1NjGCQI6w0N8lwLAziEmqslKmT3FKVQk="
+  },
+  "dev/detekt#detekt-rules-complexity/2.0.0-alpha.8": {
+   "jar": "sha256-hgLMCyuUhtRAgR/U0/JbiGzKjPaLvuFtDJPb7ADWa8E=",
+   "module": "sha256-PHK7Q7heX1PNY3wnvixjvc81KvVpgdXaRDff40LUSRM=",
+   "pom": "sha256-0qhzASrxux7kTa3xy6Wv22btXSxmtePSmg3Ky5jWOyE="
+  },
+  "dev/detekt#detekt-rules-coroutines/2.0.0-alpha.8": {
+   "jar": "sha256-GL/wcMVzm5d0bL4smcHFRWIZKgq6zRPJUp1M8OqwQNw=",
+   "module": "sha256-WASs75ww+wSr7Fizcq8aBEoYJV/wh1tWL8shOOaOTn0=",
+   "pom": "sha256-aFtoqneB9fTNjNcieKZphqx4FxiAF9Bp4B/sg8D5UbU="
+  },
+  "dev/detekt#detekt-rules-empty-blocks/2.0.0-alpha.8": {
+   "jar": "sha256-JFe+/2IxCzg9lrZ8KlJCNTtIUrRxnDoyYzBcJEMElD0=",
+   "module": "sha256-M88lC2H2R0bPCy2Rw9Wekj8n/TeDD21Jsm2l3C6i8xw=",
+   "pom": "sha256-e+l1zwpRR4CN+sL95FvyqpYb0dsrOIirnDI1CNmWZpc="
+  },
+  "dev/detekt#detekt-rules-exceptions/2.0.0-alpha.8": {
+   "jar": "sha256-hJIBbRSIXGXjSk5aKTCrBVlmfBdH6NGgypOscI+PHkE=",
+   "module": "sha256-iMZApgyODnKLbSkr9/NDOQJgkdvQ66+aXNjro5ytatQ=",
+   "pom": "sha256-1bcjL5+P0eLsQL/Ov06mU57eeupTYpnefH6TGpsqaHg="
+  },
+  "dev/detekt#detekt-rules-naming/2.0.0-alpha.8": {
+   "jar": "sha256-XD10EVzVNcjJwewwWxkITYZhrLN+PaYnSj9rVwGQzdA=",
+   "module": "sha256-ZXTxha13uJzQoCbXZo3oK4+qhdNsdxjlOVqtwPu1aBk=",
+   "pom": "sha256-fY0zeAfwqjAI3CfY3AXm5TYZqgLSVi9A71w/qNAAuXU="
+  },
+  "dev/detekt#detekt-rules-performance/2.0.0-alpha.8": {
+   "jar": "sha256-2086UrneljpEqJFv7yBXuYfs1fGJ2JVl2HqFCo3mvNo=",
+   "module": "sha256-sZh/Rt6NHJDpYjUQs2dKt/v+ae8QOJ4rsN72Xzmch5o=",
+   "pom": "sha256-wma8U7MlCYFrHpTeVMvW8l9Zo2nUMj5PmquHiF8vk3Q="
+  },
+  "dev/detekt#detekt-rules-potential-bugs/2.0.0-alpha.8": {
+   "jar": "sha256-ICq+BuK2SR/l8WtI2+ERaF/dfg3JxKzGweoCAHNLODQ=",
+   "module": "sha256-9XEhjpxwjZqGGSxWdce1dnG+M66FlAaCbO6uwJxktP0=",
+   "pom": "sha256-KtlNveOPLsz7UpEk0Gl2HyZrfVaS9t/8THJc5VoOPeE="
+  },
+  "dev/detekt#detekt-rules-standard-library/2.0.0-alpha.8": {
+   "jar": "sha256-/pP6CPL6Pq1KPlLhrtVB8HAOj+Uh6+t39sobHtoEtn4=",
+   "module": "sha256-+AhgV4NyDFitWMJbPEJqajFTiS9jfS7wOnS4/VEdBvM=",
+   "pom": "sha256-8Jfu1I2ZKE0SLTephiNojHPxSxaHAxoqvm3aaZTIynM="
+  },
+  "dev/detekt#detekt-rules-style/2.0.0-alpha.8": {
+   "jar": "sha256-en9QMhmGtm2LtX0hycyaEgodT3LAm1HiHOBd961VhtM=",
+   "module": "sha256-9CmPoML7tPOqGKmfw2c2fI6M6Ej1CDYQX8H+cRY5noU=",
+   "pom": "sha256-wVC63WDhTuV9Y+H6hm1ylFrJCuPrcjwAieDoikcdHm8="
+  },
+  "dev/detekt#detekt-rules/2.0.0-alpha.8": {
    "jar": "sha256-xt6tovrFO46mUj29p3WXsSgAZnRhbxQPBN8jJkxtGqM=",
-   "module": "sha256-BPyXxlZ+JOljVZrHRLLylavQBInRBIlBCDWeahs15js=",
-   "pom": "sha256-oudc6knY2w/RfJf+g3saMd57QT8wsHOCUUnzbTf1KLQ="
+   "module": "sha256-wl4FLhdoJq+Msh1AK6vYzpPme/k7zjdp7Qj68n/cjtk=",
+   "pom": "sha256-PRH1fjfDYVD5xIbEBWCMQS3d+Gqke0eCKw1x2ai8k5o="
   },
-  "dev/detekt#detekt-tooling/2.0.0-alpha.6": {
-   "jar": "sha256-XqMXJfBR0o2xmrMxU7Vl0n2FPdgxByDHNXZIw9XWtyE=",
-   "module": "sha256-jVEyvjqyxRyxu50UgoS8e6DEWJ/arAsmm4ggA/tsBkI=",
-   "pom": "sha256-Kf4xxrdu1Q1vv+k5XLHlvd+7KR4MqKqEb1nBPuvVetg="
+  "dev/detekt#detekt-suppressors/2.0.0-alpha.8": {
+   "jar": "sha256-MbX6NsvdzBrucpoE4e2nJRqsD0nNrIxaeGlqSKBdDtQ=",
+   "module": "sha256-tsKaYkWwFCXCYfW5rAOz4I/kTRAxHFQn3QPJ4l+gO/A=",
+   "pom": "sha256-xnZ8vXDf8P8UFdMSTVcewVhD7WvNjykklhRbkLlm04I="
   },
-  "dev/detekt#detekt-utils/2.0.0-alpha.6": {
-   "jar": "sha256-5hozQcAJHSBMT5bTv+YZckgHtpj8tvEF33SzBRo4tHQ=",
-   "module": "sha256-3JQFi+oMDRC7DYyVAO5+DXAtc5hP2uLlHYh+63+9fKA=",
-   "pom": "sha256-lMEckwLneDLQm6XR0XKcSD7ZMyJ0eixwX4muC5/RYq4="
+  "dev/detekt#detekt-tooling/2.0.0-alpha.8": {
+   "jar": "sha256-hK0R4iFA/TI+9qOlLK4QC/mg8wWiJUfDvD+zJ7zHuBc=",
+   "module": "sha256-RmWPNrc0HhFUmkG7ov1bqQuyLPXPy5BYsMiyza5tYJ0=",
+   "pom": "sha256-Gp0JgTU54SxWD60yzC6fai98awGqaYMcdTFeNhRhKLs="
   },
-  "dev/drewhamilton/poko#poko-annotations-jvm/0.23.1": {
+  "dev/detekt#detekt-utils/2.0.0-alpha.8": {
+   "jar": "sha256-w3lAfSY6JXqUc3Mktn/KWmsOZGA+P+gKND8N2blw/MU=",
+   "module": "sha256-m4zb+bIFp6piWik8ilkDzebobpJKboxPG7Gy1n1gUE0=",
+   "pom": "sha256-U8UWizDT48IrwstYKQNAJNM4rTZhISWcaoxJ3JfrniM="
+  },
+  "dev/drewhamilton/poko#poko-annotations-jvm/0.23.2": {
    "jar": "sha256-kELm2jdf+o4gHTSeeskm0bq3aUqBgQLDpqL31uAUvMg=",
-   "module": "sha256-tHtJvb2KA1Zn1o3dE+lgoQBSKu4DQghRttkj5hcWa+I=",
-   "pom": "sha256-VkSJcWmmUW+S53Sd0/J41J8pMvK4MhjS3wUiiAsu9Nw="
+   "module": "sha256-Tx2FtiMsFNzGYmElK8Ciwv6imtaIMnw48g8QR9sdJIc=",
+   "pom": "sha256-hjY+jhr3m+e7bCvt3UdSdLAPVqdojfeONeE1I0Bvix8="
   },
-  "dev/drewhamilton/poko#poko-annotations/0.23.1": {
-   "module": "sha256-6IxTuqEOSD1fDnJ8LyZVqRSG/xJzRtEm/xfRGZ5xqWk=",
-   "pom": "sha256-j8YmPFKf+bGiPETSy6SGPvzVm2/Nx0JTiYqbiLNlQsc="
+  "dev/drewhamilton/poko#poko-annotations/0.23.2": {
+   "module": "sha256-ivYlOboUzdZU3c8Z2fECpU9k6XuLOIyIgFhIun2UOIk=",
+   "pom": "sha256-D24aNIy0AYo6PliM3vzqTtNiqmoM6AhGS3MxZkGswxk="
   },
   "dev/kdrag0n#colorkt-jvm/1.0.5": {
    "jar": "sha256-t9LWGK3bWuMU8mJX55BCAkNZ+J/CAK1axx1R4B0zFbM=",
@@ -3969,10 +4126,6 @@
   "dev/snipme/highlights-macosarm64/1.2.0/highlights-macosarm64-1.2.0": {
    "klib": "sha256-bultoJ6XrRDGVbT6eA55fvtbW+4ADeC5pGguRTJt6ic="
   },
-  "info/picocli#picocli/4.7.4": {
-   "jar": "sha256-GWTolXW0OqF3qk5TSUayW96fOkipZ11h2e98TKg9lLQ=",
-   "pom": "sha256-zU/coxGJvivpwmhAuKOUUDXZPXnHBVD15E7s18rHy70="
-  },
   "io/arrow-kt#arrow-annotations-android/2.3.0.1": {
    "module": "sha256-QCNf/GYdyD98dAtr3L/zHEquNWSy9KnFkl2VPOqqypM=",
    "pom": "sha256-dy7Kve2z7tBDlH91YmIlCq9TfBYeKnWb4qjY8toc3Bs="
@@ -4472,25 +4625,14 @@
   "io/coil-kt/coil3/coil-network-ktor3-macosarm64/3.6.3/coil-network-ktor3-macosarm64-3.6.3": {
    "klib": "sha256-ZN2U5WARGDffWYRzdt6dhhzIrAujIcO0swnVWCDOM/g="
   },
-  "io/github/detekt/sarif4k#sarif4k-jvm/0.4.0": {
-   "module": "sha256-yYgjlnTytxSa8L/EYM1TWGrIsszHJTAISyBb4yoeMSc=",
-   "pom": "sha256-VFmBizTfoN9zmkAkbjScbNneV8PXONm5s+Q8z2HFVxY="
+  "io/github/detekt/sarif4k#sarif4k-jvm/0.8.0": {
+   "jar": "sha256-t6nJJikjyJQPsdVRnEnfz2jmtwJwHBjAWTXh+zjIW74=",
+   "module": "sha256-Mu1ULhWQLfZue3bIlBsbvoOhxz9hYsxr1Ef8ncLDkcg=",
+   "pom": "sha256-xAXyaJYT1m6gOWTE54R1iOj+isp6rN2RZXzI0yY9Rko="
   },
-  "io/github/detekt/sarif4k#sarif4k-jvm/0.4.0/sources": {
-   "jar": "sha256-6MS5UVL7xf/N4kva9Vtp2tlTlM2itHy61r0RyN/f5ck="
-  },
-  "io/github/detekt/sarif4k#sarif4k-jvm/0.6.0": {
-   "jar": "sha256-s6yW3ZesuoMY2+JvakMtbG25HEbHgIBeiSi4ED5XY9w=",
-   "module": "sha256-Lf6fe4j3KOGtSFq5cXrwalWeAl7NXwGb6LUy6TUrmHU=",
-   "pom": "sha256-i5D8N0XwCPUQiGznB1Ofa7cbvdG3yduP0dsK5WahwK8="
-  },
-  "io/github/detekt/sarif4k#sarif4k/0.4.0": {
-   "module": "sha256-8mGDXpCvxsaILCgosT0z7INdFq/9Bixma21UAJ9tfyw=",
-   "pom": "sha256-ALzGVNsidrkid6/AU63z87xkCDkwKV/vYDZzcR2BuL0="
-  },
-  "io/github/detekt/sarif4k#sarif4k/0.6.0": {
-   "module": "sha256-aK4T0fQBTLjEZUdLo/GgJGAWo0VcJV5u3udUjxUPqMU=",
-   "pom": "sha256-QFP71kaAT/u2ebMSGQGyI+3B+OQbNcp8KR4qjc2pwsE="
+  "io/github/detekt/sarif4k#sarif4k/0.8.0": {
+   "module": "sha256-xBp5jwsrx0s6GWdumMIT0SPDBOLGWKxGdeoq3M8xawk=",
+   "pom": "sha256-JQ5nnQ00CyIfRZXR8YmwjIDwDCpZh1qzzrHufb4WH8g="
   },
   "io/github/kdroidfilter#platformtools.core-iosarm64/0.7.5": {
    "module": "sha256-RxOzBcxpwBmA1WIeINrOUyOQV4Jc17NBXYMNSa1UOSE=",
@@ -4564,16 +4706,96 @@
   "io/github/kdroidfilter/platformtools.darkmodedetector-macosarm64/0.7.5/platformtools.darkmodedetector-macosarm64-0.7.5": {
    "klib": "sha256-RdGlYke3nYWOSlJRd5SML1aK31rvNauQnwNF+ZWZl28="
   },
-  "io/github/microutils#kotlin-logging-jvm/3.0.5": {
-   "jar": "sha256-KpR3pBOEh7t/uwV+46wPRVtY+NS+2UyIX6ZCYN5Z5Nw=",
-   "module": "sha256-VHKuBO7UYKcXGKUv788d7FnS3V6gx6umyVfV4LtgoJg=",
-   "pom": "sha256-aljWp9tas/HQ8uOBam/JneflJyf/LAarRmucM3TfsyM="
+  "io/github/ktlint/core#ktlint-cli-reporter-baseline/2.0.0": {
+   "jar": "sha256-fHfxE3AR2VGgfV7SoIdO6NHHt0dvzV5X8xbEWql4MLw=",
+   "module": "sha256-e+ddpyJAyP/KMEKiJT52vjF5sD2qzm1ys+DRMe/8b3g=",
+   "pom": "sha256-5h06FH8GrCSa0Ch+g7RaGm2yA0Q6YFlKJUCWCQkJaWk="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-checkstyle/2.0.0": {
+   "jar": "sha256-x1vlx81DbqmvmeuY2fzGFym5mH5U4WxqPSUtawq661Q=",
+   "module": "sha256-DOz7Qx2zlFw4pBnK25hOjeKuDv6iR+0cmwIomfYM4sw=",
+   "pom": "sha256-8KgB3++3EABVjqerGTmJOYu4CtXai0OsFGd1zNnSTQM="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-core/2.0.0": {
+   "jar": "sha256-25hQxj9Zdxrsxizv1aR75zkzGC250/KUNxqg9Yg1Kzw=",
+   "module": "sha256-ahii91aCaBganmAsQ0c9pAHRIMTJyQpqnxZkFfWewLI=",
+   "pom": "sha256-PLcA8J6C0ewGEarLZdswahHgNhg4uSMgw3pGnM28gyE="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-format/2.0.0": {
+   "jar": "sha256-OiSWRVtQBTyH1V707W+LWJtHspqx8vgYfoasF8Foboo=",
+   "module": "sha256-W9pNce4/fCoJnGLcUpdtZ0MZ4SYbtqWd911BPV0eqlo=",
+   "pom": "sha256-8nXUSmCUC2Y0CDaYq07OuGy6+ybcmliZSpjmLQgGJJI="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-html/2.0.0": {
+   "jar": "sha256-AngIgqoxcD5yRcr1sWbKZsrf7CQNs8mNmjRLrwDgdzs=",
+   "module": "sha256-RM0YI5SCeATNhxo1bziIKK4GWnM6uYQeoKdfra1Pd1I=",
+   "pom": "sha256-2MRxmY2Zhym09qyDPMaPdrZXfXYe5K6jVXKUZ5j7xZw="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-json/2.0.0": {
+   "jar": "sha256-QTtdAqrEJ9VMZgX4ysu4bZrM882fRs5Lpr4NaGfh+4E=",
+   "module": "sha256-Wg9oHqfzuUNcpO+DB4I9ZV+ogvaVTe3N8MCD+HoJqGU=",
+   "pom": "sha256-m+Bb0cA2UOlP9P74vFiOJ8RNP8JTUpi3UA6Vfc4viTs="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-plain-summary/2.0.0": {
+   "jar": "sha256-R1CJHQcKSsX4763KYQvy3rowITTCDs6zM8ZrOaH4fgo=",
+   "module": "sha256-XiyEXRd5DKUBjDl7ORDID+a63JbpP9qzgMVN7v3MPGA=",
+   "pom": "sha256-w3yugJwc4LW5rlu6idI+0MQkNC8nyS2qPalyV9b6qpM="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-plain/2.0.0": {
+   "jar": "sha256-nW6a3rYPnaq0CAxYojisGx9FYIPmM3dZvrlDvxblszM=",
+   "module": "sha256-FHVENdS9h4rS3wn1AG/DQjNy25AFNLUV3y42wHH2XKg=",
+   "pom": "sha256-kyIiGKX1xKBwmzU+tq1YejoyhdggjvGadVPEChaXqsE="
+  },
+  "io/github/ktlint/core#ktlint-cli-reporter-sarif/2.0.0": {
+   "jar": "sha256-ILyDvRcQhCXyZllWIEoQf2HbtHyAV2V8izi3HOSu+jM=",
+   "module": "sha256-wIvO4IqXM0aW0/uMK3bwgRtO2rYu6aMFoE+XYqvd6bg=",
+   "pom": "sha256-b5+Jdi656yRt2zgr7zXoFLNFTPr9f20Us55y759EnXk="
+  },
+  "io/github/ktlint/core#ktlint-cli-ruleset-core/2.0.0": {
+   "jar": "sha256-cYMoRqnL+GFUKUkqGSxppLPUqvQJBSramaiFKJJIFjI=",
+   "module": "sha256-waUkmVt3ixyohEcy1gBnlCd8WD7F52MhjEKHvO/sYgw=",
+   "pom": "sha256-crWM9F/x1tL79CtkS/+Id6qBvrG37/i0jr+iWmaOEgQ="
+  },
+  "io/github/ktlint/core#ktlint-cli/2.0.0": {
+   "jar": "sha256-OEEUSWvRy5+FvlX25+ZivS6POOiws9wDAJek4lRM+eo=",
+   "module": "sha256-aoVdT6yJlcBwaw64+DmappaCGHR5HMgsayCEnoSlHN8=",
+   "pom": "sha256-SsWbNk/9/EPAP/T8+OwPRlfE7bt2nZPE5wfStOVdxEg="
+  },
+  "io/github/ktlint/core#ktlint-com-pinterest-backward-compatibility/2.0.0": {
+   "jar": "sha256-3LghFEFzZYaHZq1VpTCWn5A6OqIyyoPKKTmTdiPc9pY=",
+   "module": "sha256-vo6EgEO7N30UBj6PY1k4SF6ptpFX7rvlGQ7kqDbvg6c=",
+   "pom": "sha256-qh3co1vsGTOQeVoihXjkNPT+Rt/lTCZQiVxFwLx3WXs="
+  },
+  "io/github/ktlint/core#ktlint-logger/2.0.0": {
+   "jar": "sha256-qkOUpNTFuaVNO3vgDqMMrIzOy0i7h5Pj0kdVOKhbwDI=",
+   "module": "sha256-i/cCSc3SZKuN535Hpz3EWkm6BQhbhry5Dz1WMYx8ga0=",
+   "pom": "sha256-yKLRP8dTBHEReXsw031CIdPUZILezsaSif8jHeotfVA="
+  },
+  "io/github/ktlint/core#ktlint-rule-engine-core/2.0.0": {
+   "jar": "sha256-0hwP08OabJe7vV3eCKGrVIGbHMGrBwkrHAwRQPyYF4M=",
+   "module": "sha256-AMccKnQeArKn29rnEh5s18SU6/W9nuW5pL50TXxY1mU=",
+   "pom": "sha256-ZrQfUe6z9Cq/mSVpZZJKcp8RmB0hka7YbtEHt9RLCBk="
+  },
+  "io/github/ktlint/core#ktlint-rule-engine/2.0.0": {
+   "jar": "sha256-yrUg7nRq2IHiebnIPMiysJ+fkaTMeXEr0pVq8pidE6Q=",
+   "module": "sha256-gSPosxlnHMo7nWPgSo/cLubtZhDIau4pqTDMTovyW0o=",
+   "pom": "sha256-U6b8LsQpdxQcYogp1RIJW1sFE/Y3l9t4wYwrcOii7b4="
+  },
+  "io/github/ktlint/core#ktlint-ruleset-standard/2.0.0": {
+   "jar": "sha256-0Oj1sulgRHc+qoHlvmE6n6g3ND/48I7WzQPvPBSkGwY=",
+   "module": "sha256-tstUQYtqQ65XSktGZG8ecf5zkXpgAoWfh7zCI1M2BaE=",
+   "pom": "sha256-oZz0d99hqUBFzg9P2JGqLmY1oOqK/kLiFUbi1c076WY="
   },
   "io/github/oshai#kotlin-logging-jvm/8.0.03": {
    "jar": "sha256-YL4NH596yVQSO9LOi8BLzijLlYKDG2mNBjtg5sr3zrY=",
    "module": "sha256-GeL+XQA3OvXpYBIFxXKIjkcl1SPgfKwU8hVZNXh1oJc=",
    "pom": "sha256-U+LNOyOdfsZJr4Jr64FxYSgrhmTgLYxIwA+r9dKAEEw="
   },
+  "io/github/oshai#kotlin-logging-jvm/8.0.7": {
+   "jar": "sha256-Eug+okTIppdPBF4FkavzfOMMc10PmRnx0kBF7tz4/vQ=",
+   "module": "sha256-l7UnO9geWVaqS7PJiWpPGU2m2T92nylZyzJI/r4EHvE=",
+   "pom": "sha256-/tqCInmQ7AqZdZZs/j5RA1DnyVNwokZbTWsKrwLwrDM="
+  },
   "io/github/oshai#kotlin-logging/8.0.03": {
    "module": "sha256-r47Cbzag83hN4HfkIUgh96EVS1RuFZEba3YZmzNqPIM=",
    "pom": "sha256-ybI+IQltbdj+K3ATr0SlejCwIm+xAtwvGWNF02vc+Ng="
@@ -4693,10 +4915,10 @@
    "module": "sha256-isMot5RFrgBfRbSoE+iNGYlCk/WMZ1AJth+Bm+TiwUo=",
    "pom": "sha256-V6H1AtpYrGRh6tzsyp+ss9KTmWYoD0z9FbK0nTfXXKc="
   },
-  "io/insert-koin#koin-compiler-plugin/1.2.3": {
-   "jar": "sha256-7f1jnB9N77LXwdgODzdBe2lgzjD/XAszUbGJ02/cqU0=",
-   "module": "sha256-pdJV9+wu4nrAlbUSQjoGLjUpAMKds59KTwFxcMKP4P0=",
-   "pom": "sha256-AjKogKJ8G9Mt1UVp2v5l0M3FAe0RPeYQK3swjt2WbsE="
+  "io/insert-koin#koin-compiler-plugin/1.3.0-Beta1": {
+   "jar": "sha256-g0C93/c3aJkzZ+PTBSWG6dMkmDTenPgDzSMrRqIlZ1c=",
+   "module": "sha256-3BSRe5zD2qEz1IodaG4FyKs5iKG7ythbfQe48clKlnY=",
+   "pom": "sha256-R0OVQu28xxAi2DCUDDIDwvf9pyeD9QLKDcf+X0wXC+E="
   },
   "io/insert-koin#koin-compose-android/4.2.2": {
    "module": "sha256-jFLXeOp5lL6XuDWxxPCX4iWJXEAPV684SWmg+yaPSYg=",
@@ -5613,6 +5835,26 @@
    "module": "sha256-2auRGosY8R3/V+OqjgpuPeli7tFcnQvsOwc2yagHmvI=",
    "pom": "sha256-YwAYy6jHAcr8goiZ7JrLLcBEVGB0NHUO2b4hUknx2Zg="
   },
+  "io/nlopez/compose/rules#common-detekt/0.7.0": {
+   "jar": "sha256-uJi53Lj1v06CsA6gPWwIX6A1lyxKnDeSUGBfPTydqZg=",
+   "module": "sha256-ZLMLgGbvDAlnswW0rnTR9jfz3HsfD99W/y6DgyDv5mM=",
+   "pom": "sha256-kenkvjsaMn6dQu67hOyG9liS6If/hCdHMLEkcN34UWo="
+  },
+  "io/nlopez/compose/rules#detekt/0.7.0": {
+   "jar": "sha256-84+OmrF4OZ1qma+s3XlxRWEOx3e5HNYYTYmGzNjWV3c=",
+   "module": "sha256-7GHmpCyDpKRf0jeh/Nx+DYkdMGwL6PzHl98ltM7vtJI=",
+   "pom": "sha256-GlYcm2XRwsuS71AkUUWleP0M+jiYJeQN14v/OEYpmh0="
+  },
+  "io/opentelemetry#opentelemetry-api/1.41.0": {
+   "jar": "sha256-kzZmjziN5ooKLD4RQVT+vSnbGadkTyfE66VI9d6FIlg=",
+   "module": "sha256-JhRoWJyZO4j3zK2TOP/YFmud9Mw03jCAZpMrKlyd6VY=",
+   "pom": "sha256-vB7w93s71tsLem8WUv20IWmKDlQ3RQSnQZ+xvrRWKZM="
+  },
+  "io/opentelemetry#opentelemetry-context/1.41.0": {
+   "jar": "sha256-XjQypEZKQyq/2rc75xQuUW0lqEqoQm/OEZL/sFMvqjU=",
+   "module": "sha256-F03No+hAImE4rbjOkENXbdxDwoa2EtPb9kUx9nvY2Yc=",
+   "pom": "sha256-yzs5YlmYNClZTWLkdmdcwAuyUskNMU1keptW3sI+VSY="
+  },
   "io/sellmair#evas-compose-jvm/1.4.0": {
    "jar": "sha256-ypj18fxTvCTWXWErAt3+fPdATfrWrXtn4HyKuifSxOM=",
    "module": "sha256-HrLmLPfw82c/u3EPMfmkUKxnNwZL+UxHTsCBLQZAeLY=",
@@ -5631,6 +5873,17 @@
    "module": "sha256-ce9Dvc89NSNqpCAv8mJqsUVGta4zOJt1YL3G7XF+JKk=",
    "pom": "sha256-nYSZ3O5L80tgpIZcwslmbdk0sVN++fhqHfH1fbs6i9o="
   },
+  "io/vavr#vavr-match/0.10.4": {
+   "jar": "sha256-1G+Wv1nM1YACYe7Fhppod+4KN+p4ExLmc1vlVTn1A1Q=",
+   "pom": "sha256-mO6ATeGSqlVqVkbM/8SahpXSq8nEbT951RTT53otQXY="
+  },
+  "io/vavr#vavr-parent/0.10.4": {
+   "pom": "sha256-UpYprGl/BMoXtbntbU1l1f2HXxsWyab7O3SV3qvyMX4="
+  },
+  "io/vavr#vavr/0.10.4": {
+   "jar": "sha256-EmIt7uomGLWbKEBRqUhPHe+My+vIR8NQNY8S0yW6ndU=",
+   "pom": "sha256-GYObbR02AgyFwb3bWNzj9Uilk3APs0nc3Q3YHXudtOo="
+  },
   "it/krzeminski#snakeyaml-engine-kmp-jvm/3.1.1": {
    "jar": "sha256-cz4TR+PskJ6KfuGZ5Ipk0BgFaUYbO8CMimuxM19c4b0=",
    "module": "sha256-VinJEJbLsJhiOjW/33wTmjDp0jcHg8L+yQ/sAB7abqs=",
@@ -5647,6 +5900,7 @@
    "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
   },
   "javax/inject#javax.inject/1": {
+   "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
   },
   "junit#junit/4.13.2": {
@@ -5677,10 +5931,6 @@
    "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
    "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
   },
-  "net/java/dev/jna#jna/5.6.0": {
-   "jar": "sha256-VVfiNaiqL5dm1dxgnWeUjyqIMsLXls6p7x1svgs7fq8=",
-   "pom": "sha256-X+gbAlWXjyRhbTexBgi3lJil8wc+HZsgONhzaoMfJgg="
-  },
   "net/lingala/zip4j#zip4j/2.11.6": {
    "jar": "sha256-Xx6x6dZ8/uIAppXkB5dRtJ5zoiaxVBk+E/fGAu++cvs=",
    "pom": "sha256-n+QZ9LS/JuiYDAz8q9sk/5E6Oki0+dcC7pvx/unWQQs="
@@ -5698,6 +5948,17 @@
    "module": "sha256-kqRIOTPYQG5N5GmOKAkcWIRVeYlfiX/FItP/Bd9rN/g=",
    "pom": "sha256-nYgvRixvtAY7HDv7PfkTxZKb+M9z1/Z4fzQWcvI8FUk="
   },
+  "one/util#streamex/0.7.2": {
+   "jar": "sha256-LuJkGOSSphjc3uyjMhiq+MiOQSmZnXW+OiXSFTp+tdI=",
+   "pom": "sha256-/w6khr9yn25X0QIE70Ko1Nq6mNSZEC5Jfdc4IcB4cJg="
+  },
+  "org/antlr#antlr4-master/4.13.2": {
+   "pom": "sha256-Ct2gJmhYc/ZRNgF4v/xEbO7kgzCBc5466dbo8H6NkCo="
+  },
+  "org/antlr#antlr4-runtime/4.13.2": {
+   "jar": "sha256-3T6KE6LWab+E+42DTeNc5IdfJxV2mNIGJB7ISIqtyvc=",
+   "pom": "sha256-A84HonlsURsMlNwU/YbM3W44KMV5Z60jg94wTg0Runk="
+  },
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
@@ -5737,10 +5998,18 @@
    "pom": "sha256-d1t6425iggs7htwao5rzfArEuF/0j3/khakionkPRrk="
   },
   "org/checkerframework#checker-qual/3.19.0": {
-   "jar": "sha256-qCfEkYPzpjInfSegpGc2hss0FQdEe51XAmEJS9dIqmg=",
    "module": "sha256-U+GJnd48UTyh79N2q/+sDmkH6OhKvV+WYkJjTJXk0Vc=",
    "pom": "sha256-KbqcXOGpS3AL2CPE7WEvWCe1kPGaSXdf1+uPmX+Ko3E="
   },
+  "org/checkerframework#checker-qual/3.43.0": {
+   "jar": "sha256-P7wumPBYVMPfFt+auqlVuRsVs+ysM2IyCO1kJGQO8PY=",
+   "module": "sha256-+BYzJyRauGJVMpSMcqkwVIzZfzTWw/6GD6auxaNNebQ=",
+   "pom": "sha256-kxO/U7Pv2KrKJm7qi5bjB5drZcCxZRDMbwIxn7rr7UM="
+  },
+  "org/codehaus/woodstox#stax2-api/4.2.1": {
+   "jar": "sha256-Z4Vn5ItRpCxlxpnyZlOa09Z21LGlsK19iezoudV3JXk=",
+   "pom": "sha256-edpBDIwPRqP46K2zDWwkzNYGW272v96HvZfpiB6gouc="
+  },
   "org/commonmark#commonmark-ext-autolink/0.26.0": {
    "jar": "sha256-V/yjp8ZYd8nA+LVv90JVLDSKQCW3fTuOhZcLx8xC5v4=",
    "pom": "sha256-XanTcFFaHnTrvo1S0fEJBErTQUXmJInFSrQPto4Weeg="
@@ -5760,12 +6029,12 @@
    "jar": "sha256-D70DfExN94Oq4Xz4ypiMktxNFxxzWrBMGzPRO0pslsY=",
    "pom": "sha256-IJRQLBPLFmyM0VoNjXSRjONcI8CDDZp+OJ2zcH/R0Pc="
   },
-  "org/ec4j/core#ec4j-core-parent/0.3.0": {
-   "pom": "sha256-kKMRBDNTwIfbP/LzSAKWc1ii5IgkXYh7OcIbZvc+3mU="
+  "org/ec4j/core#ec4j-core-parent/1.2.0": {
+   "pom": "sha256-e1meoCnhGPr5TphGVYMwhnzS8KBhLwa4OqDCKxhhtYQ="
   },
-  "org/ec4j/core#ec4j-core/0.3.0": {
-   "jar": "sha256-yt7wIHB3B0sRoSvkQviats+T+8L4SHAtk3GpYRQU1Vg=",
-   "pom": "sha256-/RtdTKFRGzy8nJGvde82Eii0+fsQAZLTyGVHGETdxuk="
+  "org/ec4j/core#ec4j-core/1.2.0": {
+   "jar": "sha256-dRfAjpG6CSX5Rwsh5Ti8D+rEg5j8ZQ6xuuivfJJJIRc=",
+   "pom": "sha256-2cvp6J6InW7isD5N9Q47HMIWiKDT3gT+ok5la9j2Q0s="
   },
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
@@ -5773,6 +6042,10 @@
   "org/fusesource#fusesource-pom/1.12": {
    "pom": "sha256-xA2WDarc73sBwbHGZXr7rE//teUxaPj8sLKLhOb9zKE="
   },
+  "org/fusesource/jansi#jansi/2.4.0": {
+   "jar": "sha256-bNkZkTI917L7KMqT16wSr1qGovUyeeKzWCezAxP9C58=",
+   "pom": "sha256-rECp8tDB7mMfw7CO+OLwvRS6IgEcp2/xvPZftWnq3zU="
+  },
   "org/fusesource/jansi#jansi/2.4.2": {
    "jar": "sha256-C3uLADqQ6kkVebYvURiCjkURKRTGVYmwD6pJ1ux4WDk=",
    "pom": "sha256-Lory+B0MmVUIvWfJid4ewhbrakdgk/WY9CFOz2ESjfA="
@@ -5806,6 +6079,11 @@
    "module": "sha256-x/njSbNN+LIRRw4imGJEnDzBPLweeMebKXo3Ryey5gU=",
    "pom": "sha256-kEBuKDkHRCqz88ZftqO25RdILNb4Ywgep70sggENrFc="
   },
+  "org/jetbrains#annotations/26.0.2": {
+   "jar": "sha256-IDe+N4mA07qTM+l5VfOyzeOSqhJNBMpzzi7uZlcZkpc=",
+   "module": "sha256-vvC4NSst/Uy3FV7MKjkie/FqPghme6vsZQx2sau/zss=",
+   "pom": "sha256-fr7Oreja2nyxfv8+AUkiw5Ai0qN44+LSRh8o8Bb/x/c="
+  },
   "org/jetbrains/androidx/lifecycle#lifecycle-common-iosarm64/2.11.0": {
    "module": "sha256-/kxO1mPdr/QpvhILVlf3BiWzSI3CsA+eSjQ0/vDvq58=",
    "pom": "sha256-im6B8cerQXDKpmVr/tIMxc6srLO/jyeuPrj0arfeFok="
@@ -7291,115 +7569,115 @@
   "org/jetbrains/compose/ui/ui-util-macosarm64/1.13.0/ui-util-macosarm64-1.13.0": {
    "klib": "sha256-0fkx7CJfvNcHe1KCZqRsWDkS9+v19YFl59UpLnsGVcY="
   },
-  "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
-   "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
-   "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
+  "org/jetbrains/kotlin#kotlin-analysis-api-fir-diagnostics/2.5.0": {
+   "jar": "sha256-1qXDJbX41LSZuuNE79E2n5DY4n10jkE/Pb2VmNzn4pA=",
+   "pom": "sha256-r5+ARTwkFdxLj2VlU9vg9Nq1NBlsbmNKdExhlVMKeQc="
+  },
+  "org/jetbrains/kotlin#kotlin-analysis-api-implementation/2.5.0": {
+   "jar": "sha256-1ZwbN+RT0K8OA6NowtxycFVtashLMOXZj3zmuBQlTDY=",
+   "pom": "sha256-xwGRNPuArXzAWSqvo/U+igto8ANsE9ebDTrEokG5X+I="
+  },
+  "org/jetbrains/kotlin#kotlin-analysis-api-intellij-api-surface-components/2.5.0": {
+   "jar": "sha256-aZUCiPPyEKYoIqYHJbojL4Ypad4xpca6qHFR1JXMkeg=",
+   "pom": "sha256-Ppwc1XXCansgIIrD3e5dYdZ+mmHzSCynh5hwFWRjYQ0="
+  },
+  "org/jetbrains/kotlin#kotlin-analysis-api-intellij-implementation-components/2.5.0": {
+   "jar": "sha256-39X4B4HKOKyrk79aaabVUePkkO5YVc3S5cttexsAMdE=",
+   "pom": "sha256-INiESSnTq0udeg9DgDQRHwNLEnEZYZem6gwihgc1m5o="
   },
-  "org/jetbrains/intellij/deps/kotlinx#kotlinx-coroutines-bom/1.10.2-intellij-1": {
-   "pom": "sha256-mA1PXFySkImEEMWrVHBl9pkuM6UmO6UDowz9p+CKiIg="
+  "org/jetbrains/kotlin#kotlin-analysis-api-platform-interface/2.5.0": {
+   "jar": "sha256-/Di5MIh56xonsmcPXVENuKIzjhOhliBzQtuiHA/b/vo=",
+   "pom": "sha256-t67umqGA4kCLeRdOwj2BGFyW6oNznmVST1kiy3eSTFM="
   },
-  "org/jetbrains/intellij/deps/kotlinx#kotlinx-coroutines-core-jvm/1.10.2-intellij-1": {
-   "jar": "sha256-HptLYGRMqN1eloetCWruACi9nTokr+0+OFZbIspybuA=",
-   "module": "sha256-r9K69RR3Tv6m2m2KZ/xxjM3bQtwu8OP80olTMAPndkM=",
-   "pom": "sha256-CzMyJEavGKJ6nGpET9xVEW23Ptfr2owWlKMMI3TcR4Q="
+  "org/jetbrains/kotlin#kotlin-analysis-api-standalone-implementation/2.5.0": {
+   "jar": "sha256-zFImECRb/ZBSW1oX7Dy+5V2857C/kVIVyIvuhZrVQW8=",
+   "pom": "sha256-NwO+ofSbUvZDxOBLslOZd5v3a/olJBFXCqLmUGd+a84="
   },
-  "org/jetbrains/intellij/deps/kotlinx#kotlinx-coroutines-core/1.10.2-intellij-1": {
-   "module": "sha256-GQ4jRA22jXlGGMoixyfR/7sky0nVcGV0jb8xy9Cfo6g=",
-   "pom": "sha256-kPKhVsYpJDt3h5LQPdQyGE6QcVAwGvx6DZJpmLY32qA="
+  "org/jetbrains/kotlin#kotlin-analysis-api-standalone-surface/2.5.0": {
+   "jar": "sha256-nf83OmgE1frMF9F8spZF1+D0jnpdoMyq/D/zMW4nYIM=",
+   "pom": "sha256-MT6jNZ9rSCgeiXivHq5SAKITb2h4+lE1zxTUAhXcD9Y="
+  },
+  "org/jetbrains/kotlin#kotlin-analysis-api-surface/2.5.0": {
+   "jar": "sha256-lj6g9r7dFbuPDflk2bTFPmIxkpPa3gdnaO41GOZi72Q=",
+   "pom": "sha256-RXXgY6rIwIt7Ddlg4BSLJ3Yd0rWz+vJMHXab4DUJvHM="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
    "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
    "pom": "sha256-lob6jxaGeyq6LlwOTPxKCu7PWf5t5Bn4n3vYOP3ejnQ="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.10": {
-   "jar": "sha256-OVPSg+dxDJkGcuQDqH3zk9lyapvz4XIZTrtcM+Bi/LA=",
-   "pom": "sha256-eCQqlED5JADq89+NIQitcG9mmlMSWEWn0x0998TeRDk="
-  },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.21": {
-   "jar": "sha256-xc1qSb0HK1Ka4QgJERwWp6oPkhR+ldKINUAX/WV5lGE=",
-   "pom": "sha256-S5CeQtVSQlICeNU5fsoe3ViSH+EolC7v+VptonnC6yc="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.5.0": {
+   "jar": "sha256-aAd+SNpv6OvK8DNx634LAQPnUlboo39Xtg/Y5I0+a3o=",
+   "pom": "sha256-k4TdYDZXtgYm4aHbNIVLEV5KBtiYrsHyXq1Aq7tsA9c="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.21": {
-   "jar": "sha256-nnG6ibbSbkagh9T4tkvC8Kd0KC6nefwIsmUn0KgNT+g=",
-   "pom": "sha256-nZtGJ9W3u4YxRXBhJ18hUk2HS4ZVUK3exPOwKdgmWBc="
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.5.0": {
+   "jar": "sha256-8+jDOsL5Iz5z6mztEu+IPCC0O/JKSY9lTsgtLWt8848=",
+   "pom": "sha256-KGIXnsDlXQdqlijI3ARqGFtMaRQWzPUUgX/zDz3zy3k="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.0": {
    "jar": "sha256-UWi4ZpRfasH/y21MiM9YJJcklGnC5KTq/AvNNbWiZKk=",
    "pom": "sha256-hW1ZOVSJJ26T7bQ5DJk5feg+INJ1csUjjFbtIeQ0M9o="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.21": {
-   "jar": "sha256-0YSfm5gDP1MzkFQJB0ypDmoOFyWM0OuL76R9eV5pWEE=",
-   "pom": "sha256-V/PEMN/sLldbsbZAVUEqzhLU7V2aAuuXqF3Uf1NwHvE="
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.5.0": {
+   "jar": "sha256-UK2JOmGcrM2S8GaUoHtxrQt5K/vPjvXgY5vF2W4zkbc=",
+   "pom": "sha256-CmlL/ggUwgzRzeaBDsni4hInpWi5q5H/waPeBVFoAP4="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.0": {
    "jar": "sha256-B2wKf4TTA/HjkHdEEMhni4tYT6o/ZCQ1+T0uToHavnw=",
    "pom": "sha256-SFyj1RGqOEIH21cG4HQdx5rORdQOBIn57ylzGq+xT3w="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.21": {
-   "jar": "sha256-MVKz4fuqTUjzaBc0osDvxDg1mkjIo8XKwA2HRnDeE3c=",
-   "pom": "sha256-bvXLkOLY6nX6+exmjTBra+dijxHr1Bh4qCyuPhfb7fs="
-  },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/1.8.22": {
-   "jar": "sha256-uvVQwvU+v+fAU90U53bw3uGN0mVV6moEWo3s9zzNXfg=",
-   "pom": "sha256-1KVXNZRKhQyY9LIOzelvY1meZVLXdi7ZpmaTBRke3KA="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.5.0": {
+   "jar": "sha256-jMA9jAAhsHlPW49NODCBu5+aiwubfN1d6UMKgi3kMX4=",
+   "pom": "sha256-F1Kyv5ecc0k9vm/IazlVIYLGn+fnVER4HD9afR3u+zY="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.0": {
    "jar": "sha256-wrJejByT7EFrpDJ/XjHq7A8MiEckG5NT4pS4253OVk8=",
    "pom": "sha256-9deFQBCOe7yRYiU85SxCUH6tLlMJRSE90qO3k7WQxTw="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.21": {
-   "jar": "sha256-7xlBnHZeeshARGX6Amyo/E27ioIt4Px5qlPI3OKfHQI=",
-   "pom": "sha256-4WINKxgxnPdJXcZ2l6sDuiOn1tnaaFKFiEp6iqCK6JE="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.5.0": {
+   "jar": "sha256-FvOJJy1r/SoC3emy9bmQSN6KVf+gOHesy0XsRvuhW4E=",
+   "pom": "sha256-vyLbtWXujwL6XITPTY4Sahue1KriCUVIFfJDk/9jHg0="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.0": {
    "jar": "sha256-rZYIFSdA6S2Uoni0/yyoLEv1/47yGSIOPAeutVRjjO4=",
    "pom": "sha256-Xh7RVsuNOLYeLMxUbb2LK953g2frKY+Idb2CD7/QsPI="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.21": {
-   "jar": "sha256-dc1ZVkBWl1WeaSXrxYCESaLhIALU8BcnUoGtPUwMeYU=",
-   "pom": "sha256-YZ0XyIUyGUnqoWevCELK2Peqg6SpyhBR5d4E0RpsD0A="
-  },
-  "org/jetbrains/kotlin#kotlin-compiler/2.4.10": {
-   "jar": "sha256-2xKxrw2w4Q7u38FdXawDFmBOXFVjIfYOO81zB1pm8KM=",
-   "pom": "sha256-Ojv0ycNoQVmJDogbLfTY7nnZ/BBGNkykAKKAd8zqLiA="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.5.0": {
+   "jar": "sha256-A9GcUaQN+YPDY6GRhMF2xGFZ+Fs42A9hWLuvbrKA5vo=",
+   "pom": "sha256-AIWBeFcpi98PDT2tiYehU6N9ZqgUji+rV6PhDxmahzg="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.4.21": {
-   "jar": "sha256-Y09cF77VhUVIII8pAQcfLq1Zk/+tJbNP6hZo7p4xS1M=",
-   "pom": "sha256-1a9qp0POD6lAsASmy9F3fbCnYxnh2qH97ZsDw2GqA6M="
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.5.0": {
+   "jar": "sha256-2ddbO+twaitMLoluhmnS4w9yKckgwTO3qP9VjasYESk=",
+   "pom": "sha256-iVyCQZ0FHjhuA3KeJ2Lgg7WlfGybjzAtzWfUj1h4CTs="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.4.0": {
    "jar": "sha256-9Ubws2mcSYTzIN0DCA3gXK1hBkIIuo833w0/j0p/0Uo=",
    "pom": "sha256-FDeTYnOC2QXtqT4VKijJk/YyP8S3SDcKRce63JmRShM="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.21": {
-   "jar": "sha256-CVkDxMRxO/kaVi0ibXugRkz1Qk52NC1Ife7ElEUasps=",
-   "pom": "sha256-wvGAZfoY9eku/xTzQCnk9wBSARBwZVEgeWrbznFnrWU="
-  },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/1.8.22": {
-   "jar": "sha256-Vn5ckCywMC3IRE+/H4/A4PdqlQd85geUPsUDJw7kRw0=",
-   "pom": "sha256-0f64h3A8sM7d24Jxc+2pc5Z4TyvL+Se6MZCcDcrFFT4="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.5.0": {
+   "jar": "sha256-COnsvwpG/QKo5pNtY+wH3q2WA8UW+/NliiB+hiZmbkc=",
+   "pom": "sha256-i/DfLEsuwj3h0otB1kVvWoiqhu2VKp3KNAGbgsxGWg8="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.0": {
    "jar": "sha256-ODCTr14HhDW2AEPRm/qD62GRvg9NE6KPscig86sk/mY=",
    "pom": "sha256-yzbngPyznuCaq245j5vV6if5grtuGTKXQqIOsuvcKTY="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.21": {
-   "jar": "sha256-ez7yRnTlvP/K38TkMgLqMUGUk57LzdkKR3Cy8bBODQc=",
-   "pom": "sha256-lSNqOn6ZU1ReL/fG3A6n/+snVgAA8gq+idxTeQ/sPH4="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.5.0": {
+   "jar": "sha256-aOe2BluScOZBQ7cxVomBgvnBZ8SSKtkh1cF5GHKlL40=",
+   "pom": "sha256-GG1r8Y/2SkNRvJMmYT5NTzetCiWu5zBoN+2aOEQCJhc="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.21": {
-   "jar": "sha256-L434nHVntvcyuD5xhK97ucA57NYpDAgF/gFdl0O7XPc=",
-   "pom": "sha256-X0PXyuVBBM8KzA4Pnbzg8T8d8MATglaw8ymfX/HgSgc="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.5.0": {
+   "jar": "sha256-CtJSOtmWGyEhsUPpp0PGadaOp4ZuIlUczozloi7Fuy0=",
+   "pom": "sha256-Xt2vJZGKKb33hA6lPLtJNR0lAtI88zGD2GtM3JfmYAQ="
   },
   "org/jetbrains/kotlin#kotlin-metadata-jvm/2.2.0": {
    "jar": "sha256-UBIirn1jUn5V8uXmRfGNTv8sGQdMhbm8BVhm4+0rF78=",
    "pom": "sha256-Vav6RtrO+hAxYMwE4MUeVgq6DKIyAD/bz7TtjN05m0U="
   },
-  "org/jetbrains/kotlin#kotlin-native-prebuilt/2.4.21": {
-   "pom": "sha256-HzlaZ91gzuV8V/xK7OOzNV2728HXpyag47Unc+YAV38="
+  "org/jetbrains/kotlin#kotlin-native-prebuilt/2.5.0": {
+   "pom": "sha256-Ibd0OLcpe3XgDbA9rFAwHnb/5jvucOIIVfIXw0bvKcE="
   },
-  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.4.21": {
-   "pom": "sha256-ILF0HPxTH/iKG9QzBL2Q0PPm1aga9LsCwsO2tSEa2V8="
+  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.5.0": {
+   "pom": "sha256-09JgjllawILE0gEbrn06RjQQO8OfluHQ1BH+GIcXc1o="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -7409,52 +7687,41 @@
    "jar": "sha256-cU30voGVRf9N4fNqohg+DeqUtMjN98op6ciZGbrzY2I=",
    "pom": "sha256-89F2jvL7UxBIPb6R4w6fo2x7Pi/e5pRaCLujEBQtKcE="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.4.10": {
-   "jar": "sha256-JaGu90VNRlSOyq9RAhsOUuOBQaYu11rxJNoQm3MkxOU=",
-   "pom": "sha256-QljwIS9L1y4wR/farOOODeLr/z9+kj6DZDH9j1sZGJ0="
+  "org/jetbrains/kotlin#kotlin-reflect/2.3.21": {
+   "jar": "sha256-M+N9nfqGx6Kas06XW19KEoe0WIeGEQUfNIVlIiDBoss=",
+   "pom": "sha256-fjwv5c80lKm0dSVYDDjDXEPW42guagsvVllU4Zpy1jk="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/1.8.22": {
-   "jar": "sha256-9+OWnVKNBJwKKxgg5bFjjrCKEUTTUeB3LdG3tQxtyzI=",
-   "pom": "sha256-jb3YN/BMY3Y9qKO0ZpXLdHcyVLM6OFv8OGiSqV5uQzM="
+  "org/jetbrains/kotlin#kotlin-reflect/2.5.0": {
+   "jar": "sha256-q3Zck2jhM9mLbeIfkMYpJIczsahEFH0GMTIeSnnYynU=",
+   "pom": "sha256-insiepzy10kTFUjT5XXarZSDx5RQV984LTOY2yuhlEE="
   },
   "org/jetbrains/kotlin#kotlin-script-runtime/2.4.0": {
    "jar": "sha256-GW6Oy/Y9r0d+NOZ8L4ce4jKue/izd0Mth20bv50nPeM=",
    "pom": "sha256-znBcUOfgr7IimKz/Cpg8226g9/4tG0c87kKzhAW8NX8="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.10": {
-   "jar": "sha256-9KWzDC/fvjhrCXEBt5idvuo3Q8BjlhNmZHhOCOFcaJk=",
-   "pom": "sha256-7c8OLNcJZGxOWUW+DwpJIKDz9BfzKHVnRqKdkrI7FZM="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.5.0": {
+   "jar": "sha256-qZCTLGp+JMBtqBOPFkE2bzzPa3Z8eacDyJPk0Zh4niE=",
+   "pom": "sha256-+ZjJifBVkIixw038McaoFc1Eiu+QzCvvFWoyWCRejbA="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.21": {
-   "jar": "sha256-pljPWQKhUloGwmSl5CtDfpemZ53e74ymQSRvJwz2oBM=",
-   "pom": "sha256-Ql0Wg6kD0IWhcYEikYJCrWrQJGx5KDeGaXOV5NOoyAE="
-  },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.21": {
-   "jar": "sha256-Z4F+7uE9ofgn96ublh4wDCpsYSwpDf67Etsur88IE7M=",
-   "pom": "sha256-W/FXbxUZ707gezVHC/ebkh07AhK1K84uIzPojsVL4lc="
-  },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.21": {
-   "jar": "sha256-qaL0qrLQHr7DqLqRxMwHpFiSBYZzeOmIVPKj0Ozw8xo=",
-   "pom": "sha256-zw/TNOI/QdGljRx4S2Hoq7PI/0HzSMYxln+YyNawOdQ="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.5.0": {
+   "jar": "sha256-j+JGWYuJs70D2jUQcqN4JyCndOR4H0j+rgi1pqL0QXY=",
+   "pom": "sha256-rScGL6Bo0bKZjO2syQCooFMfrhV7w0pCGC7/Nv2eoTA="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.21": {
-   "jar": "sha256-V5ToS7g7hVVAwRBZl6WWN0XXwV0SZUuwcwS7EVVkp8s=",
-   "pom": "sha256-WPEcp+0hLrJr+EQW7jmncUYY8Epd0RnAnTcIy7w893E="
-  },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.21": {
-   "jar": "sha256-8AvAU4ZdfChk4mCHzlC2Dui90w+aJSiQ0ho04105jxc=",
-   "pom": "sha256-+d5oz0nzViUv5K+RhfHdOipc9sojbaA0Uqg1E+Ij2/w="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.5.0": {
+   "jar": "sha256-c0cAwkuUVZqroM5mdPhGem2wKlPcE6miKkZ8eCgESBg=",
+   "pom": "sha256-Ibaxudn8z9vYsm9HZJDZOgOKyAdddcluu0mgi0XSBdk="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.4.21": {
-   "jar": "sha256-Y7OBAYp9RSIXldGDARUPuAodAPMKrnvgVQq4b53dDOg=",
-   "pom": "sha256-UxIpC6+mhkirXeRIeTKFK+KiEqdi7TsQOEjvL6sc7Ec="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.5.0": {
+   "jar": "sha256-on4VgalMshm8TDCG0cYL/1Q9Nl/gZbn03gM2QZCLiNo=",
+   "pom": "sha256-UnKKvIKaSd6iQ6+/J8aAcsg4gWyb3Ktx8Sfgq0mwF/4="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.8.0": {
-   "pom": "sha256-oHXsRsyN/ShG5FR9QaeyLRZJeoLieDA0GTEvuJd1e4U="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.5.0": {
+   "jar": "sha256-pDUiQ5O6xB4od+XijZb9OcbwaIAmA60xBml70zut/so=",
+   "pom": "sha256-zANMoSAcFrBh/P5zjiVENM6cj1FM9PtgMstkp/Fhl2Q="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.8.22": {
-   "jar": "sha256-0MI2XiQ373DzRYbVDwVXQ/eXFrz+ZeS8cjnN0mae98U=",
-   "pom": "sha256-pysR3wi1Mi16Xo5iB4nuPkz+846GxDDn0RO/qeVMWB4="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.5.0": {
+   "jar": "sha256-k7hlv0ovTDNpOlDu0+W9yuYq393mx+OapAYkziM0BpU=",
+   "pom": "sha256-W4+l6WYJeisOY9O0lqpbr8tsVaQaRNFAT8kEgh5OQ5s="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.24": {
    "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
@@ -7468,9 +7735,9 @@
    "module": "sha256-fV4z3nFM3ddQeGQgmMvL7pfBg5jQNLd9MrSwdLlQOTk=",
    "pom": "sha256-/Xtj7fb31urrwWoYVgu7koszQlYepcnR92kZiw/puYg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.21": {
-   "module": "sha256-rq5PJGiOHdfr7mSKsrEr5oXL4z6ccrwUOXMKeU1uLVs=",
-   "pom": "sha256-YCAuh/OAVQGHZZTDStpja30zekYlFu3BOEKKbOEpbBU="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.5.0": {
+   "module": "sha256-uPjb9gHVWfD0cCC+72WcaZTb/ywkW0v6NtU8FG4pm1g=",
+   "pom": "sha256-XBFerORMsosimaU5HIgFY87t8KJPQKdRMIO9oAdx66k="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.3.72": {
    "pom": "sha256-nVoT2avDNEXhNm0livCnfkLwGUWs73wJF7nVOYVOL84="
@@ -7482,14 +7749,6 @@
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.20": {
    "pom": "sha256-NiLRBleM3cwKnsIPjOgV9/Sf9UL2QCKNIUH8r4BhawY="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.22": {
-   "jar": "sha256-BV9cskKH+hBhAJlae0erkhJrgegy6HX1+izwvVVpPQs=",
-   "pom": "sha256-T5WKqZPVmE+PXr7UFGVipfOp9pW2BJyfKHOBN5ytqzM="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.4.10": {
-   "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
-   "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.5.10": {
    "pom": "sha256-BtEZ8p4iMjNxAX2mfRDHShVrFfINnIIRalf+4UVMbGg="
   },
@@ -7503,18 +7762,6 @@
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.20": {
    "pom": "sha256-OkYiFKM26ZVod2lTGx43sMgdjhDJlJzV6nrh14A6AjI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.22": {
-   "jar": "sha256-QZiw6vCQpPJbb35aWVgfQxS6jJ9s0dE+6dNI5l7Y9wc=",
-   "pom": "sha256-ko8hhyF0djE8uBbUgHC8dlSqO5pa6B0/xfjCecyPjZ4="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.4.10": {
-   "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
-   "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.8.22": {
-   "jar": "sha256-A6XDllzDcFESjmTkZ0jjlLa9TJf6gcbeb8cr/UTjQhs=",
-   "pom": "sha256-WW9KYvMIatmPDniz4le6WyR80xO/+pgY5QlpYhDoOjc="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.1.21": {
    "jar": "sha256-JjvcZ54fYgEtt7CReWJ5ttcc829Hl6mP8azgWDXyAcg=",
    "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
@@ -7549,38 +7796,37 @@
    "module": "sha256-wkpH3L2Sldd29EO+Qdd6wkUwlgHtBTcR3uKwJUvgLbY=",
    "pom": "sha256-gZT/eanuJKf6P3SmsXnAShhZ3ouYek8JgwVuWUUXId4="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.10": {
-   "jar": "sha256-TsApO8N1FCOyA/HYSTJRxXxC5z62N3prhWDQl0/wpt8=",
-   "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
-   "pom": "sha256-n4HyXpa5GRUzkt7VO9MyFudmJJCc/QgKPtsnjUT8NPA="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.5.0": {
+   "jar": "sha256-YWPN1+Y10Bv58DKfm05/Z7tGRUSXwjXoLRKf7kcBg6c=",
+   "module": "sha256-zTxNujuAYlfo+2t/4OGtTsk2u4Hv4uqa6WCBCgcMtfg=",
+   "pom": "sha256-lzuSUItizBVx9arVgqjhwHArf8Mn/wbEC6SI4CcsspI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.21": {
-   "jar": "sha256-vYJQIQWEy2WYR9zpzaZg+OmQbl3vf7686pPcbctqiKM=",
-   "module": "sha256-A7DfZ8DNdKlIpFxbA8S7z7MaubmHn7OArffBh7ZZS38=",
-   "pom": "sha256-uSsj7JxESyV4uYUkR1Ze/HLCSz6ne0w79OZE9oXu7wc="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.5.0/all": {
+   "jar": "sha256-rUFhPyFoY4pFbvlDqzdYaUi3xV6xI5KffM7FpoeGLz4="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.21/all": {
-   "jar": "sha256-dNnXzxErvz0UYSu5+4Z0VqCuNjmNMw34F48N5Cph9HY="
+  "org/jetbrains/kotlin#kotlin-test-junit/2.5.0": {
+   "jar": "sha256-qWFf4VRgVbBL6AaRtJqlToZcJN65ndDguHMaggBndMw=",
+   "module": "sha256-GgSGUfygayTNwW5sqDP+I0X04JFHPxW/pkRT9wxrP8o=",
+   "pom": "sha256-D4YP2PNPQB0M6Ta5uqcmf/HDQbi8gnK9xcpGHwvw+UU="
   },
-  "org/jetbrains/kotlin#kotlin-test-junit/2.4.21": {
-   "jar": "sha256-7ReNy3bqlKzI6TFxeCE6ZQkvTs0BM7p0iyPEChGGXr0=",
-   "module": "sha256-tK1ItasOjzQ3H8s7KPCJghPq2U/EJVTSm4zrO2aPFWk=",
-   "pom": "sha256-eO+qM1KpaqaPzCZehxVKagsu9v/Z2iKLkxXgREful/0="
+  "org/jetbrains/kotlin#kotlin-test/2.5.0": {
+   "jar": "sha256-bRdLSFpAd/X5E/vU0uxaxNsk38Wc+cefTwY3NsMbtWk=",
+   "module": "sha256-K+1UFwD2qRqTkZ1wpOhTHriyQaTKwFRVKI0QuT2YUw8=",
+   "pom": "sha256-7uSgg8m+hoYJ4HsNjFgsl/LWOH8G4Zi0cplnuowZDlA="
   },
-  "org/jetbrains/kotlin#kotlin-test/2.4.21": {
-   "jar": "sha256-S0P0Gb9Bqe3gcJRlLbl7UDSYSozcZC88Wyv9R2f242U=",
-   "module": "sha256-kHPEUbrq205O6BN4imnzf2F3gnjZtFg9QpLu3q89a6A=",
-   "pom": "sha256-RPI7SGxKAFsZy29+SnV0OVu9GIwWmZ/xUkVazAC3jv4="
+  "org/jetbrains/kotlin#kotlin-test/2.5.0/all": {
+   "jar": "sha256-4zA4S2tNVIbmkA+cQQ5F6CKicZijCqfhLwAUT7i/caY="
   },
-  "org/jetbrains/kotlin#kotlin-test/2.4.21/all": {
-   "jar": "sha256-UdIWB5O90UU5CCmlug3OtF9eApJL5KrGccORLkr8jJI="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.5.0": {
+   "jar": "sha256-TcXsVKkkwNZtb5GOZ6oopWknWmTN/aqxEGHJ65uxa2c=",
+   "pom": "sha256-KQ2FcZQ926A7YgoFwLWNOICiGXmxr/nRdERhAisbEIY="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.21": {
-   "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
-   "pom": "sha256-smsctkgAAVGdRlBYbNxgVOotLUhv8zJDHFQ+uPdvQc4="
+  "org/jetbrains/kotlin#typescript-export-standalone-embeddable/2.5.0": {
+   "jar": "sha256-ib0mOe592Fcn+tK9qwB+8gHuOepURFgNZun8jJQchjM=",
+   "pom": "sha256-Hz0dTq88W4UyqdFeZDTLXgtGgeNc36dhxzXzEahvnbg="
   },
-  "org/jetbrains/kotlin/kotlin-native-prebuilt/2.4.21/kotlin-native-prebuilt-2.4.21-linux-x86_64": {
-   "tar.gz": "sha256-STXYyNqQotKo/1HafSwmTA1gJuHTWo8WniGNkgmWVng="
+  "org/jetbrains/kotlin/kotlin-native-prebuilt/2.5.0/kotlin-native-prebuilt-2.5.0-linux-x86_64": {
+   "tar.gz": "sha256-H0VgNZIhHwvVwj0x+YRmJd5LwWpox8UAEeLhqCeCwlM="
   },
   "org/jetbrains/kotlinx#atomicfu-iosarm64/0.28.0": {
    "module": "sha256-mu4Q4cU5n8qRVg5ib21XR1kkwX0q6ehNRxmuKdAi334=",
@@ -7706,6 +7952,11 @@
    "module": "sha256-kpgCjz11BHs+QSdFl9iK4gLFmoyHmJJHadEgOkdXjsM=",
    "pom": "sha256-Lu9uDGgGK7h1lWYaHGeajJ/4JJy/qA4lF394vNcXqAo="
   },
+  "org/jetbrains/kotlinx#kotlinx-collections-immutable-jvm/0.5.1": {
+   "jar": "sha256-1eS7JdbpD3RxZis1ACWeJHUjpBDmqCDcxAANOGsMJIw=",
+   "module": "sha256-KHZ5Cs3XoHxXy5htiv1qItadT8nBPLnyUGfeqUC/+P4=",
+   "pom": "sha256-lu/eMQRvsSU4uIj2qUE4v4qbDyic93iZ4DULibXZ8sU="
+  },
   "org/jetbrains/kotlinx#kotlinx-collections-immutable-jvm/0.5.2": {
    "jar": "sha256-bX+E1URkT6hXu6gykoIM2x4NrkCPpB0tztkD0pAoZGM=",
    "module": "sha256-GbI+vftb7vYT4RFca+0SyZh/3lV4xS+/SgeI3o6alNQ=",
@@ -7936,6 +8187,11 @@
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-iossimulatorarm64/0.9.2/metadata": {
    "jar": "sha256-vXUrrtMxrXk67VNatu9tcZqwrf4+b+OM3ymHn8R6UjM="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.8.2": {
+   "jar": "sha256-PagF6dov88sRn3RNzRHeahjjKluTNRjxdBi6V5XPp3U=",
+   "module": "sha256-zLwAxm9EwR025LLI3him8gFK409V2vIarbRpXuB5qjs=",
+   "pom": "sha256-FRY1+uo9dZloCkuDrXiLcAAmFtXFdnSdh+RNgxM3iQU="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.9.0": {
    "jar": "sha256-Q6jJ18VGBiLE/+fnyUQ3Nq8aaRgzFrUy3nipqvqGtjY=",
    "module": "sha256-0RrPnfTLjwsBXNARZici1ySQwIiZhCJOpW3+TCc0rqQ=",
@@ -7965,6 +8221,10 @@
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-macosarm64/0.9.2/metadata": {
    "jar": "sha256-VsIbLy7fYs9WeDb4Az18KLaRlC2gaEUEla8+Fn1IXa4="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.8.2": {
+   "module": "sha256-Rr6OR2rNrlReNYRmWuWDzEqYr8YU6Ms9DGTI1Puvk7o=",
+   "pom": "sha256-VNISwY3EmqVjNq7MgqP2u09ibxRiS0xZ3WQQifP15e0="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.9.0": {
    "module": "sha256-hhg+j506LZqCiIN4+tb5V1hhk1nkXfty7K9sCwcmOFA=",
    "pom": "sha256-1DAvY5qQe0AlwH89LuQ+3KC369+2rtWA2k0gdjQLIGc="
@@ -8007,6 +8267,11 @@
   "org/jetbrains/kotlinx#kotlinx-io-core-iossimulatorarm64/0.9.2/metadata": {
    "jar": "sha256-hpXgz94p+aVzQhDHGBOX4bcCKbzS5QshOBlpTusQ0+A="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.8.2": {
+   "jar": "sha256-YQdwzIVe3xxX2fzXxp/QQK9Xra+INFBfkYBd5oB4PRM=",
+   "module": "sha256-CwPCv3wseY6naj73f/gPOYVNOFhBsefR/jbFxQpRXd0=",
+   "pom": "sha256-4gGfv0x3cnzBGQLazKfnHBBtW/ALFBrnUqYZjakVscg="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.9.0": {
    "jar": "sha256-M4hyFI+qSkSsyb+pE0OBPVF4To1H8AWtRAZkcpf4UEE=",
    "module": "sha256-GtjQ5PgKNhxWevWqkEYHYp5TAN7hU6RnPmUX+HayFDY=",
@@ -8036,6 +8301,10 @@
   "org/jetbrains/kotlinx#kotlinx-io-core-macosarm64/0.9.2/metadata": {
    "jar": "sha256-kASX7DDiooiHw1PY12iNw1HUfuoVgGz2ma1OwEcOiEs="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core/0.8.2": {
+   "module": "sha256-5HEw0i3rmVYcjoMa96o4FP0ZjjMKCm0RbFIVN2j9ocE=",
+   "pom": "sha256-yXvIo+dC1U/J2Vp2EfeXDYVTrM4zvhdfGnyCEK5sGiQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core/0.9.0": {
    "module": "sha256-+QJWEkHN4gRxfh6u368DBumKuZZ5rLemY6rqgfFaNiA=",
    "pom": "sha256-rYa7iYQNaLA2Wz0hnRACStrUxkZOBBNsakKeG7do/qY="
@@ -8157,6 +8426,11 @@
    "module": "sha256-c7tMAnk/h8Ke9kvqS6AlgHb01Mlj/NpjPRJI7yS0tO8=",
    "pom": "sha256-c09fdJII3QvvPZjKpZTPkiKv3w/uW2hDNHqP5k4kBCc="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.9.0": {
+   "jar": "sha256-Hwr6FyEQ5FpyMe8bRK6P2Eweuv+W8/w61o74xIEgtZw=",
+   "module": "sha256-cMh+MWGSq3cpqmOZIgKQ98jZ/dTZNC3J+cDkKFarNG0=",
+   "pom": "sha256-hxkNQ05icv7WBa8PztFfa8CC2KVQQMUZjm1LLWovysI="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-core-macosarm64/1.11.0": {
    "module": "sha256-60h/Uwj/32nsAgl+h5QYWbkLqDhR8whSxC3DGDkwCPo=",
    "pom": "sha256-GShChBDwx15WVscC3LcrhWyrx34Q9/u0CbH/HpUzuvE="
@@ -8185,12 +8459,17 @@
    "module": "sha256-OdCabgLfKzJVhECmTGKPnGBfroxPYJAyF5gzTIIXfmQ=",
    "pom": "sha256-MdERd2ua93fKFnED8tYfvuqjLa5t1mNZBrdtgni6VzA="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.9.0": {
+   "module": "sha256-jNEYEwvyIIAgKeI5l0oz0nL00COlYQ9Vfs5rD4mV+J8=",
+   "pom": "sha256-lTt2Dcs2Ooqgz+X5GMPd0SRmh4XZGKw/QAsZGZasrJ0="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.11.0": {
    "jar": "sha256-u/MAVSJCasS6Ks1tw49H6loydO6CuTK4hBg1x+rdq3Q=",
    "module": "sha256-093oGAZbawtfOhC491ivJ5bgqcdceZ1TRCWz2W4hi2Y=",
    "pom": "sha256-YcFU4V9lVKvdDb6jwvLPvp47o/66HhK0VvIWxQVN6gA="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.9.0": {
+   "jar": "sha256-mKuxMrA+EbgDGNRTUOyeu7VFPSZQXoEzG/LupxQ7b74=",
    "module": "sha256-Ulyljv7R1umPyqpU1SVREZDtF7uOVnP4TSiZnwi8Zbc=",
    "pom": "sha256-s3U1BAhN78b0c6JYIz1gPtoTPEe40oYs/olDHNKcxfM="
   },
@@ -8221,9 +8500,10 @@
    "module": "sha256-RM5rdW+TyQrD2nPzXtCrA29Dtz9X81Y8ysnhUvQRJy0=",
    "pom": "sha256-3G/845DzKNm8p0CmO5EJKv0J9Ec6HyqA131ks8W1BdM="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.4.1": {
-   "module": "sha256-yPv95LXuHkGmkXUWXoOZkdFQFmWnWQ4jFiMmUBrGEiw=",
-   "pom": "sha256-Mtk0fHEBNfvnCnAZKFe8c7BpWZYu3s//MZJgOb4kuGE="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.9.0": {
+   "jar": "sha256-2UzDTK45JGoa90/aY/nEgSzhIhbvZB1fo7u7U5ppItg=",
+   "module": "sha256-u634x2urP82I/ORbO7tj37FIfzgCHhvdg7+5MQ735po=",
+   "pom": "sha256-azQzwqqesmYo26vxbJYzTKqzD24HcQ0Q7n+HkGznMN0="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-macosarm64/1.11.0": {
    "module": "sha256-SaG5pIQeGqJ5JHDw4HkFewaEnU1vuP3Erx+TRhlHWlA=",
@@ -8237,9 +8517,9 @@
    "module": "sha256-kxa2Th0N4KjHQTS0YJFtz20Z5ieUG0xO62PgfpBxEa8=",
    "pom": "sha256-K9jF550v7oGDpF7YaQJOHXRXGTaWCxgSXWA7Bxj1NuM="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.4.1": {
-   "module": "sha256-6ZIjAK/2Y+VezvfT/KMFy2ChR1Wx+YDZQDnjwcq2Rcw=",
-   "pom": "sha256-dkrPeeNju9YeyL+dUcOw2XzryNCLSTjDBiPA+vbRNaA="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.9.0": {
+   "module": "sha256-T8E+xBK3uaIToX39qjNkV4Ab4W/BZa2GsLcxT9CW5ww=",
+   "pom": "sha256-mUGX39Wqub9VhVbCFW/eIoK6b8OtR/RmoIznk1zPR2Q="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-protobuf-iosarm64/1.11.0": {
    "module": "sha256-XGfZl8FdnTdefyC0GMptvl7pM8CQcxGOWUnaA6DLHck=",
@@ -8432,6 +8712,10 @@
    "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
    "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
   },
+  "org/lz4#lz4-java/1.7.1": {
+   "jar": "sha256-8RZ6RdS4ACBTZw72mRymbRurncwD5O8AGDZ00vP7nKw=",
+   "pom": "sha256-LLcm2JCYwUGHnM6tzuUyrJmpwBbVQp5EASOqES/JagI="
+  },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
@@ -8464,10 +8748,6 @@
   "org/slf4j#slf4j-api/2.0.20": {
    "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
   },
-  "org/slf4j#slf4j-api/2.0.4": {
-   "jar": "sha256-V/qHRZms6SWShrmSU9eod6/dLbSwemgnrGyEfKXWAaI=",
-   "pom": "sha256-hbGvBTVmXOjyOiufH1gcweeHe7EokwQUCCdzEhbHj/0="
-  },
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
@@ -8489,12 +8769,9 @@
   "org/slf4j#slf4j-parent/2.0.20": {
    "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
   },
-  "org/slf4j#slf4j-parent/2.0.4": {
-   "pom": "sha256-3J3If1Oor3Ie5J27UhvQbNoGE0IU/a2UANhyp1Qmz/0="
-  },
-  "org/snakeyaml#snakeyaml-engine/2.10": {
-   "jar": "sha256-yZ2f1mx8JR2IGpzZUIm3yARMKaGwKYPXA2mBvUNU7Dc=",
-   "pom": "sha256-VhQsopiYjPZNplrivcGYNJIdc411qyN2Go+sS19YMUk="
+  "org/snakeyaml#snakeyaml-engine/3.2": {
+   "jar": "sha256-iNgWMWoZxufEiwTcc3RSKtQ2+lGrEFQH6VuZH4bSEWc=",
+   "pom": "sha256-qdmf17qcJ6rRvwkyaAecRuAZn6eBTG6SgwlFhri0FWg="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -8505,6 +8782,10 @@
   "org/springframework#spring-framework-bom/5.3.39": {
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
+  },
+  "oro#oro/2.0.8": {
+   "jar": "sha256-4AzNrV3360P97kQjLvZGAr9jgHwtEzp76Dugn9Sa8m4=",
+   "pom": "sha256-mqnf6y6F4dXnkyyHFAaXzswrD63ZM9Z5/UIKLkODGoI="
   }
  }
 }
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 02c2461b7d61..5331f5c06c2e 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -29,18 +29,18 @@
 let
   gradle = gradle_9;
 
-  version = "3.15.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20261217";
-    hash = "sha256-inpIHyhajo7C/DepHKtgc9GF02Y07U7upzPplyQF8Vg=";
+    tag = "r20261228";
+    hash = "sha256-NyevNsKXmsMVxitIqkrhdpix98O5JlQVu6ernU0i5/s=";
   };
 
   # the helpers are built by gradle, so their crates are vendored
   # (util/crypto has its own lockfile). update.sh refreshes these hashes.
-  rootCargoHash = "sha256-8l0Bzv5ynuRx1B7Y7DOd5wHBj5pcP1MnwHvbOKZR1Os=";
+  rootCargoHash = "sha256-bdQghTJBqSGxcRzQZ6AvpXbCeHfYMOKXWVgbjB2sRD0=";
   cryptoCargoHash = "sha256-sYdjUx0bwUvyzO5wajKx8LgaxlwoJVauXh1XMP8kiNU=";
 
   rootCargoVendor = rustPlatform.fetchCargoVendor {
