From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traccar: 6.18.0 -> 6.18.1
Date: Sun, 20 Dec 2026 11:19:01 +0000
Message-ID: <605030.patch.280f20ea7446@nixpkgs.nixlore.dev>
In-Reply-To: <605030@nixpkgs.nixlore.dev>
References: <605030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605030/commits/280f20ea744684818585adfdcca4f89da13b5557
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d31212be753e391693da96e235a07237d004f34d)
---
 pkgs/by-name/tr/traccar/deps.json   | 172 +++++++++++++---------------
 pkgs/by-name/tr/traccar/package.nix |   6 +-
 2 files changed, 82 insertions(+), 96 deletions(-)

diff --git a/pkgs/by-name/tr/traccar/deps.json b/pkgs/by-name/tr/traccar/deps.json
index 13f8d4670681..b23c7a85149f 100644
--- a/pkgs/by-name/tr/traccar/deps.json
+++ b/pkgs/by-name/tr/traccar/deps.json
@@ -202,14 +202,11 @@
   "com/fasterxml#oss-parent/68": {
    "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
-  "com/fasterxml#oss-parent/69": {
-   "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
-  },
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.11": {
-   "pom": "sha256-8Ns5BgSxVTXkK5VA3CpOdJEqTKc8Sy3+iLjmskrxi/s="
+  "com/fasterxml/jackson#jackson-base/2.22.1": {
+   "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
   "com/fasterxml/jackson#jackson-base/2.22.3": {
    "pom": "sha256-GZH/NYhbOJ6ynCOuMYyOymZWKRUgW97qU8cipb0bO8s="
@@ -217,8 +214,8 @@
   "com/fasterxml/jackson#jackson-base/2.22.4": {
    "pom": "sha256-UbXMV9949QpDIQ5XcHX2g5njHd5xUEVeF50knmN1gqE="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.11": {
-   "pom": "sha256-PZKWQ7hSxGMJCjWXxj0E/LiNm8DyLFoMeBrmJLSd60A="
+  "com/fasterxml/jackson#jackson-bom/2.22.1": {
+   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
   "com/fasterxml/jackson#jackson-bom/2.22.3": {
    "pom": "sha256-j0mcaowBe7mHoac7kfcFwi/iTsJ3fnBVx6KpE/FLVEA="
@@ -226,9 +223,6 @@
   "com/fasterxml/jackson#jackson-bom/2.22.4": {
    "pom": "sha256-o8AGiKe/jhKEURN7aPkNkTeVejcnVgg9dFVaRyQdFjY="
   },
-  "com/fasterxml/jackson#jackson-parent/2.18.4": {
-   "pom": "sha256-kW6bv0P8CZQpLz/eLThXZL0hBgxg3/6caVwJGXgIfQA="
-  },
   "com/fasterxml/jackson#jackson-parent/2.22": {
    "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
   },
@@ -260,6 +254,10 @@
    "module": "sha256-Rsd1UrcqBAnGVNnjy6u3zk2G7QYbBL/xJpunmp7J2yk=",
    "pom": "sha256-CPcoSCbUX2cvjLE8vUXQ9k/X6i+eanPkWK617RcHF/E="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.1": {
+   "module": "sha256-9BhDAoPmesN0h+Ny16vC+952P+OeAK06Y+hkQ1bRpG4=",
+   "pom": "sha256-SDRavJ9jg35z7wr4MZOyaOBdHA5j4pNP3L144m6JMv8="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.3": {
    "module": "sha256-6wdzfp3Um9aZsoFNMX+/Ox1m5DSZWg8aUBehu0wtwRw=",
    "pom": "sha256-zi/vzdWCyxDmugi/CCku/kJ5ZUZODiKMrmo4oZPV5aM="
@@ -269,6 +267,9 @@
    "module": "sha256-pd8Y3nAhyJoWYJNQ0AnghDR7uaqvGhcft1t4l6gBqZc=",
    "pom": "sha256-y3aV5D+ZrouyQPHkMBNXx7Hn9VsKdumbyVnVGu3tXkE="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.1": {
+   "pom": "sha256-gWgEG1ExNxbE/aqgRjdrDv7nixxCznOipdHEr4oboLY="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.3": {
    "pom": "sha256-jPc2Zcm9n/l0NJvxV57Ap/qxwOlu+eceM5mYTnBOES8="
   },
@@ -284,10 +285,6 @@
    "module": "sha256-Nk99IgqsU7LG9h4llEeHuWmBvvdBJRPRbIYxJtNrnJY=",
    "pom": "sha256-P/ipS9+xD+FIEOuc8TVACHvPYo/zqL1rg0c8GldJfnY="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.11": {
-   "module": "sha256-JS6Sm7m0tyMhu1y0g5rqHhend/UVlJ9NT1ewLOTvaus=",
-   "pom": "sha256-S35JWWotePvkE1uURYkuwmeMEZg7YHby6IFanFBBiBw="
-  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.3": {
    "module": "sha256-Z9k1yLaWSqtUL2LHCbWrb08HupwT+1tNoulqMR5XpM8=",
    "pom": "sha256-o60w0okruCnS08U19SN57qxpJPJcGA/uvR8uNMA7hoI="
@@ -303,10 +300,6 @@
   "com/fasterxml/jackson/datatype#jackson-datatypes-misc-parent/2.22.4": {
    "pom": "sha256-7aoJ3ULx/SV/9o3BwlLKCKTcGEhho/SrsqtNhIBzxf8="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.22.3": {
-   "module": "sha256-qNdAl15DqMcYPrJbQs6RMZanguubLpaKxVrHsgbXGx8=",
-   "pom": "sha256-ZjzXj5tdYcOYSFK5FIBXJ0vX1wzfdHTGvE/I3mGw0YY="
-  },
   "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.22.4": {
    "jar": "sha256-XPFGXHDCp9xktbOp9ZjANSelR2R/RvQXiuWxkEA5p8s=",
    "module": "sha256-dRG6B2FKlmb/dkQQx7lj1SCt+yGdTGRvNLJxrf5/W2U=",
@@ -345,10 +338,6 @@
    "module": "sha256-K0YGEu0c8lQSpDDtf7fvJOqjRj2SLeIacpIuMOKQAsc=",
    "pom": "sha256-MT6heBXt1INL3EYSvnSIAkUu4yqFHvjUbZRXWRDX1Nk="
   },
-  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.22.3": {
-   "module": "sha256-47I4KrdLamz+HeOZ8oEsG76YL3D1F/egCaQ3IGDfXYY=",
-   "pom": "sha256-SfQwtdiUyYPGoGOGBzq58mkn+vCBNP9wlqSDOgXQuNQ="
-  },
   "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.22.4": {
    "jar": "sha256-kbC+6XBVmEuhGM5u1RePjYkZcKolooBsNWOCisCnpNM=",
    "module": "sha256-pMA5tuVshGQ50NYcLnUAfPIwDmfCyghjmkr6BQGqBQ8=",
@@ -360,9 +349,6 @@
   "com/fasterxml/jackson/module#jackson-modules-base/2.22.4": {
    "pom": "sha256-MQNxX6dhBLIjVRL1imERnbcSUQQG5NOZbkfH06AgFNg="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.11": {
-   "pom": "sha256-9zFyY1fdCGw7EFax/8QoqDCwanKbGQxwrpSJswEiZHs="
-  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.22.3": {
    "pom": "sha256-GaouH6SlQb0ggV8RD4DpIyvD3uh9JJK7BOVs38Tyi7Y="
   },
@@ -2311,6 +2297,9 @@
   "io/netty#netty-bom/4.2.19.Final": {
    "pom": "sha256-eM1BXc/c1VDXgcZMmgO3Psc9w0ymX7nlZ7a4Tk3+QaM="
   },
+  "io/netty#netty-bom/4.2.21.Final": {
+   "pom": "sha256-iKLU0cxksoNhcjoh26N1ov/6z2T4Gm604EQwQwPzOCw="
+  },
   "io/netty#netty-buffer/4.2.21.Final": {
    "jar": "sha256-SzQguKDjkog4iVdJryUPrDRUth7EipVDQ0X4FecgWwk=",
    "pom": "sha256-iHlIraSB8fZEGL+Pp8ZCcnJBr8EmBb+QHOgJYT1E3tE="
@@ -2319,9 +2308,9 @@
    "jar": "sha256-MZ9w+Yq1LCfDpGwf2PDzJ0a3urOb9+PxJvLD8tCrmyM=",
    "pom": "sha256-KQyo9/AzThnG1R2lg9Nu+0+5gHWDvVfe/BFhWZmN41k="
   },
-  "io/netty#netty-codec-classes-quic/4.2.19.Final": {
-   "jar": "sha256-xvV2WsLLN84jFW/OQGKf8CIbgOU8+mivIbrQje83AJg=",
-   "pom": "sha256-6ZRcP+qL/jALgbs2p1TvPZbAphAuMqbLPrX1dPwg78I="
+  "io/netty#netty-codec-classes-quic/4.2.21.Final": {
+   "jar": "sha256-pLIA7FfPvkZTOE5AwMHr6xTgYwAaqK63USQNJcVFVNE=",
+   "pom": "sha256-g/PMKFflReMEnQSy40M64clSc81M2n98RotwwaHbkIc="
   },
   "io/netty#netty-codec-compression/4.2.21.Final": {
    "jar": "sha256-DC1P1+kapfFcXU6RtvO/6IgaFvAmDJ6C0Tg/VFMpOXQ=",
@@ -2335,13 +2324,13 @@
    "jar": "sha256-+2G7qYd4Z0JNILGI3Wz3e+0U6C4WIqGb4F1FiG9BJM4=",
    "pom": "sha256-z/59o78LlesaHJ1zLbcNgTmUxLndOajTvB8xEu7tN4g="
   },
-  "io/netty#netty-codec-http2/4.2.19.Final": {
-   "jar": "sha256-9FdWsSp1uQfpjNAVjclHMIykY809J7kDXRGgJaT9vE0=",
-   "pom": "sha256-BcxeFQVSYCMFmG9tx0/BZDdBRSo41Da206iNLPqfH0k="
+  "io/netty#netty-codec-http2/4.2.21.Final": {
+   "jar": "sha256-A/mvbC75mLVfFB/DKMejs2AysrsO5ZQcl6vJW9Qm8Yc=",
+   "pom": "sha256-1rLlErhulc95qqy4vOSO5gu0hb2ETzTJc0qp03S+MgU="
   },
-  "io/netty#netty-codec-http3/4.2.19.Final": {
-   "jar": "sha256-oTAYQnc1VUQopAnCeuZ5xEYUsx/UAoN8qnUwqf1oiiY=",
-   "pom": "sha256-mhHf4WIw7WUx+HLU6Kn1nhEaf7NGTZCu7g77VC4dmLQ="
+  "io/netty#netty-codec-http3/4.2.21.Final": {
+   "jar": "sha256-qRd/tKK3UKMqXyMdiGFZ45RdCQaoeF4vz5QuQtJSIfE=",
+   "pom": "sha256-uJJLqdykP3gj6hZYFUkfVrJrBZBBnsGAACThhHNQ6xE="
   },
   "io/netty#netty-codec-marshalling/4.2.21.Final": {
    "jar": "sha256-PbpC9vi6OLzkOcAaLYeQWEP2ZSLQnbcZhKWR2Ph8Tlg=",
@@ -2351,31 +2340,31 @@
    "jar": "sha256-oNeYTL6+pWFESKFfcd5KCeVpq4iKBmAgchaRAvJiYx8=",
    "pom": "sha256-5TWK1HGUzKcDbPUnzwGm8+ENEjqGyapRqxMBL0gCZzg="
   },
-  "io/netty#netty-codec-native-quic/4.2.19.Final": {
-   "pom": "sha256-/eoQTBVj0MVpWppfFUkfKFY5oESy7eRApkRIjfxSHX8="
+  "io/netty#netty-codec-native-quic/4.2.21.Final": {
+   "pom": "sha256-WsMDTa8Nev/TNft2DmNgbJ8e+ClO5KC5kfF3RtW8GoU="
   },
-  "io/netty#netty-codec-native-quic/4.2.19.Final/linux-aarch_64": {
-   "jar": "sha256-vdBEx9bC5ntkfyA+MExVGTVpO7p4nCKhkg5F4Ar8bCs="
+  "io/netty#netty-codec-native-quic/4.2.21.Final/linux-aarch_64": {
+   "jar": "sha256-94Xj1c4WiA9R6WET8EUTiELt7bK4vM2DNSAi4LCD9N4="
   },
-  "io/netty#netty-codec-native-quic/4.2.19.Final/linux-x86_64": {
-   "jar": "sha256-/Y0H4qZ6DYV00CtpiIjMT2BNGEnPIFRMj5rxnLM1MMY="
+  "io/netty#netty-codec-native-quic/4.2.21.Final/linux-x86_64": {
+   "jar": "sha256-8voKklil5lQK2TBdQEtXOTq3ELvhRGPLVmaPrXVQMpw="
   },
-  "io/netty#netty-codec-native-quic/4.2.19.Final/osx-aarch_64": {
-   "jar": "sha256-FqCpmumjJhye0vJG7mkmpRjc+B1rAg07RKv1EVeSuZg="
+  "io/netty#netty-codec-native-quic/4.2.21.Final/osx-aarch_64": {
+   "jar": "sha256-RAwXZm9uOhi32b/ixSLfgzxr28eahDk7Aq+AHHSnUfA="
   },
-  "io/netty#netty-codec-native-quic/4.2.19.Final/osx-x86_64": {
-   "jar": "sha256-GyZz8i78C7QkDrC3a5WS2A7wBqcdcO3ohMlBMJPNeH0="
+  "io/netty#netty-codec-native-quic/4.2.21.Final/osx-x86_64": {
+   "jar": "sha256-o3XLugvXeXVfEufzrcsAS7w/q8tSDBJSSbmxl1mYxIw="
   },
-  "io/netty#netty-codec-native-quic/4.2.19.Final/windows-x86_64": {
-   "jar": "sha256-iXmiqzSkmKtEfqrXHNIzyjo8UENpXVew8DXxrdd2g28="
+  "io/netty#netty-codec-native-quic/4.2.21.Final/windows-x86_64": {
+   "jar": "sha256-83yC9J111IjmgT18fyhAdWoc+H3335UDdvctMnBI2s4="
   },
   "io/netty#netty-codec-protobuf/4.2.21.Final": {
    "jar": "sha256-LO+mdkLgm/eEHwIrVNMHLnqOKgKQ4a+Hh8FH1DHKFF0=",
    "pom": "sha256-LjeteiRyWHAzj/X0uJmI5WAx5fMw0XTmZbtrAktMmH0="
   },
-  "io/netty#netty-codec-socks/4.2.19.Final": {
-   "jar": "sha256-uDcETo7b2Xe6/k5kPBOVikXPDK79Ezi35mYOcWp2liQ=",
-   "pom": "sha256-4jiV4KnMQWZr3lTmjZLqeXGJPgoTFP3xyFr22ZIeZ4I="
+  "io/netty#netty-codec-socks/4.2.21.Final": {
+   "jar": "sha256-XAhqIu+/60RGp53IXGWFWZNJoHzxVZko+8nC43bHXuc=",
+   "pom": "sha256-GdkSw9Y6yAk9nN+UTWXgSstP4gF+7HwCSKx78zNEKjA="
   },
   "io/netty#netty-codec/4.2.21.Final": {
    "jar": "sha256-1t0EvFKx2GnhmBjJb4WYiDmMxxWl6KFYrjmjwQ1AwUg=",
@@ -2385,32 +2374,26 @@
    "jar": "sha256-fFAVh7lJa3nMZYIqTPU7B7UGfrrJUzuEhFJLlKsYLHQ=",
    "pom": "sha256-B8DeLZ3wwaKFznhImwtKdrq9RUTs0AGw910hNztBDD8="
   },
-  "io/netty#netty-handler-proxy/4.2.19.Final": {
-   "jar": "sha256-akb7VxbIsqIn49XkUzq2errMxss6T0Mf8O0IWa6KaZM=",
-   "pom": "sha256-KE2vdvi6FP6NjEe7IreIRebfOr3yXQDf+mCHO1hsLEo="
+  "io/netty#netty-handler-proxy/4.2.21.Final": {
+   "jar": "sha256-WEbjjnJmoWb9bCdgFqnqpG8PBml9P5y43aF7W//mO5I=",
+   "pom": "sha256-kPe+rozWI+gb1YmZWOnOB9jRsph7bvajPv3auWkyMCg="
   },
   "io/netty#netty-handler/4.2.21.Final": {
    "jar": "sha256-3BzzBjIkq21UaPUew6Bkg56ZPrR+Mkwt5UbHkFLlsFE=",
    "pom": "sha256-S0DwVYCvhDkORlVpg23HfXpfyTh9/4eoI6Rd8+05Ug8="
   },
-  "io/netty#netty-parent/4.1.138.Final": {
-   "pom": "sha256-dO4f9S5Qw/0lqbaq0vEyyPP85On61rFQRJBdkRpE1VM="
-  },
-  "io/netty#netty-parent/4.2.19.Final": {
-   "pom": "sha256-E8zOO3jnHRDxJk1ipjNnahqnF8m9GaAfHbNrC3KqU4I="
-  },
   "io/netty#netty-parent/4.2.21.Final": {
    "pom": "sha256-hV+VU2xxn09Mj3GhneaMWv5qpYVw/70jZeyxO8ZUu7w="
   },
-  "io/netty#netty-resolver-dns-classes-macos/4.2.19.Final": {
-   "jar": "sha256-Q03ijh4hydHD3S70l+P4/zq7oACpY/zV6x2FlwzkNPA=",
-   "pom": "sha256-qFGPV2bhNFdVSs2bmUR50X/5JDzXgnkezEhEKH6duyk="
+  "io/netty#netty-resolver-dns-classes-macos/4.2.21.Final": {
+   "jar": "sha256-yNMXYl9o/UaU/zqye+nNf6eJeESDjCSmPgwvMIVOgJY=",
+   "pom": "sha256-6D7YpItNlQqYqnYs55THAXrpw5P+c40yJXQjmeVM1Fg="
   },
-  "io/netty#netty-resolver-dns-native-macos/4.2.19.Final": {
-   "pom": "sha256-4QNYWJLl7HF6DQ7DPWgGidzmpHyvpzSU/CJ2DUs2kq4="
+  "io/netty#netty-resolver-dns-native-macos/4.2.21.Final": {
+   "pom": "sha256-yvUNCt5XXsUGu55Fn2mK4ChtekAIpTmUiJQEpLflsG4="
   },
-  "io/netty#netty-resolver-dns-native-macos/4.2.19.Final/osx-x86_64": {
-   "jar": "sha256-DB7sJtnAqiYpWSCAEGs8det/EM3eSmslHihz8pxDHB4="
+  "io/netty#netty-resolver-dns-native-macos/4.2.21.Final/osx-x86_64": {
+   "jar": "sha256-hwmkquCn281aP7ZE64mzk6iK7XcdQNbElvJ76uQCcoo="
   },
   "io/netty#netty-resolver-dns/4.2.21.Final": {
    "jar": "sha256-dSHdymeVo2eVlNtga5RUVwY0s4V5n1UHRCRGc1Nx80k=",
@@ -2420,39 +2403,36 @@
    "jar": "sha256-O6U8caQSSPEM1J4n09lpkD8yc1PIvyGON4ypAricar0=",
    "pom": "sha256-8SizHgKonuSImuKtN+zZt/Me4yCKq6fuK79nQCgN40E="
   },
-  "io/netty#netty-tcnative-boringssl-static/2.0.84.Final": {
-   "jar": "sha256-Ff4RGQbSixB12mNi22t2WQsjLdQA4UAc9K82/E8yGt0=",
-   "pom": "sha256-hvT47Idl2xQmN2TmRzB5Jjoduqj1mFGYE7v1XDFyzi4="
-  },
-  "io/netty#netty-tcnative-classes/2.0.84.Final": {
-   "jar": "sha256-ekQ3q/mLDOwFOvREP+MhF30s/M/se8rU59i3VXG77E0=",
-   "pom": "sha256-fT6k91unEXGLKT9sokHdNwTEhyYtw5QV/Km7NEf+Pxc="
+  "io/netty#netty-tcnative-boringssl-static/2.0.85.Final": {
+   "jar": "sha256-PIPP9FZsdWfAg5sZYsTJY7w8M5oBSodicbAE0nkOIwY=",
+   "pom": "sha256-vo+FcAgt2nqc4bumrzKiIwK8y+sbcK+ETdDLKONdV1E="
   },
-  "io/netty#netty-tcnative-parent/2.0.84.Final": {
-   "pom": "sha256-Q3EXg/zUhG6X1zkWvqXZRR9b/EkCuxmNJThFCnJreTA="
+  "io/netty#netty-tcnative-classes/2.0.85.Final": {
+   "jar": "sha256-PBvLqNgNcAInfv/mdQmXmzp70iNBurJ2uUaDfwt2+DE=",
+   "pom": "sha256-sSzoT8DCbUuGp8Pym/X1xPX9No5wYPavIfLzJ0DJe3Q="
   },
-  "io/netty#netty-transport-classes-epoll/4.1.138.Final": {
-   "pom": "sha256-DQqa75AeXgZODGw1ylv6CtBjMlF8oTOKf2tKzG25hdA="
+  "io/netty#netty-tcnative-parent/2.0.85.Final": {
+   "pom": "sha256-+/wjaY6fsUnuAAACutij8M9CfvXO7RncbOWaEFE5eI8="
   },
-  "io/netty#netty-transport-classes-epoll/4.2.19.Final": {
-   "jar": "sha256-TZa6jdmKzpmPaue/5Trp5YG9kq0vfr5b2ZTRokMG234=",
-   "pom": "sha256-+fyN+8JxXy86AoL1ssm9kbjF38K+w/PwsKZZBMcLAh4="
+  "io/netty#netty-transport-classes-epoll/4.2.21.Final": {
+   "jar": "sha256-FpSG1VLgxMztyfnSW5K9T+kobuYzhZqmqnAFEinC0bs=",
+   "pom": "sha256-CbLtg4fUG/fstCT6vfasDBk2EZ0I0KpDEr9gl92skJY="
   },
-  "io/netty#netty-transport-classes-kqueue/4.2.19.Final": {
-   "jar": "sha256-4d7LW/aaRRGN2Lf6esgVRiJ1xQVfdZWbeo1Tgxlrmuk=",
-   "pom": "sha256-Yz/YxWhA1/mgN+5FuwWeIq0I0tseEDiewV0CnbIgLtw="
+  "io/netty#netty-transport-classes-kqueue/4.2.21.Final": {
+   "jar": "sha256-dBxqtNXAy9L9IDKFdr+X6xJAr6PLM6QDEb+LVgNPpCA=",
+   "pom": "sha256-cLms/iiUZZSCcJfl+cIFNAXxEPVuLdVpAwduYmvVyZw="
   },
-  "io/netty#netty-transport-native-epoll/4.2.19.Final": {
-   "pom": "sha256-TVJ1HZhh57A7tncE5yXw/GpTPdMDnzWFHiJrVO6CGhA="
+  "io/netty#netty-transport-native-epoll/4.2.21.Final": {
+   "pom": "sha256-R3/kGB5kmlu4gUehbIGpLzNSW8WBG9ZPNpCO1VUXBA0="
   },
-  "io/netty#netty-transport-native-epoll/4.2.19.Final/linux-x86_64": {
-   "jar": "sha256-PdAVMvNFQGdsngFT+WpEx4pz8rARjvRssUJH5RLd52s="
+  "io/netty#netty-transport-native-epoll/4.2.21.Final/linux-x86_64": {
+   "jar": "sha256-X0Ra1+jHk/at7leHanHtGgHTmZKm6f2ouy9yrTUVmaY="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.19.Final": {
-   "pom": "sha256-F6/U11aYpiFCkPvOVbSEO0+OTh4DEscLNkZsD6ZxLFo="
+  "io/netty#netty-transport-native-kqueue/4.2.21.Final": {
+   "pom": "sha256-jryC73y1O6kWtLKGH42QOW5g0LNuUbZZu4yVv40FYA4="
   },
-  "io/netty#netty-transport-native-kqueue/4.2.19.Final/osx-x86_64": {
-   "jar": "sha256-qZlnFcDUPDXZSO4z5gzsl4Pja9oW/tdOAdM9TUCJ9/0="
+  "io/netty#netty-transport-native-kqueue/4.2.21.Final/osx-x86_64": {
+   "jar": "sha256-a4vdrRIx8NPQ9aryjS0gsA8MVZMpGsuQKOC4mkH9efo="
   },
   "io/netty#netty-transport-native-unix-common/4.2.21.Final": {
    "jar": "sha256-R4NuX/+i5KyplMXjH5kqEt8lEai+aX2b8QSsjI31FFk=",
@@ -2997,6 +2977,9 @@
    "jar": "sha256-a6Yrdhyy3gufEGgpUT/ZLkOub1WKV9rHIZpNFhVm7h0=",
    "pom": "sha256-tJSnO9znqoGKOOjehNnPZzguVEbH3xjSz7Zfol90q+E="
   },
+  "org/eclipse/jetty#jetty-bom/12.1.15": {
+   "pom": "sha256-svNTJGLd6vMBiWhuSrYi8in0HQAj6v7mbr2cYg81kds="
+  },
   "org/eclipse/jetty#jetty-bom/9.4.45.v20220203": {
    "pom": "sha256-6GaLKkTnymO8Jr36Iyevfj+X9wncvMXnsQnYH+w6VbY="
   },
@@ -3072,6 +3055,9 @@
    "jar": "sha256-IdBFhzPJUeCjwNb/CeYQSnMkBPKqRctL4LsdhDhy/+g=",
    "pom": "sha256-EqykEMk7ThcA2RwnjYl1bZtbYKfBKuh67v4KaHLGHpc="
   },
+  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.1.15": {
+   "pom": "sha256-CKXKY16nNV/tslInEOeS56S0Z3XzR1Gt0KR8ognyA/M="
+  },
   "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.15": {
    "jar": "sha256-Z2iLzjgDviB/52D8tsORW2Tfnoik2DO2JKp2/j9FQD0=",
    "pom": "sha256-2aOSCxVXAisbkNJnFK6ea6SSuWsBuqn+N6YfgezNTSQ="
@@ -3188,6 +3174,9 @@
    "jar": "sha256-rrfWeyBzChUzRICD3V1tbIN+V3sQzPHlNM8JUbxXNHA=",
    "pom": "sha256-bvsISXEXIyIXWwD1cbST2szODGxDQUMuaMIKsk2ooDo="
   },
+  "org/glassfish/jersey#jersey-bom/4.0.3": {
+   "pom": "sha256-cp8gXZuSa8Y+5rPREL4RAplPqWAkl7Qu2Q3Bp1RtPpg="
+  },
   "org/glassfish/jersey#project/4.0.3": {
    "pom": "sha256-rnDwvZoZc5/hn8g2ENd4MXJDaVtt63ffsObnP1MM7lM="
   },
@@ -3508,9 +3497,6 @@
   "org/xmlresolver#xmlresolver/6.1.0/data": {
    "jar": "sha256-HW5NuZQBroujw5CrfLTXlKRghOGja9yvrpHiM458Ww0="
   },
-  "org/yaml#snakeyaml/2.5": {
-   "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
-  },
   "org/yaml#snakeyaml/2.6": {
    "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
    "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
index 98362b3a2a28..429055041c88 100644
--- a/pkgs/by-name/tr/traccar/package.nix
+++ b/pkgs/by-name/tr/traccar/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "traccar";
-  version = "6.18.0";
+  version = "6.18.1";
 
   src = fetchFromGitHub {
     owner = "traccar";
     repo = "traccar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jFIvi2jLf81aBEScFIBnXVBTIiocgjWXJ9YvPFkFD+k=";
+    hash = "sha256-biVFc8xCwdGgQnrRImaxCffkf83CaPj0uBdRkI7MIo4=";
     fetchSubmodules = true;
   };
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/traccar-web";
-    hash = "sha256-wxn/fZXFd1eBu/hOUOJFd/VkfB3cnxfcPdAU/0zS/CI=";
+    hash = "sha256-x7ZepSXUy9/KgeUQeJ+TD0GBaN+B9Uq0SsrzcQaLNco=";
   };
 
   preBuild = ''
