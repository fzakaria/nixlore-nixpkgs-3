From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-lyrics: 7.5.6 -> 7.6.0
Date: Mon, 28 Dec 2026 17:31:50 +0000
Message-ID: <608589.patch.a6e40874f09a@nixpkgs.nixlore.dev>
In-Reply-To: <608589@nixpkgs.nixlore.dev>
References: <608589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608589/commits/a6e40874f09ac25c781aebcc7939073a310541f6
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rush-lyrics/deps.json         | 298 ++++++++----------
 pkgs/by-name/ru/rush-lyrics/package.nix       |   4 +-
 .../ru/rush-lyrics/remove-android.patch       |  34 +-
 3 files changed, 148 insertions(+), 188 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index 895dc01b3263..ae62a5968a83 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -500,21 +500,11 @@
    "module": "sha256-nr3vEnys5LrluoJfz9qeXAoabfltwgV4Gd5XlWF9pxU=",
    "pom": "sha256-FrCTutMECn26I/mscAIgsDiwqoF6nadxDfrE9c285KM="
   },
-  "androidx/window#window-core-jvm/1.5.1": {
-   "jar": "sha256-w774N7vrnK65rCVw7gFfb6As2AzfowouNg+WceYHN+A=",
-   "module": "sha256-3jutdVr8uL1Ro/3x9nVCNA+MGXac0OrEFycXZH4ZM6c=",
-   "pom": "sha256-j6BIvDdeFbAn9maoYdz5hcxsU3L4qSzklEdbrNAh2n0="
-  },
   "androidx/window#window-core/1.5.0": {
    "jar": "sha256-RgIeTnZOEbdnQImULZpduq0KiN64TCRdq9uFDyTUgjs=",
    "module": "sha256-WVYE8FWhJQjsPHdPLZDF5WQUumJGx1QXLZyVyKAOwE8=",
    "pom": "sha256-44ow/pqcy1dVMbJl/sjiMge9qYGJd6rklfP+dLnJ4fM="
   },
-  "androidx/window#window-core/1.5.1": {
-   "jar": "sha256-RgIeTnZOEbdnQImULZpduq0KiN64TCRdq9uFDyTUgjs=",
-   "module": "sha256-j79qIR6Ml7gy7zZfdjqcWSTG1ngAz7vuKiifHCyuiHE=",
-   "pom": "sha256-JUiyMEUwaB1xXWNtXuw/fNop/6qOewA6yXupC3nz1A0="
-  },
   "com/android#signflinger/9.5.3": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
    "pom": "sha256-HqqzmdIIlp3Rv8IgaRy8jZk+vyA0v00YPh8wG0f4JH0="
@@ -1262,7 +1252,6 @@
    "pom": "sha256-MyCiQjaytD2xUVtWWHsYqKHN8jj0Rl4g4+GeX0/RAhQ="
   },
   "com/squareup/okio#okio/3.18.2": {
-   "jar": "sha256-bZdGWSFw3ubbh3lptSCl952XQIODXJEaPhpYKV7lH2c=",
    "module": "sha256-H1b39IQM3g7J5kyjaphpbjs4TkVVDrLV3DrlsSvGJec=",
    "pom": "sha256-1jho/rU77+rllElNMpv6q9WM2cbwgYsaHaq4ntIEt4Y="
   },
@@ -1358,31 +1347,16 @@
    "module": "sha256-/2sBD5PJjIWEXw9hA9j0Yhr3w9tx7G3vTiVyvatfuGo=",
    "pom": "sha256-WJ2+tYOiPEPKLDD9TGl1a3hgUXBi8yfWpp3RbgB/ai8="
   },
-  "io/coil-kt/coil3#coil-core-jvm/3.7.0": {
-   "jar": "sha256-ehD2WNINMPXN62tFKtDg6yzSt5bmJXpjF9EvnmwDAc8=",
-   "module": "sha256-t82oldseXm72dkkN1QBxsWTahUp/3c7n3eW9EaXk064=",
-   "pom": "sha256-5Eqmpr3pmmcGd5uxCkAXCpEpNZrMoedrCqWO+RlM6YU="
-  },
   "io/coil-kt/coil3#coil-core/3.6.3": {
    "jar": "sha256-cduFkMhsgneJHUbCGTT4MF5RzI3q0vMQO/S1nNC4gP8=",
    "module": "sha256-grSua6ovca5IDPkPzUqxZO6S+tRc+T8I+5s4lFZVsho=",
    "pom": "sha256-bKisxW4ynZCeCGFPg1WQ9DUOvVoEZMsxF+7VLY7R8Aw="
   },
-  "io/coil-kt/coil3#coil-core/3.7.0": {
-   "jar": "sha256-rFU8t02DGHyIJygS6oICGaYaqsP8TW7okHFD2s9nNLg=",
-   "module": "sha256-enlqLNJhFeSNuTxEj/qS7z5MfiLUsozOy4oMqrwQ92s=",
-   "pom": "sha256-bzXd2dtH8nnJQqSYMLOln/NgHaz06LVDaXIKaFJ0qkU="
-  },
   "io/coil-kt/coil3#coil-jvm/3.6.3": {
    "jar": "sha256-qdvvtnS4pT6xjHSW12+VSFsZJw1n6NChumpmrqEB0TA=",
    "module": "sha256-CmOwg20NDWwIntGU9HGSLYvu9M1AtpZOLbQ4Q0fCM6A=",
    "pom": "sha256-gbxyXHqTKpKM4xFuuaZY0aR2e+bSvDmKLDitnuVnTU8="
   },
-  "io/coil-kt/coil3#coil-jvm/3.7.0": {
-   "jar": "sha256-Lrf+wtbYIj7P2En2MQzx+Ycueleo/XX1jtO0jIs955o=",
-   "module": "sha256-bLYs6UfwKFIjj+1RSoBUZQZ+UvpM9BNM0uN0WTbz0kg=",
-   "pom": "sha256-Ca6p22v0aJsa4Su9Q0pPylCzDbg3MH5zuiC8QxFG7HI="
-  },
   "io/coil-kt/coil3#coil-network-core-jvm/3.6.3": {
    "jar": "sha256-NCGZcuhxzzPUO7atcx4wfMPoDohHsEbQJLfXMEU7bBg=",
    "module": "sha256-2r9eX5I0Rh5y0XvlQXspA2vRq2VUy5ruc054DI8C6J8=",
@@ -1408,11 +1382,6 @@
    "module": "sha256-WMzbbfdnY/6bHxjIcnbqZNoyycw52emP92C+QjwTqHs=",
    "pom": "sha256-mU3Vkeru6DkkqSGQQUbYwuSyr8RsMquLyLKERHn8O+o="
   },
-  "io/coil-kt/coil3#coil/3.7.0": {
-   "jar": "sha256-r9gd5DRQnSFqXE4JUZzPPgOAbyi77eBFYG3ppU/ctwo=",
-   "module": "sha256-/fNxdiBip+EFcjsTvplXJavO7Ce/papOSP/WXRBsjgA=",
-   "pom": "sha256-uKzFbY/sxsHKe2SLc1XVu1xhbDxR+J2EWV2BVyyVFsQ="
-  },
   "io/github/oshai#kotlin-logging-jvm/8.0.03": {
    "jar": "sha256-YL4NH596yVQSO9LOi8BLzijLlYKDG2mNBjtg5sr3zrY=",
    "module": "sha256-GeL+XQA3OvXpYBIFxXKIjkcl1SPgfKwU8hVZNXh1oJc=",
@@ -1535,80 +1504,80 @@
   "io/insert-koin/compiler/plugin#io.insert-koin.compiler.plugin.gradle.plugin/1.3.0-Beta1": {
    "pom": "sha256-ZV7OzI1hlRIjRJY44jtT4O7/3F2nvFWLHoBPguCYeJ0="
   },
-  "io/ktor#ktor-client-auth-jvm/3.6.2": {
-   "jar": "sha256-CkRM4tugLcClS3/zGJL3AG7QnIjUk7MqMYTyVLQ5QVU=",
-   "module": "sha256-D2vESQpK/Fd9ssugBG6X6GNmldroLAbR9PVV26ITS6A=",
-   "pom": "sha256-5lrFIiWud79nSIF0wokVNrhKNv5ujBCWsaXIP57GFRQ="
+  "io/ktor#ktor-client-auth-jvm/3.6.3": {
+   "jar": "sha256-G/s3yVwnAbDGUatJqFolVGeyOiw0cxFFJzT4GueWwG0=",
+   "module": "sha256-RNR4QeKQAYLyGbdRi9XmPsRSITpALu75IPYD3geOdBs=",
+   "pom": "sha256-LMllA7zRVwHiIrwAKyzwQIZ3Zk6O1kMu0cxNt7m8nHs="
   },
-  "io/ktor#ktor-client-auth/3.6.2": {
-   "jar": "sha256-KuJTCgYa0g60lzPcp8o6KgQZDCgBkoRMNP8yjhdBhJM=",
-   "module": "sha256-N39LYVpcH6F1R5rRd8vF54iI3Gw7914YYXbDwCksIrs=",
-   "pom": "sha256-yNgwrcFPCCKisdLU3iFUTcwvDYGR7OhNkTRYzFxZiMk="
+  "io/ktor#ktor-client-auth/3.6.3": {
+   "jar": "sha256-rcV2MpGNhmVkiDNpYatAy7NcXrEbTng0SN/o+n3f8mY=",
+   "module": "sha256-Cm02+uUx+M5++e3zPGUYfZ9R61LNzm6Il+tZ0Ux2mPo=",
+   "pom": "sha256-rI4+g9lKgkG8+8EYoMI1Y3j139ToDg4NDs2mlQDMwCA="
   },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.6.2": {
-   "jar": "sha256-5o9cY1nC2uBAZ0ysHvivHEC3vPCm9U6uBuu99jchO/0=",
-   "module": "sha256-Werl2KY8t37uGQnCcuxu5AoT2YO3sgSdikeb5HAmLr4=",
-   "pom": "sha256-JQT/M4zhSmk07O2UZKnrfS47Lz66eKFd7Gq2MaxWOZM="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.6.3": {
+   "jar": "sha256-pyOBxDYha87G+/LNBZoCSc2KzLX7mYwHfOG+tuERefg=",
+   "module": "sha256-Fz91EDKbiX2YxEEJkln2U0L17bdmYQ6Gfcp4s7BpoQk=",
+   "pom": "sha256-B2bMCHEeZgxTC3pxr/e/dv9n+B+B7rr3c1ten4DW+HY="
   },
-  "io/ktor#ktor-client-content-negotiation/3.6.2": {
+  "io/ktor#ktor-client-content-negotiation/3.6.3": {
    "jar": "sha256-AkN6cOeF4FWNytFrMMXEHrNDlmTeal1Bant1r3K/o1s=",
-   "module": "sha256-uqQefUpg9e5UfdfNXIZjhqYf4j42XKgMXf/zev5c7Uk=",
-   "pom": "sha256-Ze85/ymbEAmxI4xoxQoSpemFDxcsKll3hrrxTQzn6Sk="
+   "module": "sha256-jGcqAfhj2Jg3U7SStc2Idf9L2uSgWD4ISRSQt4Xiw6s=",
+   "pom": "sha256-4ktx+AjoY21SFKpOmioFKEpanoimEe7a7Td/s8mHjsQ="
   },
   "io/ktor#ktor-client-core-jvm/3.6.0": {
    "jar": "sha256-fcmjx2v0P2cugzGq0eywaGT2n0ZKsVF8JO2KOMhvgS8=",
    "module": "sha256-6hn2X9eEEesDBZIVnuK9JCcMW8GYqmhuuABnL5YZB3g=",
    "pom": "sha256-tdFO8HInNj20ARABVlVFuFH9XPJZtjUXdWINjG2wv2Y="
   },
-  "io/ktor#ktor-client-core-jvm/3.6.2": {
-   "jar": "sha256-+557YRyI9tLn688LxDuXB0f2NW0c//V+uR8tuyfhTdg=",
-   "module": "sha256-zL4cNtp5k9qG8TFdNBBZ+K8WmmV7ISOg7yW6uUv25SQ=",
-   "pom": "sha256-xPWURX9iYJ+tcWngfk0oljldbla31F8E+/pJRFzIUuw="
+  "io/ktor#ktor-client-core-jvm/3.6.3": {
+   "jar": "sha256-whkNQ/84ZtESLWq3mG5unjVm2Pk3GgqAgWDilqMuHsU=",
+   "module": "sha256-VPKY9Hk3no6gyTObP81FWRE7px9kiLvHu1cGqP6Tjqs=",
+   "pom": "sha256-VzgNAfewiZxeenqgXNQkEXq73ZmGYakGYQntEdcCLEo="
   },
   "io/ktor#ktor-client-core/3.6.0": {
    "jar": "sha256-UMyt4eV02UZgNAe+cAuIuUqGX0cxHtgzdOeiTlf2elc=",
    "module": "sha256-0qI3nsPfiQIuw8Q4FhENH8VZ1jV6pTMXSS1m2VNlj44=",
    "pom": "sha256-4VXLLxrZC24jGKqKznGGAPia/xc1a7kExCdzcvg7Nso="
   },
-  "io/ktor#ktor-client-core/3.6.2": {
-   "jar": "sha256-UgR7MiqgbmsOx5XEnpAG7JXtXnCrRev5kfSM0wxv1+E=",
-   "module": "sha256-L57nv43VCIwcZ6Nqa5F5Xu6n27DTnTQ5ypmmZe09zbY=",
-   "pom": "sha256-N9tgmCa/eAItDzSFjXKyjLNDPrGxJ3S+amMZuNABiT8="
+  "io/ktor#ktor-client-core/3.6.3": {
+   "jar": "sha256-fPfZJASyjbbSvWGQPLvAN1+OazaYb43i77ccovoYdcE=",
+   "module": "sha256-SEw18WOiRJKVCLk6jTvTeItmtO4ctCCla1iXDDytGAw=",
+   "pom": "sha256-UdSeIQR3v556/MK9wCDHD9e0JheYVAjk+bnqy+hUYNM="
   },
   "io/ktor#ktor-client-darwin/3.6.0": {
    "jar": "sha256-j8Zucfr1HjpVI6C8XNgH+conVWaK9awQcVHBg+s7484=",
    "module": "sha256-ykJDdkw+9UWhmgG2CwBShCEMg0UA4ZBQmHAf1iyuwy4=",
    "pom": "sha256-E5Vz8lTv1Vf6SVQzAtXawko4NzWuiHCQqth2jjRFGjo="
   },
-  "io/ktor#ktor-client-logging-jvm/3.6.2": {
-   "jar": "sha256-DkJmtv/cvbhVUN+8hcw8vMjkV42XvUlhPxMPoAHjmiQ=",
-   "module": "sha256-hHHNPFEb6Z8hDLeVisv/JARU7jKS/3ghXyjzkk0BJwE=",
-   "pom": "sha256-eAijr97P7sIMn22JWYsps8ox3KCIyXoz4enNtRg2tMI="
+  "io/ktor#ktor-client-logging-jvm/3.6.3": {
+   "jar": "sha256-X/dNB48ViWHKl64ErYu5xoVycq/XmYzQNfc7sNF9Vt8=",
+   "module": "sha256-6NxefPMtXJVAHF81Uoe9HQPjMH1GrIq3q7LkUNnVq3c=",
+   "pom": "sha256-duIe+5dRrjD/m/IZHMZo1wyAAlH2/9S0VW6HAO0Nkds="
   },
-  "io/ktor#ktor-client-logging/3.6.2": {
+  "io/ktor#ktor-client-logging/3.6.3": {
    "jar": "sha256-KE6tMrhZM4oLvLVIbX+oQc+PsPn8VhfpsDtyZMApAw0=",
-   "module": "sha256-bDW77AVJl3s9JzsgYH0RlSU+gMGesQsOws9Z2JOMpkU=",
-   "pom": "sha256-y0FfcJXgbDGHn8SX6Ea7bx+iUd0LeCZnCnCp0ro9Ocs="
+   "module": "sha256-T8rUZK01/7WcNwrukRmvkU4vXcXWZScCsgHLgx+yHlU=",
+   "pom": "sha256-7dZFnPNLZBcceSxj+ITuYdY+74/MYbIJkxMybljipxU="
   },
   "io/ktor#ktor-client-okhttp-jvm/3.6.0": {
    "jar": "sha256-QO5yFm6vLDz4aPyHvXjoPXnaCz0NQ9FrOJ4h8s0sVsM=",
    "module": "sha256-IGdaL3EbXfWRC10kDyi1c7oWd9f9NsCwGk1VGP1PP3k=",
    "pom": "sha256-Dhg34IQbhX3gamb7c9NcY2S7tORbhg8VVyGQkmnT6HU="
   },
-  "io/ktor#ktor-client-okhttp-jvm/3.6.2": {
-   "jar": "sha256-fERimRLTsqqwCWthkvx2amxJIMO4fapD/Hb7YaNt7RM=",
-   "module": "sha256-NUav8fLiZlCrHU3LQr6cbSNc2N0knnC03f2EiTKrEUs=",
-   "pom": "sha256-vU4SRWriv5hBuVVZeS7VMAxTx3NEYwOrMhOGUJcBHic="
+  "io/ktor#ktor-client-okhttp-jvm/3.6.3": {
+   "jar": "sha256-TGEvmBoSTH1U6XTqKecX0MqcjD3M/X4pQWm0/49lds8=",
+   "module": "sha256-4/bHgGJLOVg/3s/TNXaZf41AtyrTNA90767hnIZsZ3Q=",
+   "pom": "sha256-s3VoZOrErGAMeciUtTK1HQlx8aflrYNx7ZWPv49HHog="
   },
   "io/ktor#ktor-client-okhttp/3.6.0": {
    "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
    "module": "sha256-6by8gZYJk2d27ohwHWKcE1FXxIiiIKBYFKZqcnk8EBE=",
    "pom": "sha256-IqWrjplP5z6uS3DoSwVCkJAeCDTgkF2YnbDSFN3oTf8="
   },
-  "io/ktor#ktor-client-okhttp/3.6.2": {
+  "io/ktor#ktor-client-okhttp/3.6.3": {
    "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
-   "module": "sha256-twTJomoatFxhj2Tzyebln7iS0MBI5NMDHBnpa5+b1j0=",
-   "pom": "sha256-or1LtWhYpcDjrPRb3bFu/VDFyTYCzwZdXNrHX5vlkkM="
+   "module": "sha256-/bMKTzBktUOa6Ahv8P74EZ0JVffCUzzPGW8TCubiv2w=",
+   "pom": "sha256-bVHK9uIAJCqOByYRiH/gX54fP+lnFlpY3Ce1IFdH/VM="
   },
   "io/ktor#ktor-events-jvm/3.4.3": {
    "jar": "sha256-DwShuDgBMaFOlwW/HcvJ3yMvEkFTP8W40avYMHR93KQ=",
@@ -1620,10 +1589,10 @@
    "module": "sha256-r/Qp2SSQvt7j6gk5FBO0IO7qPfAeUtPzhUF9SxmCwO0=",
    "pom": "sha256-8NKgRA+lMlSezEMyekrdLu3tUUsUzWJQzY7WX2nTrnk="
   },
-  "io/ktor#ktor-events-jvm/3.6.2": {
-   "jar": "sha256-q1ONwdd1V5CYu6Rhbp0T0TGvWC3VDT+8qgEatLxNaBU=",
-   "module": "sha256-eM50rrKSskPwWN7W1DAPndyeVD0nOBkLLkCTci6gcQQ=",
-   "pom": "sha256-3ImlfBHDV/Ht6/uW0m+zAniyHTasDl51KnKMYamU2Ao="
+  "io/ktor#ktor-events-jvm/3.6.3": {
+   "jar": "sha256-pWjEuSPsXd3Hha91LGdrqGhou7FrMCe8b+WoBa1CtL0=",
+   "module": "sha256-UcczYAE0iCh3WsJUn+HXi+9p92xYgn/GVLz67ylJduM=",
+   "pom": "sha256-XaHL8aiBhmswk9vqdsbW8PmFz4ZSxFCP6+46Y7Iw3xw="
   },
   "io/ktor#ktor-events/3.4.3": {
    "module": "sha256-iFOMVNRUJlYsI/dtPg0Xh5dQu2dJla0gERa4UrAIhdU=",
@@ -1634,10 +1603,10 @@
    "module": "sha256-6tOLuZiwqO/X8aNt1xeF6Quo7Rz30sNcEVEuOcggoSA=",
    "pom": "sha256-2pmoEJEbbVQ3qd84B9t/hpbXserTkJtQMZgOfzcPwc0="
   },
-  "io/ktor#ktor-events/3.6.2": {
+  "io/ktor#ktor-events/3.6.3": {
    "jar": "sha256-y2t/GV/ZyDsXJxL7E2i7me5gHCM66+/7nt8XK2oQKkA=",
-   "module": "sha256-3kKWNxh7Or3krJKK61Nu3qhaPDRDL2M2My4TKZjsLzQ=",
-   "pom": "sha256-KTzj6IK9Ubcq24uQQwVCd1wqfgRf7MX0EZt/+i9jRnc="
+   "module": "sha256-PwkoGssiblPjIoSuh1tfv0aW0qT/xykvHzIvjncBB4g=",
+   "pom": "sha256-9lGMofKvIFUbSlqoybZMg4/BAfEO473aaYZDzModYRw="
   },
   "io/ktor#ktor-http-cio-jvm/3.4.3": {
    "jar": "sha256-8ElYQSa29Nouk9fUMzYpYxLiqI1dUmPx0dJPG41m/zo=",
@@ -1649,10 +1618,10 @@
    "module": "sha256-ZBrgsYjxZJnJQh29JCJd5mrTK8XZUPqrhXvRVAe+/Hc=",
    "pom": "sha256-YW25swlvmctXkOl2CtTWZX2YkFJxYM38yx6sgrXEWy4="
   },
-  "io/ktor#ktor-http-cio-jvm/3.6.2": {
-   "jar": "sha256-rg4neqvdhFczmxdCKLii7mYA/OAzGSnuSQ2iGjqBzVo=",
-   "module": "sha256-abaaVKuigfkz1dxHbewel23MPjLbm4tNKIXd+L90Egc=",
-   "pom": "sha256-2PjFM3ionAevh8yfwfDsfnC4w2fKfT0ap9NbMKYoEr8="
+  "io/ktor#ktor-http-cio-jvm/3.6.3": {
+   "jar": "sha256-LvpSDx4T9QF145/NhbIheliVwPd1yVVEtSIpRbNVsww=",
+   "module": "sha256-SmjzzRe/Hp6O/WCrjCkt3NT27JkP1SVgl3zQJmLDm/o=",
+   "pom": "sha256-7C/Lds59Qcna4P5ccf9thCZ+5HAvCBD5Z0TpNWpE49A="
   },
   "io/ktor#ktor-http-cio/3.4.3": {
    "module": "sha256-bJGF/f35izzYbLpwez4NoUr7ihTePe20hccafwPMyuU=",
@@ -1663,10 +1632,10 @@
    "module": "sha256-y0fGq7js7y6z8gZNmFYHOQjMfBO38fSYFGBV16c8ZOo=",
    "pom": "sha256-TGV4ALzCILP0I5LOhY599dqSRfbuoADHJnqExHR/8Ww="
   },
-  "io/ktor#ktor-http-cio/3.6.2": {
+  "io/ktor#ktor-http-cio/3.6.3": {
    "jar": "sha256-7Ee9uaYQiijB2WXmtlanV8vZUzY2N5NnfRYh7oXyNiU=",
-   "module": "sha256-BD2zfbHTyqUVrYd7dMEbXqKcVyxcfLVs2UZxrY1pWx8=",
-   "pom": "sha256-hSA8isS7CyxFni+Vxd6b8C3fF479OCzdqd18SXoBcl4="
+   "module": "sha256-p8LXgmNGssOM8KYJI7+AYREFGmT2Pkcqe5PbnSooiZ0=",
+   "pom": "sha256-2UsTHMpp7oyDNfm//gljNlVRHAJGMP9NC9yYHdWewXI="
   },
   "io/ktor#ktor-http-jvm/3.4.3": {
    "jar": "sha256-sxNMLGxJvMl0ekJCeNByPtuiSiU7NkUOq8x/pWLirak=",
@@ -1678,10 +1647,10 @@
    "module": "sha256-hYeosEhOMMa8BbQp62GFxrkh2kuYcQBNYWlWKQ7OdTA=",
    "pom": "sha256-yK2wycb4uDVjxQm96F8OVTvpwpkWR5wN69LxtTs7pQs="
   },
-  "io/ktor#ktor-http-jvm/3.6.2": {
-   "jar": "sha256-qitryZnbFiHm7NHrOjxsAxjnw+VZ336X1krID5op+bA=",
-   "module": "sha256-GdtPa/jXBBTfOaI538GWiTzf3bTymvJorzyV4fZTXZg=",
-   "pom": "sha256-GMYey90RDaXHLhItkaHdh0ul9Dgb57KmkcwGJIPAATU="
+  "io/ktor#ktor-http-jvm/3.6.3": {
+   "jar": "sha256-wGF/1jmVIGzJ8wFfsgNkm2W8zweU+S7B/SRjM6G0mJQ=",
+   "module": "sha256-yaMmJp6yd74wOk3ej4kq8HRWqThgq2UYh5CZ8Cc0mr4=",
+   "pom": "sha256-DHL0JB5XTqXdaz4B8v+E5/ecyHrg63tq+5nscOYNGmQ="
   },
   "io/ktor#ktor-http/3.4.3": {
    "module": "sha256-N0VSChyPVCRmCovRJ34JlqH/Ehp1aVJmqR7PEti5/iM=",
@@ -1692,10 +1661,10 @@
    "module": "sha256-ldziJMBreLbVjtrzSfxJAaTiQnVmueg/S0LbcaF5cf8=",
    "pom": "sha256-wV6O4Ahi4Nc3M30pMFMCRw+ZyQC5EvxtpmLeF/Hi6yk="
   },
-  "io/ktor#ktor-http/3.6.2": {
+  "io/ktor#ktor-http/3.6.3": {
    "jar": "sha256-3IzYSwpZLvYJwJzWUjUWxMbSxqbySVTMKkHt0Xjd4Dc=",
-   "module": "sha256-YcTnGus28ot9qTZKQgFOdKuvDEIiPQhKcyL9ZDpqYu4=",
-   "pom": "sha256-f//B6dMwj0L1oMOWc5t4n6zdwFWqf3V6+Op+17Ut5Tg="
+   "module": "sha256-FzCsI4LXLfOky+4aYaPzafSr7yxta+dpNjNlzYkR98Y=",
+   "pom": "sha256-+K+584kJbKuKPRi/+wZoaVcF9XjRtW+5OwY3SEAISxc="
   },
   "io/ktor#ktor-io-jvm/3.4.3": {
    "jar": "sha256-RdpGKS4cKwWAxIfrp2fX28tQRg3y1uiTf0PoddkrRN8=",
@@ -1707,10 +1676,10 @@
    "module": "sha256-TWHr+VLuthUAxMEuEqXyKMWM6z0cD3q/OjHFBk24aMg=",
    "pom": "sha256-Wz6P+zwhuyomzLbIexbjDKEeiGgA4kM9IhDVU5MS13U="
   },
-  "io/ktor#ktor-io-jvm/3.6.2": {
-   "jar": "sha256-BBvjPtKavm/acpp5wd5YDXgmPfTVuND4uGlRkWefKJ4=",
-   "module": "sha256-zCfgAzHp7XKgvz4ovLv92HLK3Iz+JXiulliX54Uwveo=",
-   "pom": "sha256-Stj3j6imvcMvw31tvuZowz8+XNtJ8y4j4dL5h305SrY="
+  "io/ktor#ktor-io-jvm/3.6.3": {
+   "jar": "sha256-W86n5NUAgqWEyhDZPYSv2RM6iMpBlQfKLhhl5JhYy0g=",
+   "module": "sha256-wLBt4JLyhid48sliTm16IhIBffyzmt9RngbjPdhk3aw=",
+   "pom": "sha256-yZRkJaXgu2YYA7VcZ6PEMK+xYQcmHTBtt8Dvw5ZAszM="
   },
   "io/ktor#ktor-io/3.4.3": {
    "module": "sha256-//2lHn3hMeIpcl+0IVMSi++p5rkRNAmxD4gZ0ehhdi0=",
@@ -1721,10 +1690,10 @@
    "module": "sha256-DtHquU0NkqvbxIW6IkDuiN55VFivPIEjH4otHuiBLsk=",
    "pom": "sha256-QZTAodMp5NT4/TATas1s1ese8Qt8aUrdYq27a667zAU="
   },
-  "io/ktor#ktor-io/3.6.2": {
+  "io/ktor#ktor-io/3.6.3": {
    "jar": "sha256-CdZsYwB9BeGnV+r/J1otcBpBCwPGXqqplkFhV/vLOuY=",
-   "module": "sha256-tnUw7xYT/ZBIadgxYt8V4AKwAgL6s8NmNO2JsWSSo5I=",
-   "pom": "sha256-UizdlMoqHfDS9MRy1a0MIHGXKRF4CjCoEL8Axvi11Ew="
+   "module": "sha256-trWqIcs5iAw1UYGePvfUwVciXWXAf/KpWjBcNdvm7Rg=",
+   "pom": "sha256-ZcbVgjT0SMu6LEYeo3i6zdvdv13Bfv0OIr9P4EsOshw="
   },
   "io/ktor#ktor-network-jvm/3.4.3": {
    "jar": "sha256-pro+Kta7OKI7CPCO3DLjpgBArZUsbDqeCIctXZbdi0U=",
@@ -1736,10 +1705,10 @@
    "module": "sha256-5+lnPIRuOAZm8eHBb+DnI9gda01BBILka+ksCqx3E/I=",
    "pom": "sha256-nvyfr3K7WXnKVSoBEbvr3pOzZfHo1yMMdrCZm1VI+aQ="
   },
-  "io/ktor#ktor-network-jvm/3.6.2": {
-   "jar": "sha256-mnbkHtPRwjnLddP34/uOeCDAIuUSOu3qalOmfHuEO34=",
-   "module": "sha256-3CtR6P1dHfAv6OLQk71glhZJWUBmNOhXee+axEr9/JQ=",
-   "pom": "sha256-kq4qdJGAtJxulGHiQTkeA3o9ajVkh030SXnTMbsWov0="
+  "io/ktor#ktor-network-jvm/3.6.3": {
+   "jar": "sha256-XKNa5YGNEVR3B6WHvXs0ihhDY6XeN9Lvd1FVwRaGmA4=",
+   "module": "sha256-ZT0wjpzpWgvs1ZcngTsmY47h66v1OYXlZmnFxy7Zqb8=",
+   "pom": "sha256-WoHUdXYKXp/+D1+BniH8UqwkCPg7W4cA2B+IwnJeqDE="
   },
   "io/ktor#ktor-network-tls/3.6.0": {
    "jar": "sha256-cu3Fh6DlhtyA9w2ipr9P4EGV9O4PgClpMF4quKQHVsk=",
@@ -1755,19 +1724,19 @@
    "module": "sha256-1Hbx5Zd4/TNYSRc9sy2QJ+qvOJPoXNsNh/WwYF3hJpo=",
    "pom": "sha256-7CfyNTYgzsYkszhtYS9YHdP0yZ3p0jC9tsbolNz8+pY="
   },
-  "io/ktor#ktor-network/3.6.2": {
-   "module": "sha256-E54z6yv4Y7phvH3em4DvQm0cIeiCgUrxlTBoLI0OTaY=",
-   "pom": "sha256-BTGlxPrJmY4bbPXbjBXsnQDjSPHhUxacPnMLojWoQ3Y="
+  "io/ktor#ktor-network/3.6.3": {
+   "module": "sha256-IPLRFy1B01h/ydksIqqaCG6dP6xtgvmTzDZ1N6J5oKk=",
+   "pom": "sha256-pfonzKl5UY0yFQS1hd0m8pdFaXYePrXXO1FEsMRuZDU="
   },
-  "io/ktor#ktor-openapi-schema-jvm/3.6.2": {
-   "jar": "sha256-jFalJXisygXEZg+rNmTHYSmcaW3WWhwp4TMaKKUjJJE=",
-   "module": "sha256-/EXbKr5ZhUyVKf/0gQOkQxwtSDd+3d8OZy4P2hRmHXc=",
-   "pom": "sha256-Tb0fp40VctWW1Mo+8kUK3sZvWshGWo/Ewmv8LmUyE4s="
+  "io/ktor#ktor-openapi-schema-jvm/3.6.3": {
+   "jar": "sha256-oecHfCCYlyCObN5We66QWjafEEo+DksGsWUfTGQxxow=",
+   "module": "sha256-M4EDPheBoqAhV9pVqZLiN5QmGnxJiKbntcmiNztS87Q=",
+   "pom": "sha256-j/ofbvGKLeYtZ4wuZdKLUT7SnQ44L2+XU/Ryyot8NBU="
   },
-  "io/ktor#ktor-openapi-schema/3.6.2": {
+  "io/ktor#ktor-openapi-schema/3.6.3": {
    "jar": "sha256-kYLiVX9sHy3Y2Y3rdG/Ba1rJOEqWexkJZkI2nU/pKCc=",
-   "module": "sha256-4CLMQfu1yHAAKj2UnuargBNWrKykTRZrVZ3zqv+7B7w=",
-   "pom": "sha256-X27Ne1Wv6wUofY90y+6nvt4OpkiH7fnyHsYrvjCayIk="
+   "module": "sha256-B/yx5qIjtmP+uzp6QOnDg6EQuPkoIuQn5RoalwS71Hk=",
+   "pom": "sha256-r1mwlIRSQ58eD7/3oKt4yagw/28mWrnjS83S48b+74U="
   },
   "io/ktor#ktor-serialization-jvm/3.4.3": {
    "jar": "sha256-WH37qUYnL2W0El/QpoJCxC2E3jn/wrguN7q/N+QtaRk=",
@@ -1779,48 +1748,48 @@
    "module": "sha256-G2L1VqjjrwAlYauPo3GBOf6HuqU+t94yPWShJWBjMe8=",
    "pom": "sha256-J6YoU9d4/MAtM+zmHhKzfNuwrqZZZ7IPZSpHTKD9gMs="
   },
-  "io/ktor#ktor-serialization-jvm/3.6.2": {
-   "jar": "sha256-uxZc2j/Wak/KJu++gYBvLP91sg+DpkX3hbKa/IKO/QU=",
-   "module": "sha256-1mZdQBWHjWmECii/k0DL5xqpwnnpAZEk/zFMhWwYSgo=",
-   "pom": "sha256-fX9aZLPTGvtoBBJ9Uq8uGhdN1L2RrrbfxEnXYZvGrDQ="
+  "io/ktor#ktor-serialization-jvm/3.6.3": {
+   "jar": "sha256-TaTvUx1ZtCPv07jqUdJnJunZGxUgKk1SkXd6BllW3qA=",
+   "module": "sha256-9hjnr/S6b0v7WYFGPZLuLu5o/Z7NSy96pCsEKvJcle8=",
+   "pom": "sha256-hh8LKaIpaTsCeIvTaVTO6pUwmxsXkyCj3qEAAsWyFJI="
   },
   "io/ktor#ktor-serialization-kotlinx-json-jvm/3.4.3": {
    "jar": "sha256-MoonKE5M3A0VVCFrfkrPhZ/jsM/UIcwgdcQ8E+PHYSc=",
    "module": "sha256-MdS+vO4zLw0wYFg5TSRmeyJ/TIqR2+8JCL1yFUsyUME=",
    "pom": "sha256-kPf60Llek/bdfZjmul/GPUdf4SXY1hK7toJ5/vBqaoE="
   },
-  "io/ktor#ktor-serialization-kotlinx-json-jvm/3.6.2": {
-   "jar": "sha256-WNANZ2mObwed0hKWfwTS0NmS70iE3tS1aKzhzdCVU40=",
-   "module": "sha256-X/0TBcYFwPZhMWL8R3tgQYR56bGMO4wRhKsTkyz4T2w=",
-   "pom": "sha256-0oIQqwSqgFUEYdrwhIpZ+MLqknaTQcz1vJS1//V07Bs="
+  "io/ktor#ktor-serialization-kotlinx-json-jvm/3.6.3": {
+   "jar": "sha256-EpeUlsDccyyeldG2dZRxfIYkmXVK1N2GDKUaLZL/RZM=",
+   "module": "sha256-hNaDTcovaHh/vDjPG7UNasXv8EN4YObHcU/J87febwQ=",
+   "pom": "sha256-RfhD4UpGqord3m8gFpK5AihmjDohzidNx3GT/vCasYk="
   },
   "io/ktor#ktor-serialization-kotlinx-json/3.4.3": {
    "module": "sha256-Xqf6YGi9FiHHZD2ol3LT8yp6262XbVjEF9kZMFFV/3k=",
    "pom": "sha256-LsmwRLkeBitK8sMaEGnV619KanUo/JihjcU/u6wvWc8="
   },
-  "io/ktor#ktor-serialization-kotlinx-json/3.6.2": {
+  "io/ktor#ktor-serialization-kotlinx-json/3.6.3": {
    "jar": "sha256-3JdvaEhMDh7VkOrEWyEQJFSVyYVQSZB6w0F7qaZ62WA=",
-   "module": "sha256-FZsCbVBiihiYCc8j1ngAu0fnay4Z5702BrVVT01AaRk=",
-   "pom": "sha256-sxgxh4aMcnwpjXRP5SyXBf/qtKn9x9sJFVPAo2KZR0M="
+   "module": "sha256-BpG68sxDrA5NKJAIVd3Gsb1rBGurPsf/nX9TLbXM1P0=",
+   "pom": "sha256-4wu54rpZ5EtxBLtppgc6lLZliGMjmuxi4J65cLilh+0="
   },
   "io/ktor#ktor-serialization-kotlinx-jvm/3.4.3": {
    "jar": "sha256-ofFrLcd4EpTbX0zKqM6Xr5QwUbXzwG7fYbr7ftGKmzE=",
    "module": "sha256-dqXUFXviiYYZgXlxQWrCi76gNEEkQCOKkthhxm+6RWQ=",
    "pom": "sha256-4MYuxs0qofFW3fSkagT6PSWNHLslNJOxf65ingatqP4="
   },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.6.2": {
-   "jar": "sha256-0jmEyKXvs1ce0reD9z9g86/Mz+oCdNUyXuaBiH0b3Yo=",
-   "module": "sha256-aIJMylZj4gppLU3y5uOWK9eBHYl1Fs8OcNdkBtpc0TE=",
-   "pom": "sha256-UuY+ZDGll+NFQtcuhGwsZcBj+ENBRxIceEsnOxGBano="
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.6.3": {
+   "jar": "sha256-XpknUhml6EmL/UM1V1DaGHGqGnE+kcjRPQPymdbjJBs=",
+   "module": "sha256-NpC8sNDaaogwusWI2glOgmz+/P8KXnyZ42EEHiYuPbA=",
+   "pom": "sha256-KMRzuByEkGpv74XCRLpoqxTOLMTisjN0xA2k5MNHQHk="
   },
   "io/ktor#ktor-serialization-kotlinx/3.4.3": {
    "module": "sha256-fDOe4//LBDkZfupS10VHibKG1ZF4YSmKSku29KREqho=",
    "pom": "sha256-JCJ5T8Q0kE78K13kB9X6EADvW7phQM3jMDtIxQ5skqY="
   },
-  "io/ktor#ktor-serialization-kotlinx/3.6.2": {
+  "io/ktor#ktor-serialization-kotlinx/3.6.3": {
    "jar": "sha256-6Q1eAayWVhAv6BHjkyXz3ghA+mAvLWbdTQUdS+iaCPY=",
-   "module": "sha256-SQgE1nf6gkZJmk3uB9Tn+Rh2bR+3PqTcOBQ9wK6dElg=",
-   "pom": "sha256-4Lo57qPvnZGdTEajceYa3i7XeM11/NfovODKFj8VmLw="
+   "module": "sha256-wVlkBhgL8v72Vv8ZCizxCpreHXZGymzAOxhj4ERfaGE=",
+   "pom": "sha256-0ahCRs7dmeBxY9ATifmcFYNBkSddYg9NCY8I0ZtDmC8="
   },
   "io/ktor#ktor-serialization/3.4.3": {
    "module": "sha256-T+4wl1yw6S4NYqMkioF0sfB7uI62DF1laKNRJedWCPs=",
@@ -1831,10 +1800,10 @@
    "module": "sha256-1Q3ElMVhGi6yG6Fgm0vo0S1V7ZNO03yrVzgtrHnNbNU=",
    "pom": "sha256-LI/AnyrwxtIBa6Q99o7Ziz6kXIz16tl3AU6UWib2jRo="
   },
-  "io/ktor#ktor-serialization/3.6.2": {
+  "io/ktor#ktor-serialization/3.6.3": {
    "jar": "sha256-/SrvFQlzPKSOhMeVPMdy52gWhCiVyTc6ctQqzPbBDlY=",
-   "module": "sha256-+av4brjelBHuDpHibE3s1JL1psU6U63kof83tJSA0K4=",
-   "pom": "sha256-0DvHVU3hhgtVFBqYQbBf1aLRYW3ViB+ipcYxr4Ay4Vw="
+   "module": "sha256-snGcS39Yj1Zy0VlqfccCxj8z7NgE4pnGDyMJYzI3tAo=",
+   "pom": "sha256-im12x3Vcm1atoYEoZttiBRzjN+qGMXHVLMB/9qzR2R0="
   },
   "io/ktor#ktor-server-content-negotiation-jvm/3.4.3": {
    "jar": "sha256-oEuI4lcu/C5+85bZ3kpDzwdeBt6iXhk7mS4SR4tCHBw=",
@@ -1882,10 +1851,10 @@
    "module": "sha256-tNwrJ0u2nGKpDheD73eAszSl9Krk2lZ4JXEEu5RBRjI=",
    "pom": "sha256-q9G0oUeyntgtc0pnjTwI1nItLWYLRLDphKzKBTqjB04="
   },
-  "io/ktor#ktor-sse-jvm/3.6.2": {
-   "jar": "sha256-ztHgjqqqyhqm/An1dcgQJQRGBPA4RI0RBd5HgCPy7eY=",
-   "module": "sha256-A6ikJMLnf6w+BnQhIqGk1kkrArYEcoQ2TuQ8getNc6M=",
-   "pom": "sha256-edwOtdxDiX77J1nDd9KL+FkxId4kCkgKR7ORoVjYLi0="
+  "io/ktor#ktor-sse-jvm/3.6.3": {
+   "jar": "sha256-RZMTaa84LE8KxlXY+GSxxeELlKKnvbC/AKu4WKli8Kc=",
+   "module": "sha256-UJtASFwd8fvFzvxrqNU/n2VyABvHkQ01zZjtnnLABBQ=",
+   "pom": "sha256-dqYzEMmz4ku01NYqfY7ziTAZv7gfMvvE9tsSPWzZoyA="
   },
   "io/ktor#ktor-sse/3.4.3": {
    "module": "sha256-44dTyTiU/6SGb2ftjhDjd9xwCdJPdsJ3aIsu6dEsTMs=",
@@ -1896,10 +1865,10 @@
    "module": "sha256-IcuEW/fqYobV54d/EC3x3YXAt/cxDf8zoZoWHiyoACU=",
    "pom": "sha256-i2KFpV7Cj07Tat90i0+3iuXf6MN+deMAIh3r8epraFg="
   },
-  "io/ktor#ktor-sse/3.6.2": {
+  "io/ktor#ktor-sse/3.6.3": {
    "jar": "sha256-H0g43bfVfoS905E69LQGJ2Yqvbyi+6iSG4Z/GmLQv10=",
-   "module": "sha256-LFqrbgRF5U/+/lD0F/jeTOJwIMuZxGHSfWl8v1WuYsU=",
-   "pom": "sha256-jJ/H5DMUaTi3O4kKHEHGSSdvYSzrK9muZwW0V070k8k="
+   "module": "sha256-qYaOoTVYOXaXx2SVLsvS8kgCneaWc8u/jmca3fDqAMM=",
+   "pom": "sha256-0gMqR67lOBP96LASP6kkBF1L9UYlsaYA/12AoV1yXek="
   },
   "io/ktor#ktor-utils-jvm/3.4.3": {
    "jar": "sha256-5Iuc5Rhw9BDHq1wEDI5tAmlIJ+v9/ForhPCGrQSbtWE=",
@@ -1911,10 +1880,10 @@
    "module": "sha256-YP9L30fCBWwqToc27R7ANIxkuXumpOnIrUQpSQjLgzA=",
    "pom": "sha256-OSLeZ0akYniPo+3Pc5LxPCXcXBg3dy3/iGnP0QIUsGc="
   },
-  "io/ktor#ktor-utils-jvm/3.6.2": {
-   "jar": "sha256-OVj2TBX7tC/om50cxEl7xthMHACrbk7tdcePMIxPTWQ=",
-   "module": "sha256-BP27tSFjSCNdDJbqjVY8V7xsd7SLgueIdM/fGrlu/E0=",
-   "pom": "sha256-+el7Twj12OpqN/yV9M4SLX/kIH0LvbWoBoTBVI6hG6A="
+  "io/ktor#ktor-utils-jvm/3.6.3": {
+   "jar": "sha256-SXnbt5i8py16AbGdpQilMzWzU6kDt2K88k5FmHaO3AA=",
+   "module": "sha256-axSA1/NsSvqVfEhR21UEodr8eMBz69p1XDR+0l3oYUE=",
+   "pom": "sha256-1kBlAYL0W5Bidx6nbhx5OaHHeSLRggU4+J7lh+P0Jm4="
   },
   "io/ktor#ktor-utils/3.4.3": {
    "module": "sha256-NRoL9TGXRIj0tH82hNfiMJK4+epGwWDw7TCl89NQgQE=",
@@ -1925,10 +1894,10 @@
    "module": "sha256-EY4KzWPWL1+osrE8OKog/4gLzMP50Let7Sv0kH0uv/o=",
    "pom": "sha256-wmHKMgGpnz00tP7o2hOT38tPMs91CIx0Qh4T6v/YVEk="
   },
-  "io/ktor#ktor-utils/3.6.2": {
+  "io/ktor#ktor-utils/3.6.3": {
    "jar": "sha256-WsqTKocrc1tK83rPx0t5kyynO5Ic72YXrSgAHa77c6U=",
-   "module": "sha256-BHniTNCnqvoJRs0N+NZOzcWcCwqEd0+rIYWd7WtmUn4=",
-   "pom": "sha256-TOioB0UBQtV7e92BLv9hoG9Av4N8GjaDgGGESUj1sA0="
+   "module": "sha256-BQ3Ihm7S38YffJjoxFegd96LiLoLuqeJ5zmnfHzSM7w=",
+   "pom": "sha256-E5gXzNqyhXpw+hAycP7Rtm1554OavBzETJpaVFxcqLM="
   },
   "io/ktor#ktor-websocket-serialization-jvm/3.4.3": {
    "jar": "sha256-2ZmnuQs9mtLvDRF8Ss5isQvXrBNFzRxqdoCkP/++DtA=",
@@ -1940,10 +1909,10 @@
    "module": "sha256-JoBIiQWG93S6ApI5Pe2WsjrJ5EOVOfA+s11PDwCOgDw=",
    "pom": "sha256-anGj61IRVOPs5J+aIuWu8CeMUJAJeaJBL4C/MQxMC7Y="
   },
-  "io/ktor#ktor-websocket-serialization-jvm/3.6.2": {
-   "jar": "sha256-kqUmt+m5p+GsvIU5+Eo7bWlQU2VGWZE3P8tSEllrbTY=",
-   "module": "sha256-PGys/l0XwRkl7hVq1eiTKEJkiXeYBJ2782lBPPQ9bhw=",
-   "pom": "sha256-qRxxSG7nMIjmXxa7CFPtksDz6XRa6uJvDHvM1QAOxJQ="
+  "io/ktor#ktor-websocket-serialization-jvm/3.6.3": {
+   "jar": "sha256-+EOESdtUIhBu16sWzf9ubiM7HPBmSXBXeHuOSrUiWJc=",
+   "module": "sha256-eRmgeXMvz3BxWkbDIg3xfK9sxqrDn8rjdxIb4L0LzI0=",
+   "pom": "sha256-A0UsSuP8GjyypaONmyRf+93XMIIw54Ymbj7srkH1qWo="
   },
   "io/ktor#ktor-websocket-serialization/3.4.3": {
    "module": "sha256-13WjyEC6DDt9WOtQZ33kG0OtZbBsrVlBAhF+XlxRXZc=",
@@ -1954,10 +1923,10 @@
    "module": "sha256-VKQ0Y/aVGDQFq/ylHpwguyEgD0kKk3RZXL1otfb9sbA=",
    "pom": "sha256-BY6NVt9XTcdkN77o1/xfATLbw5dY5P4pfwbMdfyL3Os="
   },
-  "io/ktor#ktor-websocket-serialization/3.6.2": {
+  "io/ktor#ktor-websocket-serialization/3.6.3": {
    "jar": "sha256-t0VVWddBP5wLMIiSCfgkQBokNNj1zF6grTiLSFQ7dTs=",
-   "module": "sha256-xqqAFhn/ES7WvWpUQ15b9n/+T2PCfx2cJoEIz3TSICI=",
-   "pom": "sha256-PgvlsgJhzz40FZAWjt4eK1Y1vss2mBvsErgBKoftnNs="
+   "module": "sha256-2JKYbvHI/Tl+/Qjior2c/ouQnMzbdokdMz26PnXE91A=",
+   "pom": "sha256-BQr2y7YywYl3DTYOZ/OktO05josgQo1nLbj+IJYYawY="
   },
   "io/ktor#ktor-websockets-jvm/3.4.3": {
    "jar": "sha256-7S+/uB0wKc8FpirHttRbOKhzoC+O5gsErmU0btUpnuQ=",
@@ -1969,10 +1938,10 @@
    "module": "sha256-hkYQGw/Oz5WcXp4uHL0ogsikmkrEOhCZgCnoY99hn9U=",
    "pom": "sha256-YYl04z1dlRNz1AGMymJajtrs7NIzZ8sG+5eRz+N75oM="
   },
-  "io/ktor#ktor-websockets-jvm/3.6.2": {
-   "jar": "sha256-Ofu8h7SVlbLb8GHr/ixCZX3/oJWNJDqB+H56fwwhCH8=",
-   "module": "sha256-AOKBnuLXWT4P9CibNkJ5nJbxKC9h/ALmmNbmGt592UA=",
-   "pom": "sha256-Rmp82CPYL1xoMh7jYK1656r6uiHvVhXfub+h1UzrM5A="
+  "io/ktor#ktor-websockets-jvm/3.6.3": {
+   "jar": "sha256-5x8TSRU3FQUYNtt2fE1aAXwforwIw5aH83ZEaRE9eEo=",
+   "module": "sha256-P2CVSuT9f2Ygn3o3MFALtfVj2f1MIpEDVvKHOJORRe4=",
+   "pom": "sha256-w5YonE2RJ1xhWWRnOK7ujDLCYEk6Mc3TNvEVuRmAVP0="
   },
   "io/ktor#ktor-websockets/3.4.3": {
    "module": "sha256-xTwREBNT5YY31k9EevyRPGVUHbgDOeB+q7PeWiGD8BI=",
@@ -1983,10 +1952,10 @@
    "module": "sha256-zVTcgJ+EeXS6m8ywmEjIHvcdA8n+tjaa6XTAnX0uKxE=",
    "pom": "sha256-R7xJ3MHXpqJZTlSSstvvQplgpkS2rnI3fFQVRB5ASuI="
   },
-  "io/ktor#ktor-websockets/3.6.2": {
-   "jar": "sha256-5jkUCw2w0A0n9kN/6LQ4dDAztCTkOhqb5h+RZDyfEtA=",
-   "module": "sha256-6CJFjKA59JxJphRhCrBLnwMjRbuiru5t4v5Q8I1/tVk=",
-   "pom": "sha256-b6eTaNzG598O5FEPsTCw7lVOoTXvu3WAHNIL8MexORY="
+  "io/ktor#ktor-websockets/3.6.3": {
+   "jar": "sha256-Pz4Lwp4AHlyF7Lb7T4p/m4C9hWB4am+FOT27MvW0tik=",
+   "module": "sha256-6oXH9r6OxvG1TFKtISo/ucEBl3gi74Ygg4gBURtK1c0=",
+   "pom": "sha256-CgZHD4t1E9A9LSYO5itr1RC+i2gEAUC/aX+vL7vx/5U="
   },
   "io/modelcontextprotocol#kotlin-sdk-core-jvm/0.13.0": {
    "jar": "sha256-hT1iH4gmbDHtIcN0OvzVSR3dKjS5tabAixixpuoSXls=",
@@ -2363,7 +2332,6 @@
    "pom": "sha256-4mWv9FITQAC70uwBu7o2wHx5bra3N2qvPx2PE37Nx30="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-common/2.9.6": {
-   "jar": "sha256-shoUn+KMzMfs43tVCY0QAnq6PS4Nsx0S083JB97SNoo=",
    "module": "sha256-gF5FIbAzeYEISMesMUzzyVT8jS3zSlsJEcRW1Djc2iY=",
    "pom": "sha256-0yUq74s29h2gYJD4T+URQCGCA0Tq0dZAw3NXohkYVBk="
   },
@@ -2393,7 +2361,6 @@
    "pom": "sha256-2M1cgGUsEyWGUoVIXrFMXP8rjZ0dtScNql6uqSAbNMY="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.9.6": {
-   "jar": "sha256-rbdbK4nWjzONlCC4sk3ZulNohypPxw4yKCwvoPGToPw=",
    "module": "sha256-gAMMZAio8gsZVXh+GmE8tp8Fh26vW5GF++FZSAwPZyE=",
    "pom": "sha256-OFjDsK0gsHhobakHitFk7MbF5Y8wlvLS5vpmznPHg98="
   },
@@ -2413,7 +2380,6 @@
    "pom": "sha256-W8l3XQ4M96qyhq9yzz8mSNT9r2Ql4lL9ZX7XwTj6Tas="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.9.6": {
-   "jar": "sha256-ndWDtwkTbgqv5g4bkCSb9jvIDNe6bgZBznShqzYTxk8=",
    "module": "sha256-LSN78RA5ccVpZ6GVMbwI8QBuSZOoQxmpL04V+w+Qyhs=",
    "pom": "sha256-8ju8dgqLqe3xr4gbY7h84LcUMFl8DhLtXq9YJ2DTjnw="
   },
@@ -2477,7 +2443,6 @@
    "pom": "sha256-io19cOazZ3NAVEq050HqQxzmK36zvyxipoLeyT+6mgc="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.6": {
-   "jar": "sha256-dCOTmMsfIKgROze5PTCfH1dJShT3DWV4ZI6LsIP4D10=",
    "module": "sha256-rQ264j3Z3KujqV0dCCwb+0xASxe7kySQ9ASayTgl3E8=",
    "pom": "sha256-hC0AC7vnoGloZw6B/tCSr3gLhtbjCLaqGo+QwjsrZ2w="
   },
@@ -2492,7 +2457,6 @@
    "pom": "sha256-2QO0fD7FLFouc+O1qruMFdBu9Op2v6TtSWDPF4zhEac="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.6": {
-   "jar": "sha256-ns0rxhNl+0+j9vKEq6khSNv9PRrKOGYq1UvOysKrVUY=",
    "module": "sha256-JMv8NlN1knXknL9Wl748L+fEpqHByk+CWAWk82EbYJU=",
    "pom": "sha256-oJpT4rFQ+ZKfyN33sZ0qhl1K8TRGnYFx5aiFhEA/zsM="
   },
@@ -3079,10 +3043,6 @@
    "module": "sha256-ZRopQPG0M6dTv/aYvjOgDKuTCo/Jzm8i3P6JNxsYVqM=",
    "pom": "sha256-8DFb5iiefgNI3YtZ00EXCiU6O84xolq0W0xPd6Jh40g="
   },
-  "org/jetbrains/compose/runtime#runtime/1.10.0": {
-   "module": "sha256-rUuFFBnVnyVSfAbHu89H2yersz/xqlbpYjMMivCnIVg=",
-   "pom": "sha256-LERzVxsXPjkG7IQscDH1sdVC9Xqx/pNu1j8hI50vwSI="
-  },
   "org/jetbrains/compose/runtime#runtime/1.10.2": {
    "module": "sha256-YVvm9uNuWeiDhCSGqspbi1NTFq+r8ltTi3nlyy74is8=",
    "pom": "sha256-sF8oFym4GxiwX0jHBRlWKPPEDIV1XsbTkeJNXLbp8us="
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index e181f33f9bf7..d06d43dee617 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -35,13 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "7.5.6";
+  version = "7.6.0";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-xoizgbJuJl/uGKSQKmTqdbYDkj6N5a5NxbAMZF61JNE=";
+    hash = "sha256-8TFLuOI/5M0VjFuUSg6N5xsieab08IGc1yiqFy8uNIk=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ru/rush-lyrics/remove-android.patch b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
index 568063223a20..c6c3795865c3 100644
--- a/pkgs/by-name/ru/rush-lyrics/remove-android.patch
+++ b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
@@ -1,5 +1,5 @@
 diff --git a/settings.gradle.kts b/settings.gradle.kts
-index 9b166c2..e53f5e1 100644
+index 1535716..ccca9fb 100644
 --- a/settings.gradle.kts
 +++ b/settings.gradle.kts
 @@ -47,6 +47,2 @@ include(":shared:core", ":shared:ui", ":shared:logic")
@@ -10,7 +10,7 @@ index 9b166c2..e53f5e1 100644
 -
  include(":desktopApp")
 diff --git a/shared/core/build.gradle.kts b/shared/core/build.gradle.kts
-index c937f2f..393c4bd 100644
+index a8523c8..4980ae8 100644
 --- a/shared/core/build.gradle.kts
 +++ b/shared/core/build.gradle.kts
 @@ -17,7 +17,6 @@
@@ -21,8 +21,8 @@ index c937f2f..393c4bd 100644
  }
  
  kotlin {
-@@ -26,15 +25,6 @@ kotlin {
-         freeCompilerArgs.add("-Xexpect-actual-classes")
+@@ -32,15 +31,6 @@ kotlin {
+         optIn.addAll("ExperimentalStdlibApi")
      }
  
 -    android {
@@ -36,9 +36,9 @@ index c937f2f..393c4bd 100644
 -
      jvm()
  
-     //    listOf(iosArm64(), iosSimulatorArm64()).forEach { iosTarget ->
+     sourceSets {
 diff --git a/shared/logic/build.gradle.kts b/shared/logic/build.gradle.kts
-index a2ba1fa..acbfd56 100644
+index ff4d54d..14736dc 100644
 --- a/shared/logic/build.gradle.kts
 +++ b/shared/logic/build.gradle.kts
 @@ -19,7 +19,6 @@ import java.util.Properties
@@ -49,8 +49,8 @@ index a2ba1fa..acbfd56 100644
      alias(libs.plugins.compose.multiplatform)
      alias(libs.plugins.compose.compiler)
      alias(libs.plugins.build.config)
-@@ -121,17 +120,6 @@ kotlin {
-         freeCompilerArgs.add("-Xexpect-actual-classes")
+@@ -126,17 +125,6 @@ kotlin {
+         optIn.addAll("ExperimentalStdlibApi")
      }
  
 -    android {
@@ -64,10 +64,10 @@ index a2ba1fa..acbfd56 100644
 -        androidResources { enable = true }
 -    }
 -
-     //    listOf(iosArm64(), iosSimulatorArm64()).forEach { iosTarget ->
-     //        iosTarget.binaries.framework {
-     //            baseName = "SharedLogic"
-@@ -174,10 +162,6 @@ kotlin {
+     jvm()
+ 
+     sourceSets {
+@@ -171,10 +159,6 @@ kotlin {
          //            implementation(libs.ktor.client.darwin)
          //            implementation(libs.androidx.sqlite.bundled)
          //        }
@@ -78,7 +78,7 @@ index a2ba1fa..acbfd56 100644
          jvmMain.dependencies {
              implementation(libs.ktor.client.okhttp)
              implementation(libs.androidx.sqlite.bundled)
-@@ -213,7 +197,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
+@@ -210,7 +194,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
  
  dependencies {
      add("kspJvm", libs.androidx.room.compiler)
@@ -87,7 +87,7 @@ index a2ba1fa..acbfd56 100644
      //    add("kspIosArm64", libs.androidx.room.compiler)
  }
 diff --git a/shared/ui/build.gradle.kts b/shared/ui/build.gradle.kts
-index cd7c51c..d9f4811 100644
+index 2f80501..0db2770 100644
 --- a/shared/ui/build.gradle.kts
 +++ b/shared/ui/build.gradle.kts
 @@ -18,7 +18,6 @@
@@ -98,7 +98,7 @@ index cd7c51c..d9f4811 100644
      alias(libs.plugins.compose.multiplatform)
      alias(libs.plugins.compose.compiler)
      alias(libs.plugins.koin.compiler)
-@@ -42,16 +41,6 @@ kotlin {
+@@ -40,16 +39,6 @@ kotlin {
          )
      }
  
@@ -115,7 +115,7 @@ index cd7c51c..d9f4811 100644
      jvm()
  
      sourceSets {
-@@ -84,10 +73,6 @@ kotlin {
+@@ -82,10 +71,6 @@ kotlin {
              implementation(libs.koin.compose.viewmodel.navigation)
              implementation(libs.koin.annotations)
          }
@@ -126,7 +126,7 @@ index cd7c51c..d9f4811 100644
          commonTest.dependencies {
              implementation(kotlin("test"))
              implementation(libs.kotlinx.coroutines.test)
-@@ -96,12 +81,5 @@ kotlin {
+@@ -94,12 +79,5 @@ kotlin {
  }
  
  dependencies {
