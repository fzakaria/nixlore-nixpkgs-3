From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-lyrics: 7.5.3 -> 7.5.5
Date: Thu, 17 Dec 2026 04:03:15 +0000
Message-ID: <603501.patch.5bb26a0adf0f@nixpkgs.nixlore.dev>
In-Reply-To: <603501@nixpkgs.nixlore.dev>
References: <603501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603501/commits/5bb26a0adf0f4cc093849af13a358d3999083d47
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shub39/Rush/compare/7.5.3...7.5.5
(cherry picked from commit b7e35b298a1657b5801532466d6607cdb174cc56)
---
 pkgs/by-name/ru/rush-lyrics/deps.json         | 1263 +++++++++--------
 pkgs/by-name/ru/rush-lyrics/package.nix       |    4 +-
 .../ru/rush-lyrics/remove-android.patch       |   23 +-
 3 files changed, 666 insertions(+), 624 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index ae9fb4465ac9..2447d6188eaf 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -51,67 +51,67 @@
    "module": "sha256-mAOREpmtfxBJH7AM7QZ3H0dLv7UNLLk0sExeV79pFZA=",
    "pom": "sha256-Wn8tmNFKL4YHDqKdhJDiYpn0jwhQtpG3lU0293kQ5T8="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-annotation-jvm/1.13.0": {
    "jar": "sha256-1a+8UJkZSS3fu33d1ICg+8te0eZBosP7UtF9F4mSG4k=",
-   "module": "sha256-6zEU5jZ+kEbEFwLAyJ3k4P9KBJiC8NguCvvGZM5ZvbA=",
-   "pom": "sha256-p01N8HIJ7HvIFIQCppNelaoIRQ1KdxNBuuSu27kC5lo="
+   "module": "sha256-MgT6FA20tguioHps4QkViinlPJwlghGtJm2zBC7egh0=",
+   "pom": "sha256-aeR+I2l4xp+WtfcbD31WMw8Y5Z8EUrMJJb1RhjdyzkI="
   },
   "androidx/compose/runtime#runtime-annotation/1.11.2": {
    "module": "sha256-NhSpP6QePns7dSfjf64wXhswojyyKF+s428wXbuC9Fk=",
    "pom": "sha256-Smd2+thKJeT9sP3AaLiAilcuXMDpvscSsilMHjmsCTY="
   },
-  "androidx/compose/runtime#runtime-annotation/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-annotation/1.13.0": {
    "jar": "sha256-PR3IYU0Jv04IRSckS873oO61VteB05tT6Y+evMg1424=",
-   "module": "sha256-zx9a9L48u8Z1yDn5myqskHIwcKda5jD7BQqvYvhNW2Q=",
-   "pom": "sha256-yEL3lkDQyGcT5weVVDNwqtwFjabCUYaZF0oeYwZa5g0="
+   "module": "sha256-vH4BLi0dId80P1eSzUMwoXL+hJ0JztJvTDNyEu22TB8=",
+   "pom": "sha256-ypoCnoKHytKagbncult5+2mXF9SaxwnkKdTgww10DsU="
   },
   "androidx/compose/runtime#runtime-desktop/1.11.2": {
    "jar": "sha256-aVUa7o+SEUkhgW89mqpmBiEE2yKO1XEKZmb3rb36/jw=",
    "module": "sha256-b5bQGrIJuGKdS8crPLYqzT/hKshtjg/0349RsopLKkQ=",
    "pom": "sha256-EtXDwmN11h2Sv/Bn09S8gJ5H3KE/I9H2BuVUcBJ80Do="
   },
-  "androidx/compose/runtime#runtime-desktop/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-desktop/1.13.0": {
    "jar": "sha256-tAxuYmaannQIGD1/NIVTHFHoc82M373m35SUCX8nwW0=",
-   "module": "sha256-fRlfcu7XmB1LPmXNpz3FMU0KLO1AYN1KMJxUhWddf8w=",
-   "pom": "sha256-76PU86AMs21WzR6P7NWZ0PdBz/dd9VSi8zuwl35rMpo="
+   "module": "sha256-X0sPxciUdIC2YsXtK+RgW6vulLWV3dr3ddyEDp+3xy4=",
+   "pom": "sha256-rxOtvz+rTW2G8gzlJ6wuBhe1oz8sh3Kx1r2QRuSKiXg="
   },
   "androidx/compose/runtime#runtime-retain-desktop/1.11.2": {
    "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
    "module": "sha256-jnF2lFlOIuU+IBhrzSS9g6J/QcAQP1sr3LPsRXNCQn0=",
    "pom": "sha256-x7EjehNSlhZPkgt+FUwmSyv9rQVSVQBDdhV4cA6jNdA="
   },
-  "androidx/compose/runtime#runtime-retain-desktop/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-retain-desktop/1.13.0": {
    "jar": "sha256-e9yl1Pte64lA7yEF2jOj5QYk5KFGDif3iwTNnZgmHyg=",
-   "module": "sha256-2NYoDrGfSTrZ6bWf7fsaOvNfomb16rTBPY1TMllzlHc=",
-   "pom": "sha256-r55nCFnYmZeP31uA4cqN2E4ffOWxZCjWy5NdyS+cAbU="
+   "module": "sha256-2JwGw1R4ilgrlVkEqc7J6lvaPvJJClUq6Wvy0ZFA64o=",
+   "pom": "sha256-zcsOAoih3pfgkE6JlBuFvizDuggMUI4VWMPJxx198A4="
   },
   "androidx/compose/runtime#runtime-retain/1.11.2": {
    "module": "sha256-zetoCiKgEn2QY9hj1syYoi6BIXIeGHCZYdU9EpytGHI=",
    "pom": "sha256-H9Opc9dmUGpvO9tc80BY7xISKV3219XNeSPWtkXPoZw="
   },
-  "androidx/compose/runtime#runtime-retain/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-retain/1.13.0": {
    "jar": "sha256-wKcgkLEPUBCqdAe/gN+ZVss59tId+povfXlVUjc6Gww=",
-   "module": "sha256-svRnZ+s11IGHkylJpUCr6O7/Yeq4fz6p8DNSVEiwjl8=",
-   "pom": "sha256-JHYFV+DTD2NTprJ3gNtCMO8oBIojJmP2i6dkCpqxSkU="
+   "module": "sha256-lU3gj9bLwb0kcJmCxDIAyXolEgNgqylMic4/apGsLmU=",
+   "pom": "sha256-3L4UYiOF9u79Vrq+BCEiUAaNK5jzCJWV8BgikfBR6Ws="
   },
   "androidx/compose/runtime#runtime-saveable-desktop/1.11.2": {
    "jar": "sha256-saF+bCJt67Qsoif1gEWdnZ3qYtQqqOaF71bNfOdwsaE=",
    "module": "sha256-qRjbULEcx/dEJhf9My0a3Ut72bIqIOpMfYHfAeZNe1g=",
    "pom": "sha256-nUKDfFDNQ3n/5QKT55cT1APh4+73w4HEES6XX24TtDk="
   },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-saveable-desktop/1.13.0": {
    "jar": "sha256-njxbF8mTsQvAgsJ3xQdLYy5XcBy+wuqLiqxqmIlr96o=",
-   "module": "sha256-0ct4Eh7P9rJt29VcN4YY40NpRWAk11gUFtTulBEwxjE=",
-   "pom": "sha256-pql/zrmlBC+Zvn85dmrf7G4NLaY02hML16zpCk+tmCE="
+   "module": "sha256-m2aE4SzAqodBLcRm2bcQmgq9aq/MXxHNSc0A0Wu1t5w=",
+   "pom": "sha256-h1sABk4OYydwkYkmTHKGKMmiEOtq+/b6PDh4pQrTcfE="
   },
   "androidx/compose/runtime#runtime-saveable/1.11.2": {
    "module": "sha256-L0uS8+cbpnQ5rVI2sge9WWYmzNVb7nDYEfLU1+CApk0=",
    "pom": "sha256-70hZYCbjOYhPNdacUpiMQqyWb0vINRa/X3zyEyh8oic="
   },
-  "androidx/compose/runtime#runtime-saveable/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime-saveable/1.13.0": {
    "jar": "sha256-HHfXf/qqBwSsxd1hnfrNiDLv6kNWvk7+TfmJA2uB884=",
-   "module": "sha256-1Vpkv9TrD27+S7O5zjzyLsgRbw70wdjTyH1j88jU9xw=",
-   "pom": "sha256-ywRFYHWwKLaEIdyYnd4+gO79z17B/Mo8glVk8uftCqI="
+   "module": "sha256-uyDbR42fjdpSxSmcnkdXw1+gFiEDitEgeyKEvOycor0=",
+   "pom": "sha256-pnoVBJ2jIR7fccldz5YdIeZKsM/bHQTyyWNTn0MAdEk="
   },
   "androidx/compose/runtime#runtime-saveable/1.9.5": {
    "module": "sha256-U27v7Z1ajxdLteMIqJ1tDpO9S/y5eEjqNZZORVtww1o=",
@@ -121,18 +121,18 @@
    "module": "sha256-aLriuaUArmOAm45H/xSZcnvBSkJASOBVMum55WOqoG0=",
    "pom": "sha256-Zqsry2Myf6uC84jtBvgW/CIyfhdSEaibFIPN5CmLgAo="
   },
-  "androidx/compose/runtime#runtime/1.13.0-rc01": {
+  "androidx/compose/runtime#runtime/1.13.0": {
    "jar": "sha256-BT/eHT9uZFfQ4x+XBDSbgiPC4/rXBtBn1nYKWojUsFE=",
-   "module": "sha256-V/92EPfyj0F3LRlxjmoqpmFWTOpNl95oMJxNLM5lqE8=",
-   "pom": "sha256-7+TxvL3E+O1rRSmW+D5wzs6CM/Db/7qyytGAff6vLFI="
+   "module": "sha256-g9VDMnC+nb0linAty5gtbOyQPBwmEWsT+dgppIAXFFw=",
+   "pom": "sha256-jq1cKUrYm19dBBkKX9KMbedJOjYEPZTC5mv9se+Munw="
   },
-  "androidx/databinding#databinding-common/9.5.2": {
+  "androidx/databinding#databinding-common/9.5.3": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-8VBitBmXEeJDmL3PElohwlfLgKCq+vyZoq6/bYbE56U="
+   "pom": "sha256-HHAIiDss0fzsr33FH/36LBSFRxkRmBKOn31UrCS0tKY="
   },
-  "androidx/databinding#databinding-compiler-common/9.5.2": {
-   "jar": "sha256-lYC6amOXX6xADt+qo1Vel5AVp5RH/iaCltUYOsrk0HE=",
-   "pom": "sha256-LpHXoUapA0QSYFZTHAcFF5g6kDy4bQpWDdXYnGPe5KQ="
+  "androidx/databinding#databinding-compiler-common/9.5.3": {
+   "jar": "sha256-HfswHM6v6ZykiMkPB3Y+CFXoq0YrSzePeAcggr0IziE=",
+   "pom": "sha256-DcI2UrILKmuykxirmfvTUj1TjAMnk0w4lbV9dWJST2E="
   },
   "androidx/datastore#datastore-core-jvm/1.3.0": {
    "jar": "sha256-ICnB/Pxt/grMJEvP4QsF4zopFbY4RDG0/D8ABexzqRU=",
@@ -500,133 +500,143 @@
    "module": "sha256-nr3vEnys5LrluoJfz9qeXAoabfltwgV4Gd5XlWF9pxU=",
    "pom": "sha256-FrCTutMECn26I/mscAIgsDiwqoF6nadxDfrE9c285KM="
   },
+  "androidx/window#window-core-jvm/1.5.1": {
+   "jar": "sha256-w774N7vrnK65rCVw7gFfb6As2AzfowouNg+WceYHN+A=",
+   "module": "sha256-3jutdVr8uL1Ro/3x9nVCNA+MGXac0OrEFycXZH4ZM6c=",
+   "pom": "sha256-j6BIvDdeFbAn9maoYdz5hcxsU3L4qSzklEdbrNAh2n0="
+  },
   "androidx/window#window-core/1.5.0": {
    "jar": "sha256-RgIeTnZOEbdnQImULZpduq0KiN64TCRdq9uFDyTUgjs=",
    "module": "sha256-WVYE8FWhJQjsPHdPLZDF5WQUumJGx1QXLZyVyKAOwE8=",
    "pom": "sha256-44ow/pqcy1dVMbJl/sjiMge9qYGJd6rklfP+dLnJ4fM="
   },
-  "com/android#signflinger/9.5.2": {
+  "androidx/window#window-core/1.5.1": {
+   "jar": "sha256-RgIeTnZOEbdnQImULZpduq0KiN64TCRdq9uFDyTUgjs=",
+   "module": "sha256-j79qIR6Ml7gy7zZfdjqcWSTG1ngAz7vuKiifHCyuiHE=",
+   "pom": "sha256-JUiyMEUwaB1xXWNtXuw/fNop/6qOewA6yXupC3nz1A0="
+  },
+  "com/android#signflinger/9.5.3": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-sHMipnrdYMYbTBARVE68DxFP24t0NuJ2FKjJyhpRNYk="
+   "pom": "sha256-HqqzmdIIlp3Rv8IgaRy8jZk+vyA0v00YPh8wG0f4JH0="
   },
-  "com/android#zipflinger/9.5.2": {
+  "com/android#zipflinger/9.5.3": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-7TJdyfiKJnAn/3+01uQZN6yIVGs/Aflc0cMNdsVZ2Ec="
+   "pom": "sha256-MV3+2KYBJGaiPVSPhi9Hta/3oK7U9YdsJG923Kf6Ba0="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.5.2": {
-   "pom": "sha256-U6ccSEcjBHFQ7iHhJxW+Yy89WVhBL7jN1BOGm66j6p8="
+  "com/android/application#com.android.application.gradle.plugin/9.5.3": {
+   "pom": "sha256-2cVapv7RF5QZHwMHtTQUImr+0BAiO/bcBoYFDOpvln4="
   },
-  "com/android/databinding#baseLibrary/9.5.2": {
+  "com/android/databinding#baseLibrary/9.5.3": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-JgJcIWg1VjIPjAsKPQNCdjrkveMsyL4g6tc2odoVG+E="
+   "pom": "sha256-k3Jm7dgZNmgbTPw+tShmLMngk6JztRbMuXoX1lqJ3Bs="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.2": {
-   "pom": "sha256-n5ccJ+A3xW6QuFxBjRNpp+i77JRKUBolm24YKS95DLA="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.3": {
+   "pom": "sha256-PBhmSch3yYfQCV8VoKyFVcoasoRMtDG43BwGIGw8EZo="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.5.2": {
-   "pom": "sha256-O+VcI8g1i0gKx9+bsf+CW94r0HSXx/P+PmahlH2ejCY="
+  "com/android/library#com.android.library.gradle.plugin/9.5.3": {
+   "pom": "sha256-mzVA7VuBjHAweXAV/U1EK8n2jgYTI61Qm754pRdL+ls="
   },
-  "com/android/tools#annotations/32.5.2": {
+  "com/android/tools#annotations/32.5.3": {
    "jar": "sha256-wsivrpCqcs8blONF95P0fkxGM28e1bBQOvxhMmA1Fjo=",
-   "pom": "sha256-AbP4H+bGNwIGPNt3VOZUuH2vShGI3IRmPVl1G/zUzyk="
+   "pom": "sha256-LklM3655AXZ/fy6ecnlpHNeugaP0zRZZxwpGir475sM="
   },
-  "com/android/tools#common/32.5.2": {
-   "jar": "sha256-XFhdMoQWeJgDkqBbQuj/vA7CbniSyiEpgvnjD0oHpDg=",
-   "pom": "sha256-anEyXFvxMTp2KKQkoYgPQ9h9Vn2xQu7FtKyVTbdoPbk="
+  "com/android/tools#common/32.5.3": {
+   "jar": "sha256-WvxhDV+Tn9RyBNqCpFl0w4xscs5pcFnBQY7GUHcjauo=",
+   "pom": "sha256-CKS05dRr8Ctpy2jNeJRle1TSoA42dpAzEylfnk1H71E="
   },
-  "com/android/tools#dvlib/32.5.2": {
+  "com/android/tools#dvlib/32.5.3": {
    "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
-   "pom": "sha256-XQFatq01e1fOPJibrhtEusWOG5HtNLdf1B9pqZ0ptS0="
+   "pom": "sha256-ZEmJkR15CYBmY0e6qqrBJA0F8dTkMUgQHIrooStgQbA="
   },
-  "com/android/tools#repository/32.5.2": {
+  "com/android/tools#repository/32.5.3": {
    "jar": "sha256-+kdvyZRWEHjKB7LSLXIKmOWKa75PsZThABj++fFwUj8=",
-   "pom": "sha256-oHjIPmhmRCXgwAWbuV4LgZUISdgalqjzHlOkLwemuhE="
+   "pom": "sha256-Fa28N7RNp5CWpHsxDPhMYLiwsQOzkmSh6p0+4pnUdWE="
   },
-  "com/android/tools#sdk-common/32.5.2": {
+  "com/android/tools#sdk-common/32.5.3": {
    "jar": "sha256-HDGuTa1f0i1sq8k4y9JKSELBM80kUvna+MoySJyQmwk=",
-   "pom": "sha256-HPp6INuHcDErCZcmoVDLayOoT838RiKL0/U1wOkik40="
+   "pom": "sha256-vh5Z+m2R1L5xIfjm+HNPNgIHHQiV/eiAewEpflhTUHY="
   },
-  "com/android/tools#sdklib/32.5.2": {
+  "com/android/tools#sdklib/32.5.3": {
    "jar": "sha256-SezFIi7VLjZTGRNYCJMtfyeaIhkEquxcz6dSk3NIctQ=",
-   "pom": "sha256-DjzVa4t/AKZMPv4xqHKgSopZ79fJLJkdzeibtYlZAsk="
+   "pom": "sha256-kH/xV+2oV9fzYDK6f1zvJISQlcFORnFcLIySQ6L/Yac="
   },
-  "com/android/tools/analytics-library#crash/32.5.2": {
+  "com/android/tools/analytics-library#crash/32.5.3": {
    "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
-   "pom": "sha256-/vfm30NYdQa/SRulLWhv0INvkVUYa+mDbHN1saCDCa0="
+   "pom": "sha256-38WaLxUluDvKcofjInqDTBMwjoedTze7Z7o4F7AsbBc="
   },
-  "com/android/tools/analytics-library#protos/32.5.2": {
+  "com/android/tools/analytics-library#protos/32.5.3": {
    "jar": "sha256-FPjVgAdFSxk/8YnzrGdDNz44TbOzJlnpMU3WjZLReHY=",
-   "pom": "sha256-ZqSo/wKTvJkHspSKug4gYOhw/+WUqinIizkfMW6AO80="
+   "pom": "sha256-xL/vUOMMI4z6kx1bTIxSbD+L+EhPPgNEcze7qKcMlJc="
   },
-  "com/android/tools/analytics-library#shared/32.5.2": {
+  "com/android/tools/analytics-library#shared/32.5.3": {
    "jar": "sha256-JC35EJ3gius2+8d6sm2y7ka5sCKsTvU/GrnLCPf0F44=",
-   "pom": "sha256-3dpDEnO6v97mYnMWcTXj+0LNeMBkpKKuF3lXRAUjnq4="
+   "pom": "sha256-3SsjtRFRkWxMVIcBVmdKf0NW6zjFMsLgEGB58ZQoSU0="
   },
-  "com/android/tools/analytics-library#tracker/32.5.2": {
+  "com/android/tools/analytics-library#tracker/32.5.3": {
    "jar": "sha256-lZIMdprRdc0Q9TS3bpWc5kZijd70gJ0VHCD6IL1aauo=",
-   "pom": "sha256-8lNaM7KdmrAB0MlIJVjxY9g1qWSkfLLFRrr4TG4l1z4="
+   "pom": "sha256-nI9cVfzEtPmalkbO1GI5jki4a7NCO0THTS8QVYUcpGw="
   },
-  "com/android/tools/build#aapt2-proto/9.5.2-16666295": {
+  "com/android/tools/build#aapt2-proto/9.5.3-16666295": {
    "jar": "sha256-sYMakQD660aqNTusWxRFGLrqbraRYmWJaeIuYp9fj1Q=",
-   "module": "sha256-g9Ywj/swEUih6LIyICPjA7jLjgstNstHYzWKFBphiyE=",
-   "pom": "sha256-ItVEah4VLqxiQ2bsQc3uPm8bof4ittf+Mjk8Q/3Map8="
+   "module": "sha256-kEqnNKZe+SGPZXevs1XXuujfcLgl1gPBqgZiTXshc7c=",
+   "pom": "sha256-1iz38quYx2tjOcqyzFtVi6ll3HrbnPeeoqFK554/Yrg="
   },
-  "com/android/tools/build#aaptcompiler/9.5.2": {
+  "com/android/tools/build#aaptcompiler/9.5.3": {
    "jar": "sha256-A5lt82CC8Q8cce5X/XU9RZNbyTUuYpUpS0cq3v/rNcg=",
-   "module": "sha256-jMpmpDYxiAyY2lDiX023m06XYKeDITPQtRffvjYC3KE=",
-   "pom": "sha256-a6s209D9u9sEbNDYn5GxiA73aNjBYV+uG+gk8GbEuCw="
+   "module": "sha256-63N+/+YEoO56bJJaOUtVrDZZFZR+GMpgbYVdcs0tzfQ=",
+   "pom": "sha256-Kd6VN1MEO+2192LJ4chayic+M4SGK/XAvR+YuFu38IQ="
   },
-  "com/android/tools/build#apksig/9.5.2": {
+  "com/android/tools/build#apksig/9.5.3": {
    "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
-   "pom": "sha256-6XrAsbsIWRRkdgg1pSN/X+t3XFvFHSf0WV88DariEbA="
+   "pom": "sha256-lEQjajfJGXEdXHuUlh7v2nuOl3HPsqI1QwEUKodQycs="
   },
-  "com/android/tools/build#apkzlib/9.5.2": {
+  "com/android/tools/build#apkzlib/9.5.3": {
    "jar": "sha256-Znounf/1br0ttE2HRZ1mGFhXnp6WY2XH74+GHbPWMbI=",
-   "pom": "sha256-48yDl/qySb6+UpHr6L0oVeatsgucL/EIXqfF6HXpM9I="
+   "pom": "sha256-MMAefQysvBVohCeggZ2wlxoDRRuhfK9GhR/GRxBgLuc="
   },
-  "com/android/tools/build#builder-model/9.5.2": {
-   "jar": "sha256-WHwL9rKLcbnYTAEvAJtwl0LcDsj/50d9ojDm5Ad8U6M=",
-   "module": "sha256-evPX15D2VJM+GCJhLx4at+gWUxFGbDP/EOV6gicN6fU=",
-   "pom": "sha256-wgvyZyK/EbkaaJe5gt1ekC1qnNkA4TkfISqYDZcPIEw="
+  "com/android/tools/build#builder-model/9.5.3": {
+   "jar": "sha256-rnD/cfP9XwR3mrUW1hB8yNGcHgfJXNQ347yOajrs21w=",
+   "module": "sha256-XqIeDdEXM5Q6wRlwo28WnlLkj+aSIBshRVjHhgh+nnQ=",
+   "pom": "sha256-eETIK7QtCR26KSbKOVK6qTc3nLzdWYzgyTksNmspqqM="
   },
-  "com/android/tools/build#builder-test-api/9.5.2": {
+  "com/android/tools/build#builder-test-api/9.5.3": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-1gnbpirNacjqRk6gVkqJoNgp1nInoS0jz9hlNyCuhXk=",
-   "pom": "sha256-LGx9jEMzmPA06NKUqcBxcr5sFcIt47csfcH+DZqJ0oA="
+   "module": "sha256-r1PZcY9ri34yXQvCm2yzBwDgIq+2KFlUQXAA3H9KaaI=",
+   "pom": "sha256-GDRiqV66G8sicKIW/92xrwfhsPw0E86TlIOuydayyIo="
   },
-  "com/android/tools/build#builder/9.5.2": {
-   "jar": "sha256-H9zucAQv7rnYPQJ74g14gDgYJFd3d9uCjepe4kuXjkw=",
-   "module": "sha256-qv9gGAnw0S4CePtDmyCUnrGRL5rkIII2Afd85++cYUM=",
-   "pom": "sha256-A/NYG6UfdhLAqzoWcGCzP9gzCJBZPdDitSQQ+a+Zro4="
+  "com/android/tools/build#builder/9.5.3": {
+   "jar": "sha256-hA/avUk/YkUlOsmqT5Rw3ylZ9dIzVWi1K6QZBMaeJec=",
+   "module": "sha256-1D+oljWIDnaulF4h97fO0mc5YI+hVl0UJCsceafizfc=",
+   "pom": "sha256-a/4EhQTozDe1h8IWLKtihePDDFyCO+BQWvHgCD/ushQ="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.5.2": {
-   "jar": "sha256-2TeeKgsQ8elHtfuxcmbqDVDGpoAFbkbd20T3JEZpLRE=",
-   "module": "sha256-5yd9ciGD4HGAgzC+OA8NIxYnivWjiN/cZDo8WGpaDPk=",
-   "pom": "sha256-SJtO4BUbeXycl4xp95d2GLp9p508XIjr3n4yi1JT90I="
+  "com/android/tools/build#gradle-api/9.5.3": {
+   "jar": "sha256-Hq1rTA0PGJR/BtXwjxrt/aJfjtlohtjWZw8wOTDQP/0=",
+   "module": "sha256-d19YS3ImVxFTfwh0f42vtvZbKRwuy7mYD6+rBZOKL1U=",
+   "pom": "sha256-lPmG9NvSG55Uos8FMVV/0bX5zhh2fn6yEJGh2S1WzBQ="
   },
-  "com/android/tools/build#gradle-common-api/9.5.2": {
+  "com/android/tools/build#gradle-common-api/9.5.3": {
    "jar": "sha256-TQugeyV4dcpjgTFv9GOnb+6q1vs52BC6J9tt/okGZ6M=",
-   "module": "sha256-ewvXgmULREzKk1ZonPIY4ZJ8pMm7+DCR0cjWXx/t9Xc=",
-   "pom": "sha256-0JlATyyor/Xt0W6XPbpWRlPs3kGcjzHpnEHmgA5diCs="
+   "module": "sha256-Gg5XndZ5GdbhhBySDlNJqBSmj7m1MYJ5q47+hKeorxI=",
+   "pom": "sha256-zva81mYzc40Pv+tXApwYkh0fL527U7IMeMjALYwFg8Y="
   },
-  "com/android/tools/build#gradle-settings-api/9.5.2": {
+  "com/android/tools/build#gradle-settings-api/9.5.3": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-OgIemHyZfMefWOIeCzqjQ8O1koYGKURbNTLsaoKskfY=",
-   "pom": "sha256-uD84dHXuD61bwrgOq/mnRd2NObHhPYozvjV9daCxEdI="
+   "module": "sha256-tuW3Z+elhrQIIw24IUhdlCls3FFuM0FerKh2tXx+Elw=",
+   "pom": "sha256-GawI1BP57sCPB9rA96oJGi6uJxt+CazOYK1AJmIJsv8="
   },
-  "com/android/tools/build#gradle/9.5.2": {
-   "jar": "sha256-9KESAQsGD9OTbB7cT1nisHK+nYeBoBzT0ZyVmYnpCyk=",
-   "module": "sha256-4VQnBz5NAXsh5TZ7sF0po+UCTqkmv6jAkr2+saseVY4=",
-   "pom": "sha256-VOqN1pqGqY9r8akzcJ9BWQTN58yb9uPwM6eHJ//y2IY="
+  "com/android/tools/build#gradle/9.5.3": {
+   "jar": "sha256-H+NZ+OnNnc2NVMT2VH5DokzzqWgGTjR1WkcsTrQQrc0=",
+   "module": "sha256-2z1bBcZW7EA5bv/hKTKY4rExBOMWxLy2oZ26+tjIbQU=",
+   "pom": "sha256-3uKa3oK+0gPdfxEa32Ec9fR0jfG/fSZzi7TdxqAXdww="
   },
-  "com/android/tools/build#manifest-merger/32.5.2": {
+  "com/android/tools/build#manifest-merger/32.5.3": {
    "jar": "sha256-12qEpW5N0eXSnjhipaYDqNWyng9/CfjiLKXueBHZUV0=",
-   "module": "sha256-pZPFdkhPvUFOKkuL8NSjKERjsIF3U2iS9kdv5Sfz6XM=",
-   "pom": "sha256-1t68xnHd9Nf8Zr8uf0P5OUm3MHy6NvOSu36He/ZYgdA="
+   "module": "sha256-rEBizr9oUgJSLHSUQKpd8o3Va1x9w22WIJX5VWJQwWs=",
+   "pom": "sha256-itgUujTPfOQAL5/38o/2ZMo6QfU9bdu2JiKrfQ5EvgA="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -638,26 +648,26 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.5.2": {
+  "com/android/tools/ddms#ddmlib/32.5.3": {
    "jar": "sha256-qBbVuxIHf8syDJSc9GlWqD5o++uRVYGGO3fw8lInHWU=",
-   "pom": "sha256-VGjVkWF8hIqg89PivoRSZ7clT0/fu1POHKZWQpCONv0="
+   "pom": "sha256-J6LBsKdpQZaBpY9JfmqptlfvIOuR1k/96jKYCXE7CCg="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.5.2": {
+  "com/android/tools/layoutlib#layoutlib-api/32.5.3": {
    "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
-   "pom": "sha256-PK7ML736yknXoUvT729XJe3KsMAW3+6PYwovg0y5irU="
+   "pom": "sha256-o48RbLkGNu51ZQL85mV46XOVmzUL6l9V7QnB3h139RY="
   },
-  "com/android/tools/lint#lint-model/32.5.2": {
+  "com/android/tools/lint#lint-model/32.5.3": {
    "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
-   "pom": "sha256-JFtE8NzrXOoVijBHQ1N6/QpFiOpwJfqHXBW1LYMEdMU="
+   "pom": "sha256-K1IJoeUiZsx3glHBp8eWT2JcinbQ+9rl0NC1MNedkjA="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.5.2": {
+  "com/android/tools/lint#lint-typedef-remover/32.5.3": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-pGqTS9clZeSrLVAkPYBYFKeJv9uRAecBVu40p/Mep+M="
+   "pom": "sha256-Jg1h8VFCA5oTjK5mr8mluu67v23oucikrjK0m7wSO0Y="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.5.2": {
+  "com/android/tools/utp#gradle-work-action-api/32.5.3": {
    "jar": "sha256-9JtoaFMUH1i/NGUdSS78zEq6xd4EmrrB+ZEHuHRyPCA=",
-   "module": "sha256-N8Igk3farC+kQQzeGPUklkkJ0Qrmg2H0MubnkAlk3Ak=",
-   "pom": "sha256-ycXxQt3FmXDwHeXeEWjQVkbM/UT6hgLymrr5fME6SYE="
+   "module": "sha256-C+3ClH2ucuvfjA76U0agPkZ7jhx5xnmOH9y6HH/sqY0=",
+   "pom": "sha256-iYghtaBkaOn4Kgs3liPGc35W/QeraLuNaj7yBLtSF5E="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -1252,6 +1262,7 @@
    "pom": "sha256-MyCiQjaytD2xUVtWWHsYqKHN8jj0Rl4g4+GeX0/RAhQ="
   },
   "com/squareup/okio#okio/3.18.2": {
+   "jar": "sha256-bZdGWSFw3ubbh3lptSCl952XQIODXJEaPhpYKV7lH2c=",
    "module": "sha256-H1b39IQM3g7J5kyjaphpbjs4TkVVDrLV3DrlsSvGJec=",
    "pom": "sha256-1jho/rU77+rllElNMpv6q9WM2cbwgYsaHaq4ntIEt4Y="
   },
@@ -1347,16 +1358,31 @@
    "module": "sha256-/2sBD5PJjIWEXw9hA9j0Yhr3w9tx7G3vTiVyvatfuGo=",
    "pom": "sha256-WJ2+tYOiPEPKLDD9TGl1a3hgUXBi8yfWpp3RbgB/ai8="
   },
+  "io/coil-kt/coil3#coil-core-jvm/3.7.0": {
+   "jar": "sha256-ehD2WNINMPXN62tFKtDg6yzSt5bmJXpjF9EvnmwDAc8=",
+   "module": "sha256-t82oldseXm72dkkN1QBxsWTahUp/3c7n3eW9EaXk064=",
+   "pom": "sha256-5Eqmpr3pmmcGd5uxCkAXCpEpNZrMoedrCqWO+RlM6YU="
+  },
   "io/coil-kt/coil3#coil-core/3.6.3": {
    "jar": "sha256-cduFkMhsgneJHUbCGTT4MF5RzI3q0vMQO/S1nNC4gP8=",
    "module": "sha256-grSua6ovca5IDPkPzUqxZO6S+tRc+T8I+5s4lFZVsho=",
    "pom": "sha256-bKisxW4ynZCeCGFPg1WQ9DUOvVoEZMsxF+7VLY7R8Aw="
   },
+  "io/coil-kt/coil3#coil-core/3.7.0": {
+   "jar": "sha256-rFU8t02DGHyIJygS6oICGaYaqsP8TW7okHFD2s9nNLg=",
+   "module": "sha256-enlqLNJhFeSNuTxEj/qS7z5MfiLUsozOy4oMqrwQ92s=",
+   "pom": "sha256-bzXd2dtH8nnJQqSYMLOln/NgHaz06LVDaXIKaFJ0qkU="
+  },
   "io/coil-kt/coil3#coil-jvm/3.6.3": {
    "jar": "sha256-qdvvtnS4pT6xjHSW12+VSFsZJw1n6NChumpmrqEB0TA=",
    "module": "sha256-CmOwg20NDWwIntGU9HGSLYvu9M1AtpZOLbQ4Q0fCM6A=",
    "pom": "sha256-gbxyXHqTKpKM4xFuuaZY0aR2e+bSvDmKLDitnuVnTU8="
   },
+  "io/coil-kt/coil3#coil-jvm/3.7.0": {
+   "jar": "sha256-Lrf+wtbYIj7P2En2MQzx+Ycueleo/XX1jtO0jIs955o=",
+   "module": "sha256-bLYs6UfwKFIjj+1RSoBUZQZ+UvpM9BNM0uN0WTbz0kg=",
+   "pom": "sha256-Ca6p22v0aJsa4Su9Q0pPylCzDbg3MH5zuiC8QxFG7HI="
+  },
   "io/coil-kt/coil3#coil-network-core-jvm/3.6.3": {
    "jar": "sha256-NCGZcuhxzzPUO7atcx4wfMPoDohHsEbQJLfXMEU7bBg=",
    "module": "sha256-2r9eX5I0Rh5y0XvlQXspA2vRq2VUy5ruc054DI8C6J8=",
@@ -1382,6 +1408,11 @@
    "module": "sha256-WMzbbfdnY/6bHxjIcnbqZNoyycw52emP92C+QjwTqHs=",
    "pom": "sha256-mU3Vkeru6DkkqSGQQUbYwuSyr8RsMquLyLKERHn8O+o="
   },
+  "io/coil-kt/coil3#coil/3.7.0": {
+   "jar": "sha256-r9gd5DRQnSFqXE4JUZzPPgOAbyi77eBFYG3ppU/ctwo=",
+   "module": "sha256-/fNxdiBip+EFcjsTvplXJavO7Ce/papOSP/WXRBsjgA=",
+   "pom": "sha256-uKzFbY/sxsHKe2SLc1XVu1xhbDxR+J2EWV2BVyyVFsQ="
+  },
   "io/github/oshai#kotlin-logging-jvm/8.0.03": {
    "jar": "sha256-YL4NH596yVQSO9LOi8BLzijLlYKDG2mNBjtg5sr3zrY=",
    "module": "sha256-GeL+XQA3OvXpYBIFxXKIjkcl1SPgfKwU8hVZNXh1oJc=",
@@ -1431,15 +1462,15 @@
    "module": "sha256-2cXzDOE5EMq7unsobKnsELBBcyAy8TVHjHkg4Tdu7Jo=",
    "pom": "sha256-FtLTdAfQ91OyZajNnvacr3f+d4ZDUdplKji9ksJAL2g="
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
-  "io/insert-koin#koin-compiler-plugin/1.2.3": {
-   "jar": "sha256-7f1jnB9N77LXwdgODzdBe2lgzjD/XAszUbGJ02/cqU0=",
-   "module": "sha256-pdJV9+wu4nrAlbUSQjoGLjUpAMKds59KTwFxcMKP4P0=",
-   "pom": "sha256-AjKogKJ8G9Mt1UVp2v5l0M3FAe0RPeYQK3swjt2WbsE="
+  "io/insert-koin#koin-compiler-plugin/1.3.0-Beta1": {
+   "jar": "sha256-g0C93/c3aJkzZ+PTBSWG6dMkmDTenPgDzSMrRqIlZ1c=",
+   "module": "sha256-3BSRe5zD2qEz1IodaG4FyKs5iKG7ythbfQe48clKlnY=",
+   "pom": "sha256-R0OVQu28xxAi2DCUDDIDwvf9pyeD9QLKDcf+X0wXC+E="
   },
   "io/insert-koin#koin-compose-jvm/4.2.2": {
    "jar": "sha256-O1x76W0z/ss3czczPI/5E9pjbFBtZu8MeXagvXJpSxw=",
@@ -1501,83 +1532,83 @@
    "module": "sha256-GCBqnfd/y+Hnx3gz3vxIEhHwz8ECQMyhJ7ea60Om2cg=",
    "pom": "sha256-avcxON4sYbBzgB+zxgPfD+CLISXBJYSol6O3pQ95jGU="
   },
-  "io/insert-koin/compiler/plugin#io.insert-koin.compiler.plugin.gradle.plugin/1.2.3": {
-   "pom": "sha256-bnitGypVCzdcXIpVS/pAjfDpm/pyfM3WwCapwS/UISg="
+  "io/insert-koin/compiler/plugin#io.insert-koin.compiler.plugin.gradle.plugin/1.3.0-Beta1": {
+   "pom": "sha256-ZV7OzI1hlRIjRJY44jtT4O7/3F2nvFWLHoBPguCYeJ0="
   },
-  "io/ktor#ktor-client-auth-jvm/3.6.1": {
-   "jar": "sha256-79zN+K6yKaYTWVTceuAOGHtmbHbl+8AreC/u5ioYMhk=",
-   "module": "sha256-ktuzUTDKUQO5mDFqBQrnoj/w3zPA76owje70PWIhg6E=",
-   "pom": "sha256-knWOhTFMq9pWHdGp2T3AeQLvQY4i0VwFJ429rLFrAps="
+  "io/ktor#ktor-client-auth-jvm/3.6.2": {
+   "jar": "sha256-CkRM4tugLcClS3/zGJL3AG7QnIjUk7MqMYTyVLQ5QVU=",
+   "module": "sha256-D2vESQpK/Fd9ssugBG6X6GNmldroLAbR9PVV26ITS6A=",
+   "pom": "sha256-5lrFIiWud79nSIF0wokVNrhKNv5ujBCWsaXIP57GFRQ="
   },
-  "io/ktor#ktor-client-auth/3.6.1": {
+  "io/ktor#ktor-client-auth/3.6.2": {
    "jar": "sha256-KuJTCgYa0g60lzPcp8o6KgQZDCgBkoRMNP8yjhdBhJM=",
-   "module": "sha256-3AFI2BjVV+TwlGHrlxT83pdbaWjHeYKt3QJhxs1Jh7c=",
-   "pom": "sha256-K6KQ//eVA9xDxACTpS/2EyOuNKljlqmZQkH/TkfriGM="
+   "module": "sha256-N39LYVpcH6F1R5rRd8vF54iI3Gw7914YYXbDwCksIrs=",
+   "pom": "sha256-yNgwrcFPCCKisdLU3iFUTcwvDYGR7OhNkTRYzFxZiMk="
   },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.6.1": {
-   "jar": "sha256-6pc+x/vS+kEy8GoA2+bTULbf6Fx4/J5sWU/DJP+pqA4=",
-   "module": "sha256-ZHh5Ge7kgBtrthddb7zRgdxql1KZD+1tq3EEJabIF34=",
-   "pom": "sha256-JDsEe3fUExNF0cC1vNuKRAuslhsDF7MMeUegy44WEkA="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.6.2": {
+   "jar": "sha256-5o9cY1nC2uBAZ0ysHvivHEC3vPCm9U6uBuu99jchO/0=",
+   "module": "sha256-Werl2KY8t37uGQnCcuxu5AoT2YO3sgSdikeb5HAmLr4=",
+   "pom": "sha256-JQT/M4zhSmk07O2UZKnrfS47Lz66eKFd7Gq2MaxWOZM="
   },
-  "io/ktor#ktor-client-content-negotiation/3.6.1": {
+  "io/ktor#ktor-client-content-negotiation/3.6.2": {
    "jar": "sha256-AkN6cOeF4FWNytFrMMXEHrNDlmTeal1Bant1r3K/o1s=",
-   "module": "sha256-bhF9z9FMxMaI4DnZnFDZ8b3F6w8FznAyKyyjWsjU/Bk=",
-   "pom": "sha256-wjuno0axKp8elr2XjG4JXjvWYdbNdxaboqylyEK31U8="
+   "module": "sha256-uqQefUpg9e5UfdfNXIZjhqYf4j42XKgMXf/zev5c7Uk=",
+   "pom": "sha256-Ze85/ymbEAmxI4xoxQoSpemFDxcsKll3hrrxTQzn6Sk="
   },
   "io/ktor#ktor-client-core-jvm/3.6.0": {
    "jar": "sha256-fcmjx2v0P2cugzGq0eywaGT2n0ZKsVF8JO2KOMhvgS8=",
    "module": "sha256-6hn2X9eEEesDBZIVnuK9JCcMW8GYqmhuuABnL5YZB3g=",
    "pom": "sha256-tdFO8HInNj20ARABVlVFuFH9XPJZtjUXdWINjG2wv2Y="
   },
-  "io/ktor#ktor-client-core-jvm/3.6.1": {
-   "jar": "sha256-OiiLTXWlLTskYHZQZ8L8A1vNGP/KoKIpb0uZg80vBB8=",
-   "module": "sha256-Qk4vN0hocsnN8C06tFJCcTYnX+Tn3e6CuT1iVsBSAp4=",
-   "pom": "sha256-FP4WjBPHUc922dkj5CuDPY0yiwqQZ3tvD9GAVoskFNo="
+  "io/ktor#ktor-client-core-jvm/3.6.2": {
+   "jar": "sha256-+557YRyI9tLn688LxDuXB0f2NW0c//V+uR8tuyfhTdg=",
+   "module": "sha256-zL4cNtp5k9qG8TFdNBBZ+K8WmmV7ISOg7yW6uUv25SQ=",
+   "pom": "sha256-xPWURX9iYJ+tcWngfk0oljldbla31F8E+/pJRFzIUuw="
   },
   "io/ktor#ktor-client-core/3.6.0": {
    "jar": "sha256-UMyt4eV02UZgNAe+cAuIuUqGX0cxHtgzdOeiTlf2elc=",
    "module": "sha256-0qI3nsPfiQIuw8Q4FhENH8VZ1jV6pTMXSS1m2VNlj44=",
    "pom": "sha256-4VXLLxrZC24jGKqKznGGAPia/xc1a7kExCdzcvg7Nso="
   },
-  "io/ktor#ktor-client-core/3.6.1": {
-   "jar": "sha256-wPIKHFhKjCO91btK/OSaT/BhejcfHn8f3bJtIhm52r4=",
-   "module": "sha256-fA9jPIH07eDCR4OKCvQA0LKalrBjifXDokaCZUdisbI=",
-   "pom": "sha256-yJC5dAgtpN+kQPRUPLpTCVZs4spe2mLqwbll6GxPu4Y="
+  "io/ktor#ktor-client-core/3.6.2": {
+   "jar": "sha256-UgR7MiqgbmsOx5XEnpAG7JXtXnCrRev5kfSM0wxv1+E=",
+   "module": "sha256-L57nv43VCIwcZ6Nqa5F5Xu6n27DTnTQ5ypmmZe09zbY=",
+   "pom": "sha256-N9tgmCa/eAItDzSFjXKyjLNDPrGxJ3S+amMZuNABiT8="
   },
   "io/ktor#ktor-client-darwin/3.6.0": {
    "jar": "sha256-j8Zucfr1HjpVI6C8XNgH+conVWaK9awQcVHBg+s7484=",
    "module": "sha256-ykJDdkw+9UWhmgG2CwBShCEMg0UA4ZBQmHAf1iyuwy4=",
    "pom": "sha256-E5Vz8lTv1Vf6SVQzAtXawko4NzWuiHCQqth2jjRFGjo="
   },
-  "io/ktor#ktor-client-logging-jvm/3.6.1": {
-   "jar": "sha256-c4ChWKZl+GhL+pTQxnRBJW+VfiGAmI1rexNspwQcTKg=",
-   "module": "sha256-ewFBi3sFbyxO17Fnv/ecok5Wr8tkUFouhkbupXUpxGM=",
-   "pom": "sha256-/x9WIP7DeclBXEsnS1pxgFghfNK1Fd8tX8i95LI81N4="
+  "io/ktor#ktor-client-logging-jvm/3.6.2": {
+   "jar": "sha256-DkJmtv/cvbhVUN+8hcw8vMjkV42XvUlhPxMPoAHjmiQ=",
+   "module": "sha256-hHHNPFEb6Z8hDLeVisv/JARU7jKS/3ghXyjzkk0BJwE=",
+   "pom": "sha256-eAijr97P7sIMn22JWYsps8ox3KCIyXoz4enNtRg2tMI="
   },
-  "io/ktor#ktor-client-logging/3.6.1": {
+  "io/ktor#ktor-client-logging/3.6.2": {
    "jar": "sha256-KE6tMrhZM4oLvLVIbX+oQc+PsPn8VhfpsDtyZMApAw0=",
-   "module": "sha256-EEAMqS5SAx1gBaIudCJbdzNkTElghk6a3BCVHip+mb0=",
-   "pom": "sha256-ExqEtHLmRG0ABj3p3Zkii9Xcvo0zrkeS7o2asGaF2Ro="
+   "module": "sha256-bDW77AVJl3s9JzsgYH0RlSU+gMGesQsOws9Z2JOMpkU=",
+   "pom": "sha256-y0FfcJXgbDGHn8SX6Ea7bx+iUd0LeCZnCnCp0ro9Ocs="
   },
   "io/ktor#ktor-client-okhttp-jvm/3.6.0": {
    "jar": "sha256-QO5yFm6vLDz4aPyHvXjoPXnaCz0NQ9FrOJ4h8s0sVsM=",
    "module": "sha256-IGdaL3EbXfWRC10kDyi1c7oWd9f9NsCwGk1VGP1PP3k=",
    "pom": "sha256-Dhg34IQbhX3gamb7c9NcY2S7tORbhg8VVyGQkmnT6HU="
   },
-  "io/ktor#ktor-client-okhttp-jvm/3.6.1": {
-   "jar": "sha256-l2RTFPb2vnv5TUdf5bBSKFeWN2seKrjSdVNqD2FUqB0=",
-   "module": "sha256-nhuPX7m2B3qapwGICKyN9JWGa+sFmi5ZsqiHnTYhiio=",
-   "pom": "sha256-+h72gedxkFpkZd916ZYj2zqPAEuBAo4Fd9mON+p8Glw="
+  "io/ktor#ktor-client-okhttp-jvm/3.6.2": {
+   "jar": "sha256-fERimRLTsqqwCWthkvx2amxJIMO4fapD/Hb7YaNt7RM=",
+   "module": "sha256-NUav8fLiZlCrHU3LQr6cbSNc2N0knnC03f2EiTKrEUs=",
+   "pom": "sha256-vU4SRWriv5hBuVVZeS7VMAxTx3NEYwOrMhOGUJcBHic="
   },
   "io/ktor#ktor-client-okhttp/3.6.0": {
    "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
    "module": "sha256-6by8gZYJk2d27ohwHWKcE1FXxIiiIKBYFKZqcnk8EBE=",
    "pom": "sha256-IqWrjplP5z6uS3DoSwVCkJAeCDTgkF2YnbDSFN3oTf8="
   },
-  "io/ktor#ktor-client-okhttp/3.6.1": {
+  "io/ktor#ktor-client-okhttp/3.6.2": {
    "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
-   "module": "sha256-wnPm1P+m1KzhfRcQ8gVJXJAY9kK4xNBkdFGCWgmcSqU=",
-   "pom": "sha256-uahqt0egIvqm6VyLYHsmSpqROYXLO6tDlFqI4aZKzy0="
+   "module": "sha256-twTJomoatFxhj2Tzyebln7iS0MBI5NMDHBnpa5+b1j0=",
+   "pom": "sha256-or1LtWhYpcDjrPRb3bFu/VDFyTYCzwZdXNrHX5vlkkM="
   },
   "io/ktor#ktor-events-jvm/3.4.3": {
    "jar": "sha256-DwShuDgBMaFOlwW/HcvJ3yMvEkFTP8W40avYMHR93KQ=",
@@ -1589,10 +1620,10 @@
    "module": "sha256-r/Qp2SSQvt7j6gk5FBO0IO7qPfAeUtPzhUF9SxmCwO0=",
    "pom": "sha256-8NKgRA+lMlSezEMyekrdLu3tUUsUzWJQzY7WX2nTrnk="
   },
-  "io/ktor#ktor-events-jvm/3.6.1": {
-   "jar": "sha256-l1nQ453LhoJHnFMDYlGAuQuc/5TXClyveAgboz940VQ=",
-   "module": "sha256-/26Q6hPJBjaktCNVJX/QkEzC7ZMWrdHqiFmMMb9iamM=",
-   "pom": "sha256-ULrD0ME5tj2AGi7CZvUEmjO6DlYaVRUnIktB9OTPuDc="
+  "io/ktor#ktor-events-jvm/3.6.2": {
+   "jar": "sha256-q1ONwdd1V5CYu6Rhbp0T0TGvWC3VDT+8qgEatLxNaBU=",
+   "module": "sha256-eM50rrKSskPwWN7W1DAPndyeVD0nOBkLLkCTci6gcQQ=",
+   "pom": "sha256-3ImlfBHDV/Ht6/uW0m+zAniyHTasDl51KnKMYamU2Ao="
   },
   "io/ktor#ktor-events/3.4.3": {
    "module": "sha256-iFOMVNRUJlYsI/dtPg0Xh5dQu2dJla0gERa4UrAIhdU=",
@@ -1603,10 +1634,10 @@
    "module": "sha256-6tOLuZiwqO/X8aNt1xeF6Quo7Rz30sNcEVEuOcggoSA=",
    "pom": "sha256-2pmoEJEbbVQ3qd84B9t/hpbXserTkJtQMZgOfzcPwc0="
   },
-  "io/ktor#ktor-events/3.6.1": {
+  "io/ktor#ktor-events/3.6.2": {
    "jar": "sha256-y2t/GV/ZyDsXJxL7E2i7me5gHCM66+/7nt8XK2oQKkA=",
-   "module": "sha256-WG8T2/27U6R1mLUKxL2DDX5ET1NXwHbGYBEoYRiGhr0=",
-   "pom": "sha256-wBlg5WcaYRFRHoV+ckbUxwrLEP+qFl3eSy1UUTmVpag="
+   "module": "sha256-3kKWNxh7Or3krJKK61Nu3qhaPDRDL2M2My4TKZjsLzQ=",
+   "pom": "sha256-KTzj6IK9Ubcq24uQQwVCd1wqfgRf7MX0EZt/+i9jRnc="
   },
   "io/ktor#ktor-http-cio-jvm/3.4.3": {
    "jar": "sha256-8ElYQSa29Nouk9fUMzYpYxLiqI1dUmPx0dJPG41m/zo=",
@@ -1618,10 +1649,10 @@
    "module": "sha256-ZBrgsYjxZJnJQh29JCJd5mrTK8XZUPqrhXvRVAe+/Hc=",
    "pom": "sha256-YW25swlvmctXkOl2CtTWZX2YkFJxYM38yx6sgrXEWy4="
   },
-  "io/ktor#ktor-http-cio-jvm/3.6.1": {
-   "jar": "sha256-zvLE9pOT7qOTe/Pe7KRiKgSJUbdvOPaZ6h1wbvX107c=",
-   "module": "sha256-seRdtpYrNvtf8TwOzCed/LNAX8f5DwxqxiRfc5Fhw6M=",
-   "pom": "sha256-y39hU9G48iN1OUlxntxofbw/iTufCf4cGCGB8OdaMsQ="
+  "io/ktor#ktor-http-cio-jvm/3.6.2": {
+   "jar": "sha256-rg4neqvdhFczmxdCKLii7mYA/OAzGSnuSQ2iGjqBzVo=",
+   "module": "sha256-abaaVKuigfkz1dxHbewel23MPjLbm4tNKIXd+L90Egc=",
+   "pom": "sha256-2PjFM3ionAevh8yfwfDsfnC4w2fKfT0ap9NbMKYoEr8="
   },
   "io/ktor#ktor-http-cio/3.4.3": {
    "module": "sha256-bJGF/f35izzYbLpwez4NoUr7ihTePe20hccafwPMyuU=",
@@ -1632,10 +1663,10 @@
    "module": "sha256-y0fGq7js7y6z8gZNmFYHOQjMfBO38fSYFGBV16c8ZOo=",
    "pom": "sha256-TGV4ALzCILP0I5LOhY599dqSRfbuoADHJnqExHR/8Ww="
   },
-  "io/ktor#ktor-http-cio/3.6.1": {
+  "io/ktor#ktor-http-cio/3.6.2": {
    "jar": "sha256-7Ee9uaYQiijB2WXmtlanV8vZUzY2N5NnfRYh7oXyNiU=",
-   "module": "sha256-KEnU3OnUn55dwaKMIp4rkjKOa3hR9JIERNt6KXA3McY=",
-   "pom": "sha256-EG7qoqp7OOlJNKS9D8qI/uTr5TjoH9D/y5s6OjnEQcs="
+   "module": "sha256-BD2zfbHTyqUVrYd7dMEbXqKcVyxcfLVs2UZxrY1pWx8=",
+   "pom": "sha256-hSA8isS7CyxFni+Vxd6b8C3fF479OCzdqd18SXoBcl4="
   },
   "io/ktor#ktor-http-jvm/3.4.3": {
    "jar": "sha256-sxNMLGxJvMl0ekJCeNByPtuiSiU7NkUOq8x/pWLirak=",
@@ -1647,10 +1678,10 @@
    "module": "sha256-hYeosEhOMMa8BbQp62GFxrkh2kuYcQBNYWlWKQ7OdTA=",
    "pom": "sha256-yK2wycb4uDVjxQm96F8OVTvpwpkWR5wN69LxtTs7pQs="
   },
-  "io/ktor#ktor-http-jvm/3.6.1": {
-   "jar": "sha256-d7zS+SvpwibCQ0vNoEyV7cXUB/w9Gzd0pkAbjZW39nE=",
-   "module": "sha256-X+Pni671qrqYU7PjSpY6hPEo71nyQxaPcv5/MSIRsqs=",
-   "pom": "sha256-sxEJFutFiFR6hyHAO58LusmbZ8jCQOnaLAG9NM4McK8="
+  "io/ktor#ktor-http-jvm/3.6.2": {
+   "jar": "sha256-qitryZnbFiHm7NHrOjxsAxjnw+VZ336X1krID5op+bA=",
+   "module": "sha256-GdtPa/jXBBTfOaI538GWiTzf3bTymvJorzyV4fZTXZg=",
+   "pom": "sha256-GMYey90RDaXHLhItkaHdh0ul9Dgb57KmkcwGJIPAATU="
   },
   "io/ktor#ktor-http/3.4.3": {
    "module": "sha256-N0VSChyPVCRmCovRJ34JlqH/Ehp1aVJmqR7PEti5/iM=",
@@ -1661,10 +1692,10 @@
    "module": "sha256-ldziJMBreLbVjtrzSfxJAaTiQnVmueg/S0LbcaF5cf8=",
    "pom": "sha256-wV6O4Ahi4Nc3M30pMFMCRw+ZyQC5EvxtpmLeF/Hi6yk="
   },
-  "io/ktor#ktor-http/3.6.1": {
+  "io/ktor#ktor-http/3.6.2": {
    "jar": "sha256-3IzYSwpZLvYJwJzWUjUWxMbSxqbySVTMKkHt0Xjd4Dc=",
-   "module": "sha256-VIXVjYM4qTU1rS2SZIOBqtb9cJz8Cplk8Ar4NoRqOw0=",
-   "pom": "sha256-I3zFrz1HGm4i7p7IHeIB+HTfa1OmlFGMDKix/gQoZ+I="
+   "module": "sha256-YcTnGus28ot9qTZKQgFOdKuvDEIiPQhKcyL9ZDpqYu4=",
+   "pom": "sha256-f//B6dMwj0L1oMOWc5t4n6zdwFWqf3V6+Op+17Ut5Tg="
   },
   "io/ktor#ktor-io-jvm/3.4.3": {
    "jar": "sha256-RdpGKS4cKwWAxIfrp2fX28tQRg3y1uiTf0PoddkrRN8=",
@@ -1676,10 +1707,10 @@
    "module": "sha256-TWHr+VLuthUAxMEuEqXyKMWM6z0cD3q/OjHFBk24aMg=",
    "pom": "sha256-Wz6P+zwhuyomzLbIexbjDKEeiGgA4kM9IhDVU5MS13U="
   },
-  "io/ktor#ktor-io-jvm/3.6.1": {
-   "jar": "sha256-lJNNlrN8OPF919+q+cUM2cAlW+pa5g/UzSR2g4vVJdg=",
-   "module": "sha256-NUUy4xM4TA98YFpRHMrbeq8zmz/J3322eCjNDzlUtU0=",
-   "pom": "sha256-jI7UFuxFMDepXtizJLi0TXJoxkWv61jN4elulqPa8NY="
+  "io/ktor#ktor-io-jvm/3.6.2": {
+   "jar": "sha256-BBvjPtKavm/acpp5wd5YDXgmPfTVuND4uGlRkWefKJ4=",
+   "module": "sha256-zCfgAzHp7XKgvz4ovLv92HLK3Iz+JXiulliX54Uwveo=",
+   "pom": "sha256-Stj3j6imvcMvw31tvuZowz8+XNtJ8y4j4dL5h305SrY="
   },
   "io/ktor#ktor-io/3.4.3": {
    "module": "sha256-//2lHn3hMeIpcl+0IVMSi++p5rkRNAmxD4gZ0ehhdi0=",
@@ -1690,10 +1721,10 @@
    "module": "sha256-DtHquU0NkqvbxIW6IkDuiN55VFivPIEjH4otHuiBLsk=",
    "pom": "sha256-QZTAodMp5NT4/TATas1s1ese8Qt8aUrdYq27a667zAU="
   },
-  "io/ktor#ktor-io/3.6.1": {
-   "jar": "sha256-tZh0dDMyb8Ztzbusy3MJgU61ruqaTDGUEatkU8niEvg=",
-   "module": "sha256-fvTgF+GcK/8X2svOaVWd4llq5whO/9yUadiNMK81wlU=",
-   "pom": "sha256-SUfmkzVkbocH3Rctu/D7Lix/DkaEZBSAHKLBt2n8Pxo="
+  "io/ktor#ktor-io/3.6.2": {
+   "jar": "sha256-CdZsYwB9BeGnV+r/J1otcBpBCwPGXqqplkFhV/vLOuY=",
+   "module": "sha256-tnUw7xYT/ZBIadgxYt8V4AKwAgL6s8NmNO2JsWSSo5I=",
+   "pom": "sha256-UizdlMoqHfDS9MRy1a0MIHGXKRF4CjCoEL8Axvi11Ew="
   },
   "io/ktor#ktor-network-jvm/3.4.3": {
    "jar": "sha256-pro+Kta7OKI7CPCO3DLjpgBArZUsbDqeCIctXZbdi0U=",
@@ -1705,10 +1736,10 @@
    "module": "sha256-5+lnPIRuOAZm8eHBb+DnI9gda01BBILka+ksCqx3E/I=",
    "pom": "sha256-nvyfr3K7WXnKVSoBEbvr3pOzZfHo1yMMdrCZm1VI+aQ="
   },
-  "io/ktor#ktor-network-jvm/3.6.1": {
-   "jar": "sha256-PRyNugfi2JOQFf24Q24tKPPHRl5Xirk4+f9ny6Wk9TU=",
-   "module": "sha256-ViF/3b4JaVnvvbZz4jcUqGFp3sM3CSwu/bWFkIUGzlY=",
-   "pom": "sha256-7PFpD+gqAy99nnm/LGoEvkIQwMO8ik9ijbr7NvPWs14="
+  "io/ktor#ktor-network-jvm/3.6.2": {
+   "jar": "sha256-mnbkHtPRwjnLddP34/uOeCDAIuUSOu3qalOmfHuEO34=",
+   "module": "sha256-3CtR6P1dHfAv6OLQk71glhZJWUBmNOhXee+axEr9/JQ=",
+   "pom": "sha256-kq4qdJGAtJxulGHiQTkeA3o9ajVkh030SXnTMbsWov0="
   },
   "io/ktor#ktor-network-tls/3.6.0": {
    "jar": "sha256-cu3Fh6DlhtyA9w2ipr9P4EGV9O4PgClpMF4quKQHVsk=",
@@ -1724,19 +1755,19 @@
    "module": "sha256-1Hbx5Zd4/TNYSRc9sy2QJ+qvOJPoXNsNh/WwYF3hJpo=",
    "pom": "sha256-7CfyNTYgzsYkszhtYS9YHdP0yZ3p0jC9tsbolNz8+pY="
   },
-  "io/ktor#ktor-network/3.6.1": {
-   "module": "sha256-3E0BEsdRgZ+om1nDzywoudVhblWaLan5HYGH8kW/k9k=",
-   "pom": "sha256-58GHPyLKl+08C9FDZ0VocVfaKSq/aKVF3gj96dFFiCc="
+  "io/ktor#ktor-network/3.6.2": {
+   "module": "sha256-E54z6yv4Y7phvH3em4DvQm0cIeiCgUrxlTBoLI0OTaY=",
+   "pom": "sha256-BTGlxPrJmY4bbPXbjBXsnQDjSPHhUxacPnMLojWoQ3Y="
   },
-  "io/ktor#ktor-openapi-schema-jvm/3.6.1": {
-   "jar": "sha256-bVQxmLBFTb5tbWcfLGpcQaS703fXPhcBit06Ba5FA38=",
-   "module": "sha256-KnWv1gmquMh+j+cJ9WnPewI1aTAcZgoDzaoC86n8IF0=",
-   "pom": "sha256-XQQQKIPto1iQDLdHgmLWef6Yw+gQtDcNPE99xldpFf4="
+  "io/ktor#ktor-openapi-schema-jvm/3.6.2": {
+   "jar": "sha256-jFalJXisygXEZg+rNmTHYSmcaW3WWhwp4TMaKKUjJJE=",
+   "module": "sha256-/EXbKr5ZhUyVKf/0gQOkQxwtSDd+3d8OZy4P2hRmHXc=",
+   "pom": "sha256-Tb0fp40VctWW1Mo+8kUK3sZvWshGWo/Ewmv8LmUyE4s="
   },
-  "io/ktor#ktor-openapi-schema/3.6.1": {
+  "io/ktor#ktor-openapi-schema/3.6.2": {
    "jar": "sha256-kYLiVX9sHy3Y2Y3rdG/Ba1rJOEqWexkJZkI2nU/pKCc=",
-   "module": "sha256-zNxyQV5jOa0O1ylwvvNAu1YgB6QdLR6PHRjzvdZcTTA=",
-   "pom": "sha256-M+Eg6zx7afw7Q7dmqVeD4EfF6DBWNaRMU4RFGoI9acs="
+   "module": "sha256-4CLMQfu1yHAAKj2UnuargBNWrKykTRZrVZ3zqv+7B7w=",
+   "pom": "sha256-X27Ne1Wv6wUofY90y+6nvt4OpkiH7fnyHsYrvjCayIk="
   },
   "io/ktor#ktor-serialization-jvm/3.4.3": {
    "jar": "sha256-WH37qUYnL2W0El/QpoJCxC2E3jn/wrguN7q/N+QtaRk=",
@@ -1748,48 +1779,48 @@
    "module": "sha256-G2L1VqjjrwAlYauPo3GBOf6HuqU+t94yPWShJWBjMe8=",
    "pom": "sha256-J6YoU9d4/MAtM+zmHhKzfNuwrqZZZ7IPZSpHTKD9gMs="
   },
-  "io/ktor#ktor-serialization-jvm/3.6.1": {
-   "jar": "sha256-xFPqXFNFbBCwzKTIZHcZCIUELP2SxoWWvTbjSDLaTlc=",
-   "module": "sha256-Kd6mfgB+FOwIi33tKXxc1T3pEJ36O+qAZDCbanHVvrw=",
-   "pom": "sha256-yKgEu4gOdHKuYZRkBDnL7t3Ya+ckWH+awvU/tUtkbu4="
+  "io/ktor#ktor-serialization-jvm/3.6.2": {
+   "jar": "sha256-uxZc2j/Wak/KJu++gYBvLP91sg+DpkX3hbKa/IKO/QU=",
+   "module": "sha256-1mZdQBWHjWmECii/k0DL5xqpwnnpAZEk/zFMhWwYSgo=",
+   "pom": "sha256-fX9aZLPTGvtoBBJ9Uq8uGhdN1L2RrrbfxEnXYZvGrDQ="
   },
   "io/ktor#ktor-serialization-kotlinx-json-jvm/3.4.3": {
    "jar": "sha256-MoonKE5M3A0VVCFrfkrPhZ/jsM/UIcwgdcQ8E+PHYSc=",
    "module": "sha256-MdS+vO4zLw0wYFg5TSRmeyJ/TIqR2+8JCL1yFUsyUME=",
    "pom": "sha256-kPf60Llek/bdfZjmul/GPUdf4SXY1hK7toJ5/vBqaoE="
   },
-  "io/ktor#ktor-serialization-kotlinx-json-jvm/3.6.1": {
-   "jar": "sha256-c+Jwllm/gObipNTsxSCPTYrPjc2MFCZnaL8lXq11sjM=",
-   "module": "sha256-h0F8Ud6pMgPZYDjpLgkDYwROXGo3E8KbWrBQFaKHKOU=",
-   "pom": "sha256-QlIShF1qZC7bX/JDfIDRTlPwhmAl2U01CPPgcgyHp7o="
+  "io/ktor#ktor-serialization-kotlinx-json-jvm/3.6.2": {
+   "jar": "sha256-WNANZ2mObwed0hKWfwTS0NmS70iE3tS1aKzhzdCVU40=",
+   "module": "sha256-X/0TBcYFwPZhMWL8R3tgQYR56bGMO4wRhKsTkyz4T2w=",
+   "pom": "sha256-0oIQqwSqgFUEYdrwhIpZ+MLqknaTQcz1vJS1//V07Bs="
   },
   "io/ktor#ktor-serialization-kotlinx-json/3.4.3": {
    "module": "sha256-Xqf6YGi9FiHHZD2ol3LT8yp6262XbVjEF9kZMFFV/3k=",
    "pom": "sha256-LsmwRLkeBitK8sMaEGnV619KanUo/JihjcU/u6wvWc8="
   },
-  "io/ktor#ktor-serialization-kotlinx-json/3.6.1": {
+  "io/ktor#ktor-serialization-kotlinx-json/3.6.2": {
    "jar": "sha256-3JdvaEhMDh7VkOrEWyEQJFSVyYVQSZB6w0F7qaZ62WA=",
-   "module": "sha256-vhUbL9zgtm4qD/0lbALoygQptdhmGNyLOy/6V6kW6Fg=",
-   "pom": "sha256-3PpdcXfDeJHh0sZ6zIb/sw78EXQLl0493tQ/gDrAYX0="
+   "module": "sha256-FZsCbVBiihiYCc8j1ngAu0fnay4Z5702BrVVT01AaRk=",
+   "pom": "sha256-sxgxh4aMcnwpjXRP5SyXBf/qtKn9x9sJFVPAo2KZR0M="
   },
   "io/ktor#ktor-serialization-kotlinx-jvm/3.4.3": {
    "jar": "sha256-ofFrLcd4EpTbX0zKqM6Xr5QwUbXzwG7fYbr7ftGKmzE=",
    "module": "sha256-dqXUFXviiYYZgXlxQWrCi76gNEEkQCOKkthhxm+6RWQ=",
    "pom": "sha256-4MYuxs0qofFW3fSkagT6PSWNHLslNJOxf65ingatqP4="
   },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.6.1": {
-   "jar": "sha256-ahY/rTkLpLyT7P3itXBwgGX5BP4q0k3UN4QzXgZBi0Q=",
-   "module": "sha256-zkmKR29fR9renY/AUzuw6giopQvZlGdfh/jqtaojJ0U=",
-   "pom": "sha256-QUoI0sA+l2qibG/+J3IMEJJR1OKDEcYtamDgrekexn0="
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.6.2": {
+   "jar": "sha256-0jmEyKXvs1ce0reD9z9g86/Mz+oCdNUyXuaBiH0b3Yo=",
+   "module": "sha256-aIJMylZj4gppLU3y5uOWK9eBHYl1Fs8OcNdkBtpc0TE=",
+   "pom": "sha256-UuY+ZDGll+NFQtcuhGwsZcBj+ENBRxIceEsnOxGBano="
   },
   "io/ktor#ktor-serialization-kotlinx/3.4.3": {
    "module": "sha256-fDOe4//LBDkZfupS10VHibKG1ZF4YSmKSku29KREqho=",
    "pom": "sha256-JCJ5T8Q0kE78K13kB9X6EADvW7phQM3jMDtIxQ5skqY="
   },
-  "io/ktor#ktor-serialization-kotlinx/3.6.1": {
+  "io/ktor#ktor-serialization-kotlinx/3.6.2": {
    "jar": "sha256-6Q1eAayWVhAv6BHjkyXz3ghA+mAvLWbdTQUdS+iaCPY=",
-   "module": "sha256-rOyqewu1//SvNpSAihBNtbsj0URG7H9W5AQ22IOcNe4=",
-   "pom": "sha256-FU4S4W53RXvshy/bzcLvvkH39p2OlnNNWoZCJkBK4HI="
+   "module": "sha256-SQgE1nf6gkZJmk3uB9Tn+Rh2bR+3PqTcOBQ9wK6dElg=",
+   "pom": "sha256-4Lo57qPvnZGdTEajceYa3i7XeM11/NfovODKFj8VmLw="
   },
   "io/ktor#ktor-serialization/3.4.3": {
    "module": "sha256-T+4wl1yw6S4NYqMkioF0sfB7uI62DF1laKNRJedWCPs=",
@@ -1800,10 +1831,10 @@
    "module": "sha256-1Q3ElMVhGi6yG6Fgm0vo0S1V7ZNO03yrVzgtrHnNbNU=",
    "pom": "sha256-LI/AnyrwxtIBa6Q99o7Ziz6kXIz16tl3AU6UWib2jRo="
   },
-  "io/ktor#ktor-serialization/3.6.1": {
+  "io/ktor#ktor-serialization/3.6.2": {
    "jar": "sha256-/SrvFQlzPKSOhMeVPMdy52gWhCiVyTc6ctQqzPbBDlY=",
-   "module": "sha256-VDRe67xtgG7IBsOV1uihbx9eK2rB7i362Cqedspi7pw=",
-   "pom": "sha256-llIILv4MKrLBt1boghVMiPSPI/3aCHc+1B+s44S4fPc="
+   "module": "sha256-+av4brjelBHuDpHibE3s1JL1psU6U63kof83tJSA0K4=",
+   "pom": "sha256-0DvHVU3hhgtVFBqYQbBf1aLRYW3ViB+ipcYxr4Ay4Vw="
   },
   "io/ktor#ktor-server-content-negotiation-jvm/3.4.3": {
    "jar": "sha256-oEuI4lcu/C5+85bZ3kpDzwdeBt6iXhk7mS4SR4tCHBw=",
@@ -1851,10 +1882,10 @@
    "module": "sha256-tNwrJ0u2nGKpDheD73eAszSl9Krk2lZ4JXEEu5RBRjI=",
    "pom": "sha256-q9G0oUeyntgtc0pnjTwI1nItLWYLRLDphKzKBTqjB04="
   },
-  "io/ktor#ktor-sse-jvm/3.6.1": {
-   "jar": "sha256-Nl9U2VcIHeOnxNF5N6ns4nrYzDFArjWl6BWeoBlQhEU=",
-   "module": "sha256-/0/cLgJ10Jt6ZUj1mCtSl3M5jFd0gpmpf7dWP/WEDmA=",
-   "pom": "sha256-VAzmqYysfCDt+LDO7I9gq+Iv2vU+H5iyy80mphxf6qU="
+  "io/ktor#ktor-sse-jvm/3.6.2": {
+   "jar": "sha256-ztHgjqqqyhqm/An1dcgQJQRGBPA4RI0RBd5HgCPy7eY=",
+   "module": "sha256-A6ikJMLnf6w+BnQhIqGk1kkrArYEcoQ2TuQ8getNc6M=",
+   "pom": "sha256-edwOtdxDiX77J1nDd9KL+FkxId4kCkgKR7ORoVjYLi0="
   },
   "io/ktor#ktor-sse/3.4.3": {
    "module": "sha256-44dTyTiU/6SGb2ftjhDjd9xwCdJPdsJ3aIsu6dEsTMs=",
@@ -1865,10 +1896,10 @@
    "module": "sha256-IcuEW/fqYobV54d/EC3x3YXAt/cxDf8zoZoWHiyoACU=",
    "pom": "sha256-i2KFpV7Cj07Tat90i0+3iuXf6MN+deMAIh3r8epraFg="
   },
-  "io/ktor#ktor-sse/3.6.1": {
+  "io/ktor#ktor-sse/3.6.2": {
    "jar": "sha256-H0g43bfVfoS905E69LQGJ2Yqvbyi+6iSG4Z/GmLQv10=",
-   "module": "sha256-xuajgMdVuM+689Wbm/gA312N9Y/6P4lPGI2WU4aVJtA=",
-   "pom": "sha256-U1YkrPy3MQ0t5xtNHrxzxXXUhlLFJVQqrNc6AMBkM2E="
+   "module": "sha256-LFqrbgRF5U/+/lD0F/jeTOJwIMuZxGHSfWl8v1WuYsU=",
+   "pom": "sha256-jJ/H5DMUaTi3O4kKHEHGSSdvYSzrK9muZwW0V070k8k="
   },
   "io/ktor#ktor-utils-jvm/3.4.3": {
    "jar": "sha256-5Iuc5Rhw9BDHq1wEDI5tAmlIJ+v9/ForhPCGrQSbtWE=",
@@ -1880,10 +1911,10 @@
    "module": "sha256-YP9L30fCBWwqToc27R7ANIxkuXumpOnIrUQpSQjLgzA=",
    "pom": "sha256-OSLeZ0akYniPo+3Pc5LxPCXcXBg3dy3/iGnP0QIUsGc="
   },
-  "io/ktor#ktor-utils-jvm/3.6.1": {
-   "jar": "sha256-DfIo9NE0+s1JIYpaMJ+yChb/U3WdvN9ScUtxKVcr6vw=",
-   "module": "sha256-1IfxQnmntHVDf1rwm78P3JuRfCS0npK3MUbr4bOYcL4=",
-   "pom": "sha256-6onk7/P6rk2D5H1NPwuQl/mzQ5jUJS0tK2OcRG6O2wo="
+  "io/ktor#ktor-utils-jvm/3.6.2": {
+   "jar": "sha256-OVj2TBX7tC/om50cxEl7xthMHACrbk7tdcePMIxPTWQ=",
+   "module": "sha256-BP27tSFjSCNdDJbqjVY8V7xsd7SLgueIdM/fGrlu/E0=",
+   "pom": "sha256-+el7Twj12OpqN/yV9M4SLX/kIH0LvbWoBoTBVI6hG6A="
   },
   "io/ktor#ktor-utils/3.4.3": {
    "module": "sha256-NRoL9TGXRIj0tH82hNfiMJK4+epGwWDw7TCl89NQgQE=",
@@ -1894,10 +1925,10 @@
    "module": "sha256-EY4KzWPWL1+osrE8OKog/4gLzMP50Let7Sv0kH0uv/o=",
    "pom": "sha256-wmHKMgGpnz00tP7o2hOT38tPMs91CIx0Qh4T6v/YVEk="
   },
-  "io/ktor#ktor-utils/3.6.1": {
+  "io/ktor#ktor-utils/3.6.2": {
    "jar": "sha256-WsqTKocrc1tK83rPx0t5kyynO5Ic72YXrSgAHa77c6U=",
-   "module": "sha256-HiTEbG7XCJL2wsUDKWGAWWqalGc8FExHV8wl5M3UqKA=",
-   "pom": "sha256-Y34x9KBJlmcEscgqS/fSXrrGBlLc8OPbp630Xc0muWY="
+   "module": "sha256-BHniTNCnqvoJRs0N+NZOzcWcCwqEd0+rIYWd7WtmUn4=",
+   "pom": "sha256-TOioB0UBQtV7e92BLv9hoG9Av4N8GjaDgGGESUj1sA0="
   },
   "io/ktor#ktor-websocket-serialization-jvm/3.4.3": {
    "jar": "sha256-2ZmnuQs9mtLvDRF8Ss5isQvXrBNFzRxqdoCkP/++DtA=",
@@ -1909,10 +1940,10 @@
    "module": "sha256-JoBIiQWG93S6ApI5Pe2WsjrJ5EOVOfA+s11PDwCOgDw=",
    "pom": "sha256-anGj61IRVOPs5J+aIuWu8CeMUJAJeaJBL4C/MQxMC7Y="
   },
-  "io/ktor#ktor-websocket-serialization-jvm/3.6.1": {
-   "jar": "sha256-2N0y7XIM1vlA7133Sp8IGkLGxTfmsKN2K8efaHMNho4=",
-   "module": "sha256-b6KrMpDy7AP/w28R0nKLyG7Uc9tlHAxtu51EHjIbmMM=",
-   "pom": "sha256-s7mSp/jvTZqBzx2fNUD8oRFNQVuFXqo4t3xIRCQnolM="
+  "io/ktor#ktor-websocket-serialization-jvm/3.6.2": {
+   "jar": "sha256-kqUmt+m5p+GsvIU5+Eo7bWlQU2VGWZE3P8tSEllrbTY=",
+   "module": "sha256-PGys/l0XwRkl7hVq1eiTKEJkiXeYBJ2782lBPPQ9bhw=",
+   "pom": "sha256-qRxxSG7nMIjmXxa7CFPtksDz6XRa6uJvDHvM1QAOxJQ="
   },
   "io/ktor#ktor-websocket-serialization/3.4.3": {
    "module": "sha256-13WjyEC6DDt9WOtQZ33kG0OtZbBsrVlBAhF+XlxRXZc=",
@@ -1923,10 +1954,10 @@
    "module": "sha256-VKQ0Y/aVGDQFq/ylHpwguyEgD0kKk3RZXL1otfb9sbA=",
    "pom": "sha256-BY6NVt9XTcdkN77o1/xfATLbw5dY5P4pfwbMdfyL3Os="
   },
-  "io/ktor#ktor-websocket-serialization/3.6.1": {
+  "io/ktor#ktor-websocket-serialization/3.6.2": {
    "jar": "sha256-t0VVWddBP5wLMIiSCfgkQBokNNj1zF6grTiLSFQ7dTs=",
-   "module": "sha256-L/nQV/rmL/72WIU1ZwqJ2CQ7Mb+WImTyIat/A9iVNDw=",
-   "pom": "sha256-TqKcg9YTXSSRhOnryUySJ/b9iHMNFVvsxWbLF71pZsI="
+   "module": "sha256-xqqAFhn/ES7WvWpUQ15b9n/+T2PCfx2cJoEIz3TSICI=",
+   "pom": "sha256-PgvlsgJhzz40FZAWjt4eK1Y1vss2mBvsErgBKoftnNs="
   },
   "io/ktor#ktor-websockets-jvm/3.4.3": {
    "jar": "sha256-7S+/uB0wKc8FpirHttRbOKhzoC+O5gsErmU0btUpnuQ=",
@@ -1938,10 +1969,10 @@
    "module": "sha256-hkYQGw/Oz5WcXp4uHL0ogsikmkrEOhCZgCnoY99hn9U=",
    "pom": "sha256-YYl04z1dlRNz1AGMymJajtrs7NIzZ8sG+5eRz+N75oM="
   },
-  "io/ktor#ktor-websockets-jvm/3.6.1": {
-   "jar": "sha256-WKO4h9PyIL/PHmQFOGQJ28jszFBy/5ux51xwz2OI+y0=",
-   "module": "sha256-GI6muRSIwG6sCxVYR1kRa+feCoKKwDKCGM9mIADUXBA=",
-   "pom": "sha256-2vSIzh2NWYl8KsS2SV5tBlsiFJgMclw08ir+nBXoR/I="
+  "io/ktor#ktor-websockets-jvm/3.6.2": {
+   "jar": "sha256-Ofu8h7SVlbLb8GHr/ixCZX3/oJWNJDqB+H56fwwhCH8=",
+   "module": "sha256-AOKBnuLXWT4P9CibNkJ5nJbxKC9h/ALmmNbmGt592UA=",
+   "pom": "sha256-Rmp82CPYL1xoMh7jYK1656r6uiHvVhXfub+h1UzrM5A="
   },
   "io/ktor#ktor-websockets/3.4.3": {
    "module": "sha256-xTwREBNT5YY31k9EevyRPGVUHbgDOeB+q7PeWiGD8BI=",
@@ -1952,10 +1983,10 @@
    "module": "sha256-zVTcgJ+EeXS6m8ywmEjIHvcdA8n+tjaa6XTAnX0uKxE=",
    "pom": "sha256-R7xJ3MHXpqJZTlSSstvvQplgpkS2rnI3fFQVRB5ASuI="
   },
-  "io/ktor#ktor-websockets/3.6.1": {
+  "io/ktor#ktor-websockets/3.6.2": {
    "jar": "sha256-5jkUCw2w0A0n9kN/6LQ4dDAztCTkOhqb5h+RZDyfEtA=",
-   "module": "sha256-PQE3bjJLXSj527HVkm4AiwIhKg1Uxo/DKSqjUCAsNoo=",
-   "pom": "sha256-zn0+95yKc76QMol2q5jZAPFa4fPdbqHskE0WZIPeqek="
+   "module": "sha256-6CJFjKA59JxJphRhCrBLnwMjRbuiru5t4v5Q8I1/tVk=",
+   "pom": "sha256-b6eTaNzG598O5FEPsTCw7lVOoTXvu3WAHNIL8MexORY="
   },
   "io/modelcontextprotocol#kotlin-sdk-core-jvm/0.13.0": {
    "jar": "sha256-hT1iH4gmbDHtIcN0OvzVSR3dKjS5tabAixixpuoSXls=",
@@ -2332,6 +2363,7 @@
    "pom": "sha256-4mWv9FITQAC70uwBu7o2wHx5bra3N2qvPx2PE37Nx30="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-common/2.9.6": {
+   "jar": "sha256-shoUn+KMzMfs43tVCY0QAnq6PS4Nsx0S083JB97SNoo=",
    "module": "sha256-gF5FIbAzeYEISMesMUzzyVT8jS3zSlsJEcRW1Djc2iY=",
    "pom": "sha256-0yUq74s29h2gYJD4T+URQCGCA0Tq0dZAw3NXohkYVBk="
   },
@@ -2361,6 +2393,7 @@
    "pom": "sha256-2M1cgGUsEyWGUoVIXrFMXP8rjZ0dtScNql6uqSAbNMY="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.9.6": {
+   "jar": "sha256-rbdbK4nWjzONlCC4sk3ZulNohypPxw4yKCwvoPGToPw=",
    "module": "sha256-gAMMZAio8gsZVXh+GmE8tp8Fh26vW5GF++FZSAwPZyE=",
    "pom": "sha256-OFjDsK0gsHhobakHitFk7MbF5Y8wlvLS5vpmznPHg98="
   },
@@ -2380,6 +2413,7 @@
    "pom": "sha256-W8l3XQ4M96qyhq9yzz8mSNT9r2Ql4lL9ZX7XwTj6Tas="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.9.6": {
+   "jar": "sha256-ndWDtwkTbgqv5g4bkCSb9jvIDNe6bgZBznShqzYTxk8=",
    "module": "sha256-LSN78RA5ccVpZ6GVMbwI8QBuSZOoQxmpL04V+w+Qyhs=",
    "pom": "sha256-8ju8dgqLqe3xr4gbY7h84LcUMFl8DhLtXq9YJ2DTjnw="
   },
@@ -2443,6 +2477,7 @@
    "pom": "sha256-io19cOazZ3NAVEq050HqQxzmK36zvyxipoLeyT+6mgc="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.6": {
+   "jar": "sha256-dCOTmMsfIKgROze5PTCfH1dJShT3DWV4ZI6LsIP4D10=",
    "module": "sha256-rQ264j3Z3KujqV0dCCwb+0xASxe7kySQ9ASayTgl3E8=",
    "pom": "sha256-hC0AC7vnoGloZw6B/tCSr3gLhtbjCLaqGo+QwjsrZ2w="
   },
@@ -2457,6 +2492,7 @@
    "pom": "sha256-2QO0fD7FLFouc+O1qruMFdBu9Op2v6TtSWDPF4zhEac="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.6": {
+   "jar": "sha256-ns0rxhNl+0+j9vKEq6khSNv9PRrKOGYq1UvOysKrVUY=",
    "module": "sha256-JMv8NlN1knXknL9Wl748L+fEpqHByk+CWAWk82EbYJU=",
    "pom": "sha256-oJpT4rFQ+ZKfyN33sZ0qhl1K8TRGnYFx5aiFhEA/zsM="
   },
@@ -2554,18 +2590,18 @@
    "module": "sha256-EDr/lxeZ5f39CnwbfP+nh14AeCiVbZI4jY2klAunJpg=",
    "pom": "sha256-arVn4TxkQp/Nf640T5m8TIEAVEAwkHWe1afQLloJu9c="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.13.0-rc01": {
-   "jar": "sha256-X/IO8hXPW5sPzgM3ZRNW6ttS1ADJV6sezx4H0gFs9eg=",
-   "module": "sha256-q7D+DxD3dip1vA0bsJz5bsPMnAOe08tT755gXMxTvSE=",
-   "pom": "sha256-2gRC8thZWcEDS4jUnA4puOd145PrO9wwnfm4wJ8N51w="
+  "org/jetbrains/compose#compose-gradle-plugin/1.13.0": {
+   "jar": "sha256-+UmoIiC+XvylxZHh7sUUo5kkbusFJv+RZButlmVz93Y=",
+   "module": "sha256-2LcBlfhLOFD00Cgs5qhZGRhX9eY+CjUbQR4Ttsf4vFM=",
+   "pom": "sha256-JE5U7nggq4sgMjmV5IZlX0P9ek2QmUe9UBTI9zsvQa4="
   },
   "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.10.0": {
    "jar": "sha256-xJox16AUlF1BzaY8zpfbvbn+FOPScaTKfalmhKliDTY=",
    "module": "sha256-eoAK9PgqA9hgqpGo/7A7tqcK+1drO5hViYDYrS2PhZ0=",
    "pom": "sha256-L5XgUVmwXnU3x6doAaena/TqatKAlSc1KXtSWvAGtfc="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.13.0-rc01": {
-   "pom": "sha256-Orb1iQWc+sXJCxHCEjjRX/ZdEug6q0DqoUDpUGmkYEw="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.13.0": {
+   "pom": "sha256-Rl8tNRSYNnc8Rrs10YGG373oDJWY5ThXlXon+UesqYk="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.10.2": {
    "jar": "sha256-QcAiDdvFXLiX/rDVgWt0j5wRFiFx8SdDwEtQ0NhNtig=",
@@ -2577,10 +2613,10 @@
    "module": "sha256-RcYWgKu7S0Pjeu6AGADn+McNYQVsbhHNOAZhSiMEHmQ=",
    "pom": "sha256-z3Gjr4mGYDoAyTVLm3Ql8zAfGfm4Q2C4xPsQCQ4NXW8="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation-core-desktop/1.13.0": {
    "jar": "sha256-WBNzTVlr/0NM4tQ1Cv7TCHDXCKQj6YceC/Y+SEkeQ0Q=",
-   "module": "sha256-ATSUJIYzc0Dym3foAWyB7UYpidTm9+SsvwygLD9a1NE=",
-   "pom": "sha256-e5J4dOVea2kNawlV84j4dHJA3BiruEHVGPx0xR244VM="
+   "module": "sha256-0eX8JtGT+8LgnKWOfMk8t7tihBZKxVXyh5akHPT3/zc=",
+   "pom": "sha256-x94Zh2QE9NVL7eP0IwFbJo3Gw7nVBrTatFR17vNBd5s="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.8.2": {
    "module": "sha256-qxOVOtDhVv+Au9EXooS4EVYN46LMXQKvjWGDKM5xbIg=",
@@ -2598,10 +2634,10 @@
    "module": "sha256-PNhXR4ESEdkz69mwnAZ47QoTdEJUTUWXfH+0y7xpYeg=",
    "pom": "sha256-WZd8s6w6nSmzcDTmf7HB0OpggME41inpqaQ3XzlBvio="
   },
-  "org/jetbrains/compose/animation#animation-core/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation-core/1.13.0": {
    "jar": "sha256-8VfDdquxgMbIZLaFf1cA1Dig+ZZTV1tiSqE/beZlJbU=",
-   "module": "sha256-Yll8Ow05qNekIIuHe1SeidHLFReFgyv8FlbbeNy0g2U=",
-   "pom": "sha256-Po6cmnfCIGzddLFeKr/VNOxOim8Z6Ex6JzuWfq+/5DI="
+   "module": "sha256-CxZptXzKwyfSn8/TM0SMnzByP1SfzR0c2DjpPIvNVVI=",
+   "pom": "sha256-HVak8crDhXbienrZ+rWr9A7ow8p0r/LJj028ytIOnKs="
   },
   "org/jetbrains/compose/animation#animation-core/1.8.2": {
    "module": "sha256-tRGby7/TKMDcD8yKRynXk6g3vz4naSP1bRCtvifGSMk=",
@@ -2621,10 +2657,10 @@
    "module": "sha256-Xspxyb3gALsU4gUE5VfMPUzoVZdEpiowMTTdCyImKsU=",
    "pom": "sha256-1cmnfoKnK6vZ+nAcHGdj76d5LFvxdIo2QCT9r8ooOXo="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation-desktop/1.13.0": {
    "jar": "sha256-Uo9iZwrCRM1zZ3vHvEmbGFpsT+ZzWMS0DlzgaZqUwqA=",
-   "module": "sha256-zGtgg+FDK2SOPQugGN/ARraaWzKkPnLEKwGHTI0Sjgw=",
-   "pom": "sha256-qK7oLUwcaAk9CAHsNVPZOpJmtxaoc8/fAaG4aOg+YUA="
+   "module": "sha256-wTk7M21GXDZmiIXtvNyaEXU1UVSw9Vv8TrWEs/2PhFU=",
+   "pom": "sha256-l3HV6OgfCr0ylPjlU44jD8doDsr4mNzY/CaKPf4Ynow="
   },
   "org/jetbrains/compose/animation#animation-desktop/1.8.2": {
    "module": "sha256-vPH6Ul9Vl5pujum2UCMjOhSnfrY/4byJQwiTZTJm2I0=",
@@ -2642,10 +2678,10 @@
    "module": "sha256-hddIC1HSPOPPHTVqZMIzXWdXZxVOXvlsfzLq+o8OsIs=",
    "pom": "sha256-d50b/Qi0HKFp+g7M4fRQthYgM7eAZ0vlgRfhgBxRqz0="
   },
-  "org/jetbrains/compose/animation#animation/1.13.0-rc01": {
+  "org/jetbrains/compose/animation#animation/1.13.0": {
    "jar": "sha256-+mYKVtUE6MmapREj7rzJsajSMKNv+6jEn0YwKGMKf7M=",
-   "module": "sha256-0oR8PHOtPT7tAw0cSfTdtVcntGKEl/CaAAhsCM2pU9A=",
-   "pom": "sha256-sFo+Ch6xnM7Z8Q6hIvJ+Kfk2P/YoJF7bni7L5pWUUrY="
+   "module": "sha256-lH6tE6AQl1uI7nFeuQbBXc2R7Yyj7Lszg8coFc47Lf4=",
+   "pom": "sha256-EweLcE1qnLU/uIt9W91Um4Qy9QqOMuIhIVc6ZjVlGtg="
   },
   "org/jetbrains/compose/animation#animation/1.8.2": {
    "module": "sha256-7RvWvOaffnnQdwZqUo1qKbH89/lh8CxTR5HrMl+BRmE=",
@@ -2674,44 +2710,44 @@
    "module": "sha256-wg/4XvLT1WWTJUY5RD+AXD3gGygz4nsWcZ35SwQzUXU=",
    "pom": "sha256-B2F/aMr/i7Q5yzuD48EjjBSquPUmHsTDv7bPCE4Khzg="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/components#components-resources-desktop/1.13.0": {
    "jar": "sha256-UCUEE7kd0Tk9lWLkV4xmwIv3gC1Uu4Fb3FvwJ0qbY54=",
-   "module": "sha256-oJrN9iDPVtdmCyZQE7E4iAM/1cVn7L9bJ8u6/CBhjDM=",
-   "pom": "sha256-oBTQUGA6uxg/C4u+zIyxLheIL83NM48mjxBziJghbl8="
+   "module": "sha256-OWhv4GqoIuYfypk/knrmIIJ0t79a+xTWk9jsHMnOnLM=",
+   "pom": "sha256-+1BS8LGgfn61/0Kbz0Bf+4anNE8OwKNQqegf0uvn7Yw="
   },
   "org/jetbrains/compose/components#components-resources/1.11.1": {
    "module": "sha256-FY0UPT9BXVsn8nHRP4waqwbfl3ZeCTfyMO8H3Z1L8zo=",
    "pom": "sha256-cSuuPBIodvYHy1kelwhZtLfoCscNiahBgimEPY7fv/c="
   },
-  "org/jetbrains/compose/components#components-resources/1.13.0-rc01": {
+  "org/jetbrains/compose/components#components-resources/1.13.0": {
    "jar": "sha256-Y8d3aZ3ChlYlgCSuPSbgLfWr2R+MATyMZldke5EZRSU=",
-   "module": "sha256-0CclJqDT+NjkTZjOX3C/LOynA1/iyQvQB/3Kgfjjh+s=",
-   "pom": "sha256-WJTlfpAC8LRU3tWCUXnFOhsZ0WGdu8ps6iHliv2KqAc="
+   "module": "sha256-k7a8kgGKebvnFD4vRM0ANcrKfAvZk+eSVm0tTeEvwuM=",
+   "pom": "sha256-Y9NULFi5SkUpUXFMO3NHoDI3FkS3mMBkS0mUm3w9kmA="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.1": {
    "pom": "sha256-H9Q2XorYZZKgFLJ/TF0JdLiY5dVwjf2tFwon3D74u2A="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.13.0-rc01": {
-   "pom": "sha256-KWfsi2+Y+66dUBiXPlS8QDeE6EmWwcJA2pYn3zgAtcc="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.13.0": {
+   "pom": "sha256-QJl5CKWjl3RMgnLb8b4VPIWO5cQqrzGiXk1m+W0mVhw="
   },
   "org/jetbrains/compose/desktop#desktop-jvm/1.11.1": {
    "jar": "sha256-nz0iHhrM1sfGSsKg18gFNTe8f0lZLETXK3ZkNN/OdEA=",
    "module": "sha256-L1zMciy73iVgOeMSEsAm9zGL5IU9/MnF3U4fwtxgOMU=",
    "pom": "sha256-lfOCogMYZh6K4DpAdHjqUKaRYI0nQtOnEPxqeR7O1yk="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.13.0-rc01": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.13.0": {
    "jar": "sha256-zPdNYNbUirfYnsoozyh67MQF6dU2vsh3x25BY3maT1A=",
-   "module": "sha256-7liKB+NTwj99auM44NEt25ZftXftIQmOinCFqTHm0lM=",
-   "pom": "sha256-r22yv1Op/ODFhD4RBKBHQnZ46Uo6lsSTq5AERhyzfnM="
+   "module": "sha256-1O8K7CRcYzxKJ26EF58wDdrgVeIwO6zE/mh6wHemmAg=",
+   "pom": "sha256-OwRMBCH5QJZNc8wLgh8aly/Kw4CgNm9GncWN5L8s+/0="
   },
   "org/jetbrains/compose/desktop#desktop/1.11.1": {
    "module": "sha256-91Hc17faBt+lcbSQJQ5+johwxpmegVieo4OjjrWb300=",
    "pom": "sha256-DTBaW5mD5ygF1YrGVHuDn4SkwIbC5cN2JvBQgz0rwD8="
   },
-  "org/jetbrains/compose/desktop#desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/desktop#desktop/1.13.0": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-ssdteb9YQCsmrCjyKkcqoXXJhHJSs1dK4zter1RIHDU=",
-   "pom": "sha256-w676z9NStgH9nbopvBPHU01CjS0DEQMQoFr0AhTHOHw="
+   "module": "sha256-H5N/6QwR+AIdKiEfYEIyvNRsK8ohEJBd1Kp5nWQX3HU=",
+   "pom": "sha256-3PrVQdPAq+5vz+/kMZ6Rr56Ex5sSGkXMH8hSt46LwlE="
   },
   "org/jetbrains/compose/foundation#foundation-desktop/1.10.2": {
    "jar": "sha256-Opt7+ucvGpKoEj0ykLt9f2HZLlzeh3r1Nzw+XCys6ys=",
@@ -2723,10 +2759,10 @@
    "module": "sha256-MYn6H3Eb30h5ewnt7DbxxEYDG21s/HiULXJY3wFH7bI=",
    "pom": "sha256-OkA9BQm/hR0p7LqSdJW1wmn+sQCYXBcfdjWF7uIAtWk="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation-desktop/1.13.0": {
    "jar": "sha256-eULRLnFd36xgHfLplK3e+ViRVmXNL+s2zMAHQpfgHDg=",
-   "module": "sha256-Uf6MQrr2v7nQgb0+Ta7M/YGTiji9NyjBn/6avV61yUo=",
-   "pom": "sha256-IBJKsn9sOikV9Jc9fqWS3zPwDSgtw3WqEc6nmZtUlTY="
+   "module": "sha256-vgO82eEG/OTCiZ+263MorgvY+b6VB+gYrXwji9KV9Xc=",
+   "pom": "sha256-Ty1jK6D6FK6U3IjPREvS0wcLkrPwzhDlPcJRq2flodY="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.10.2": {
    "jar": "sha256-jY4ABiqDoUdAn0L5F5g5TDwiHSKHeVPv99CoF2e10Pw=",
@@ -2738,10 +2774,10 @@
    "module": "sha256-0o6VTq2HvE4cIg0Tm8FJVUHBjdEWbK9U7cj+Au/OeVk=",
    "pom": "sha256-eQO2y+HHwzMm1B+6pWm5G60IKPCTeQNArkzQERkqhe0="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.13.0": {
    "jar": "sha256-Q9pJuVILG6S29LYI4v9o4t3f7uhyH6HEly9EihKo/Es=",
-   "module": "sha256-0AVCYIlnGx/HXZ3k/oesi7Vz0li3YoxYgJ7aMXDtNx8=",
-   "pom": "sha256-qpm5ZQxUKHxeU/5NyC8WMkHxbTIz35fug/2lNYhgWVQ="
+   "module": "sha256-aI89lscWCRTWnHvj3jsdKrARnRO/xRwDECBztgKky4w=",
+   "pom": "sha256-U7ws90tjRSwh1FW9X+Jy7pwNLGdeDwfujgGfqPJ74LI="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.9.1": {
    "module": "sha256-FU1HM5lj37fwIQFaFKC/ko49n4QLNINuByTwtWgUmGE=",
@@ -2755,10 +2791,10 @@
    "module": "sha256-QuPM5CdYs9tRHynzfhhoD0wsPKbY/Zr/Pbar2Z7BJQk=",
    "pom": "sha256-1EJsKsBwAIzN/MPV/NGtBbC9xMu9+ysFRVWDnQHV9Kc="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation-layout/1.13.0": {
    "jar": "sha256-nQwcDtSqpIo/H53B0UzJ2QaAYGrXyEMLtQ0IJZTV7fY=",
-   "module": "sha256-0OHr9bpoRVdeIwJ3PzLz0NAfCWW+TPEpiVwk6Bk/Zuc=",
-   "pom": "sha256-qlloT46pnvC3LlgYjYqT+qUNS+zjSnPmVwe7vWkP5XU="
+   "module": "sha256-eaD7PAg1Rqy6g2fzv7gVuKDseHsDm6sEjqcnoYHXhgs=",
+   "pom": "sha256-l6f1eQRNQP3meKA10WDsPIC8GFOW5+bcoN+MqgyOxp0="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.9.1": {
    "module": "sha256-5I4B2ii6BVQk8sorcbbU5Ez9k8Dx70iTqlvZH6A1lHE=",
@@ -2772,85 +2808,85 @@
    "module": "sha256-6/fS6fGq7hC1sUyJpTPIB/Di9YJl5mZlD3cq4eEM7JM=",
    "pom": "sha256-M7AOmYx1WEw3v5OSfg45iXySV2LBNVoDl3T6+4Ly7dA="
   },
-  "org/jetbrains/compose/foundation#foundation/1.13.0-rc01": {
+  "org/jetbrains/compose/foundation#foundation/1.13.0": {
    "jar": "sha256-qPutbNMvngwyrE++Yv/mRT8KbokbobUeDlzjKdmb3SA=",
-   "module": "sha256-gv4Hx+dQKsKOLYKAwDEwtUtR+7Ff0qNcYHd40glnKSw=",
-   "pom": "sha256-xNgM8B108V92DYVEadtjn0yp6QNEPak5haPP3E4pDIg="
+   "module": "sha256-K1AQ+dFMvsdGmhKWCBqIoYPLDwoQeqoUQxiG4zqmTJc=",
+   "pom": "sha256-q+9atWiab+uU0xIowpJdUrXPMpVRgdW7zQ81Gb00NpI="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-agent/1.3.0-rc01": {
-   "jar": "sha256-4cqAMppdGzrloWYqoRsx6UrjSIjxLQu92e6gZU7U+Y0=",
-   "module": "sha256-Lll/DXhI9gShTFRKK2iIZ9UNweHfHUbbm72bO5ZSALY=",
-   "pom": "sha256-DP2qAMMlVS3y/Ox0vOb16p82t3YFLuMY4CXGpM5aEDc="
+  "org/jetbrains/compose/hot-reload#hot-reload-agent/1.3.0": {
+   "jar": "sha256-0qtw5To9l50nuWFfdS4CRgzScTURbsXhmcz5EkllDao=",
+   "module": "sha256-lJt+0RaIy46MdpwNVJ0tp7aYvv7UrSHZ8n9nYB8DTEs=",
+   "pom": "sha256-BDZewU40Jz6rxNLvL55GdJPN08AzEJT5qe7eA890k3o="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-analysis/1.3.0-rc01": {
-   "jar": "sha256-3MRbWAF4FXvMgi5YsiSps40q0+GqgoBw1AQfjNPM49Q=",
-   "module": "sha256-OVOhIQMl+xyV9kbNxDb9hDJbOh2wRri/wg/Eg5j8DKI=",
-   "pom": "sha256-Pl3fC93tLjuQES/RL1gi9N+IRK9z+YyB79hoI0wDSNs="
+  "org/jetbrains/compose/hot-reload#hot-reload-analysis/1.3.0": {
+   "jar": "sha256-dRR7df+eNZhyR1LZaUIKQZ5oAVCTaiDbcFucdt8AY8c=",
+   "module": "sha256-Ln9EOs1csAKyqVL8jv95C3ZqraVSei+HoEAOEphvLgU=",
+   "pom": "sha256-DjCiWeCRQSFq2CCP7jZ7+de/PVIHM7LdDJ21Tvy9ofg="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.3.0-rc01": {
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.3.0": {
    "jar": "sha256-9QbjmAxn+HbJUUvgIJW8rTvv969P3tu/WXlD2G3wcPM=",
-   "module": "sha256-DSSfIIsAINYcQyMYd3yegsaXlvLUvWAh6WiS9RaDsjY=",
-   "pom": "sha256-6ARSAu/Q/8EQreb5pgs+jpmS4dqRK/IVacL5auFU3AQ="
+   "module": "sha256-YZlDIiB89xOxXSlNDae6wDKS1BRpArjp0Y4DqN4FLDA=",
+   "pom": "sha256-WnKHWgJYzOhYlGXO1JP4cwxxZ3Py9eJYyJ+xV148Iv4="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.3.0-rc01": {
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.3.0": {
    "jar": "sha256-pegeEYe6ut0xH5a8FJtMNqK013MTrA5+kTybmRR3wOk=",
-   "module": "sha256-micsUCwzQBePN7MuhUXNisu5ExvUACr/4Qs5yQKPwZc=",
-   "pom": "sha256-GT4dfaN2xPp7BvffnmEuy64G74UCcoOw8NT8ppAIKc4="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-core/1.3.0-rc01": {
-   "jar": "sha256-UnVbTawuRXEjdvsqEFqPuehAmolauxGygLdQBKtWGcU=",
-   "module": "sha256-F9xhgoVxXMg4azHdenMDh+dvfh+U1LS/DaYa6ohAHCU=",
-   "pom": "sha256-X1NCwZ0jToLsRqnBQnzolq2kQ3ZSUofgGAiQC+PgQ24="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.3.0-rc01": {
-   "jar": "sha256-mxV2mDfuH5hSjWwqCbrdHZNtawBef7tkTH5gk9JgAgg=",
-   "module": "sha256-wvoemPDFneBBxPviDU6MYDc4VdItCalPNLbHFYajPvk=",
-   "pom": "sha256-vcGQUzFLzVa0aElXBUG0IylIhmuQsjen5DsqXLElMKQ="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-devtools/1.3.0-rc01": {
-   "jar": "sha256-uOuITUZl6SPep5PRVfLBtd9KHMl6ia+puKlWwXO66N0=",
-   "module": "sha256-5I4QzJNRTMDDNbxvylViIulSKJo6uQhQgqCDaVHhSmE=",
-   "pom": "sha256-epEVXTEn0hDQeI9ZjIp4JVIsSCr//m1FTaBELynwvbA="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.3.0-rc01": {
-   "jar": "sha256-GgNX4ju1aNgux5vY4RgGYev8qvkeLHvzL3gQ+zzMfsE=",
-   "module": "sha256-5Hc5OBWQZ6GQv8AOeoq5DrTSpNJU6XZ7jiAxldbPoLk=",
-   "pom": "sha256-fCmem/2ilpvtj8cwliLScTTEC9ZrWmMb4WcTrEnv6RE="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.3.0-rc01": {
-   "jar": "sha256-zfL2GKsg0tN1uA8aetOy20dg+wljLJooVxlp/TGpn9U=",
-   "module": "sha256-UHCFTGdITwoXZxFTHJrBFM16LRMFegbb30QFGFUNuk4=",
-   "pom": "sha256-IGVHfoRlBBjAll+bzLGUxqoIjN61fR2a6oQdlQFZTIc="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.3.0-rc01": {
-   "jar": "sha256-BUPOEoQvo6Hy0RdsSnAkaXNxIxBxFz7yDSOS9pvTR3o=",
-   "module": "sha256-UJplJ3lG+Ew2/6Z6GTyTo9QC+LFZ0ub/OBSZE0KMC5k=",
-   "pom": "sha256-UIlAjp8364Ji3LqH73RpiaRTwwI0woJ2DjZQyfBQcPM="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.3.0-rc01": {
+   "module": "sha256-x5zIPDdBGCAGeoWxKql/iBFliyQfDrfGBJ3cRTjwUDw=",
+   "pom": "sha256-US42hEp2KwVwUOMDfDlQabHgSX3xs16Mx8Qx42N2reo="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-core/1.3.0": {
+   "jar": "sha256-ba9c1cMwhGyh/jslxSEjdPvCdnnKduSoaKk31nYH6+A=",
+   "module": "sha256-Z4Tk6xGzNP61hXJRddbDCNSXcr8V2JxcH7LF/Gji4Xk=",
+   "pom": "sha256-cAVg8n31xm9DCKaT2SW+9kie2hVuE9fA5J+0qc5GFmc="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.3.0": {
+   "jar": "sha256-Fl3DzmrTb1CFWcoAOGk0cBmYK8PQkC8RuYL1GQAoBjY=",
+   "module": "sha256-0NXaGM8ewMvGIpkpdcALvhKZJAJpK14g6B442+5Z9Zk=",
+   "pom": "sha256-gQz3ah04uaQKNrXJXnnH6s2P6qHiPXDTgT8IRbiGaxU="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools/1.3.0": {
+   "jar": "sha256-ELc3jHM+uQb5UDQAKxxJJ+tshGkuV0c6IgQ0V0lMVEM=",
+   "module": "sha256-1gm5hGE3JnpOK44PTd/oY4ync33HuqAUxWMoaiSQT6E=",
+   "pom": "sha256-xWgWJFoz+aXT9ChKPVZJTaFezk/skhPyfOqvXEeTrgE="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.3.0": {
+   "jar": "sha256-q7GD3IrCbWV2vcTA5ljvPTOwnIYZCfoHsO9Ri32kVhE=",
+   "module": "sha256-k8WwqgCLOnff6Nlp1Ihqq1MJKEjMCS/r7C58d8NyB+Q=",
+   "pom": "sha256-6XRmpEpUa1DbiH1toTnfbtbnNhnAaB5l0FTWj6jLq2g="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.3.0": {
+   "jar": "sha256-sTPEDnZ4kw13B8NMjgbgcZIMDvd0+cCMUiCGXEK05xs=",
+   "module": "sha256-mMWempthFU8rMp1xD0xUnnWRMn5e4bZEj9aqoVg1ZZs=",
+   "pom": "sha256-QJ/XCFaDMTOJvvQN4iio8RKh+023acAF0d9eOMwGVJo="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.3.0": {
+   "jar": "sha256-tq5kiRk6NBtnLRVuU+pqm5xDs/QXZMwiTpkqXf7SH2k=",
+   "module": "sha256-KwtmWCY85/0LdIX3uEsZ+AHUg6yFMt5B4tqSZGSBsWs=",
+   "pom": "sha256-jVyBA8vxi1A1x0Os+JaMvcKEyLEdcPT2cBS7X1ebG4k="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.3.0": {
    "jar": "sha256-VZULFPN7q8+qofWwGuOnuSICaK5Qdz3C6yYGp5NFx8g=",
-   "module": "sha256-iIQhdZwQvib+lRZUUoFvu8hSvLKTNVZuG99bE3lTSq0=",
-   "pom": "sha256-Wx7sal/WbY7L73P4JYxRB33G5BbDt02G6EV0DqYL+k0="
+   "module": "sha256-HX9JYKWpmMi5D0NUp5wwvSvD6izGV6nR2P1dzQWtX18=",
+   "pom": "sha256-4SBuM3Tg/X9qKOuswfRfhdOJucM92jPbPu5wYd2Tbls="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.3.0-rc01": {
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.3.0": {
    "jar": "sha256-EbyT08rBkVwpgax6pBAFkrW9DqAD26CxRHh7ykirStY=",
-   "module": "sha256-n+96I4eOLatO13lIrDUBYNfPtrRiLO1I282Jrmi3BII=",
-   "pom": "sha256-0vz3WIxRWN0ftpNLt1KclNSlepUYhFfEwBh4EKYy3HU="
+   "module": "sha256-KX4Ip5i4Cd5omLxodJLVTiIDVkix8p/hfpPDqyPAi7I=",
+   "pom": "sha256-s6wefFp/yH497QwP3IAwqZ6HIkdZPt57sdPEHXV/xeQ="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.3.0-rc01": {
-   "jar": "sha256-8QvJYnpZLFAXSUvEY7D1S8X39FFkgX5MtYY69G9xp7w=",
-   "module": "sha256-zo+c9S96lVierG1wHGCVL8+89ZFrzrRMyVV/RFVJ5Vc=",
-   "pom": "sha256-80z1SFKXS2RuIPCIagACJcFkW1Q43EdL20Yf5jz1b1w="
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.3.0": {
+   "jar": "sha256-qV9ES1jYNeSaviBqJfMp91Lrs8pW0EEfbROEpDh7Hxg=",
+   "module": "sha256-lL5K59fk9nNdHOA0dSt/u4LCWWyG8lA82F0sDJ5yVU8=",
+   "pom": "sha256-kC8JmBIhX4yCHstsMPHHEDVYR6HPbSxl12Noq2VT/9A="
   },
   "org/jetbrains/compose/material#material-desktop/1.11.1": {
    "jar": "sha256-/NiBITYov1Cx4niSXbiS9VLCO9Y7x+25m5aHkMngl/g=",
    "module": "sha256-eP9qdfrxc7Vef3T7jy78/lUf/yqcARZd4d7jXtkuPNw=",
    "pom": "sha256-FHmRJK0j4aKzEb8bcDUhns561uU2w89JMnwMmc11fYk="
   },
-  "org/jetbrains/compose/material#material-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material-desktop/1.13.0": {
    "jar": "sha256-K3oRhdxDwJwlQ4xjYgGr/Ug93Urhz/bsgcUcFI9R98A=",
-   "module": "sha256-lUPinTeepv7/AgguAbckB6fWQa9DrqRXmf6n6BCFsKs=",
-   "pom": "sha256-q/0rcju4Lz0vc9iNUyXE0BMiH5L+vDhthSo367dj234="
+   "module": "sha256-hGgPH3XQi2++99UfTHH4I6fW1/xR1d4v3gM1YhipCzo=",
+   "pom": "sha256-nslCgTwfmaFpHmbmh+VrcitBFbezU5iPyD4fyGK21H4="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.5.12": {
    "jar": "sha256-7jqTNDei3XlJ4NnFcTh8wpdtYaen9ZhJDblUVu2P8B8=",
@@ -2876,10 +2912,10 @@
    "module": "sha256-VIlnE1bPlsJY+xLEmuYL33TtHYW3CxLpv+1ASkVLKhA=",
    "pom": "sha256-9B1CZZeqEaa2HiYVkhzylupzSobj1mQnKTuAGzWMOZs="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material-ripple-desktop/1.13.0": {
    "jar": "sha256-OR3c0OjEkcvtprzgBCOpZYOBjN498PmIQFwDfFW4SnQ=",
-   "module": "sha256-dzcbbpTIQC3lzZMkdTiWi63/bqTYZ9wq1ZkablUWW9Y=",
-   "pom": "sha256-KjWKIWusZtUN9y/SJX1xhPfzgAdinCirv0fxh9ow0aQ="
+   "module": "sha256-f8aTxDcQaRoI6ZiOfV+H+Kv4e6O9r9iXCKAL8LJQmBM=",
+   "pom": "sha256-cheLHbhaV4x9Wv6lUF1b9vzUlcO6ycNVSaV6nR9r5Fs="
   },
   "org/jetbrains/compose/material#material-ripple-desktop/1.5.12": {
    "jar": "sha256-alADYML/sY6CmLKPuRJwoFyyQ8X1CUf1dOZc+Nk9Jok=",
@@ -2894,10 +2930,10 @@
    "module": "sha256-4cXp8ji+k3PPrs17nYPvvpU/zFzheZYrr6PyIAWJIlg=",
    "pom": "sha256-8S2WkwTwAJJVQoC6ah+0rpuZ9LAa5FjpI12aIEXXrJc="
   },
-  "org/jetbrains/compose/material#material-ripple/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material-ripple/1.13.0": {
    "jar": "sha256-biWeD1DgiJpYnxIHrl/a8cY2x5Faj5dMRIOQLLz/mPU=",
-   "module": "sha256-YQkBr4H9x7GiKpEQNTQfASWGWO121Eiu+xPSrzaqxq8=",
-   "pom": "sha256-sNmTDy/yU3W//I3+rJ4FHhKJJrN3e5B+bdQUGSfzIvA="
+   "module": "sha256-ol9cxqN9MLGttZCnouopuUgM+qpuVUe2Z2lha4BuH8Y=",
+   "pom": "sha256-70sjp0dZBK+c8fxk2hWaYXFCk27jzfVvTU+TuZSO3dQ="
   },
   "org/jetbrains/compose/material#material-ripple/1.5.12": {
    "jar": "sha256-Y5HHORvwp+3X+QTKYiejB1F8csO7/KkuAANJ3RQhgQ8=",
@@ -2912,15 +2948,15 @@
    "module": "sha256-zRVOaYXpFUjuCLjIQBdJk3lFDotRHstXL1n4rMJASeQ=",
    "pom": "sha256-L9p0J+ElR+kEUII0E6WGjo3SMSvmROY6pjPtojWn8WI="
   },
-  "org/jetbrains/compose/material#material/1.13.0-rc01": {
+  "org/jetbrains/compose/material#material/1.13.0": {
    "jar": "sha256-y7nqDmry/e5bomNRVyz1DsZSfm+ceP1JOgq2s2R1Zmw=",
-   "module": "sha256-UufLNoPWSMXtXInkjG0KizLucoQ9dVaeVugnb0EDX8M=",
-   "pom": "sha256-kcv0Q8RAkkk846K2APcZp3F9CVtdHWTu1rp0Ea2ZcbQ="
+   "module": "sha256-pbbqH61zJt3nmDJTWKbAgEpJYQIW1EGFW/9644Ob5Tg=",
+   "pom": "sha256-p/9tgofvh2eAjY1Dd3UPhn5GV90HiKt3AmzENHdWcbo="
   },
-  "org/jetbrains/compose/material3#material3-desktop/1.13.0-rc01": {
-   "jar": "sha256-otrRULyjWrJts2UK+yVyiK8zt0ElnJ3VHqyjZHAAQYQ=",
-   "module": "sha256-rPAdPTGIY7BeFbcLXKkWpZGI0uIrGplkb5Zn1Gu8yBw=",
-   "pom": "sha256-iHyqB13jJi+trWl7YPFpdX+X8fFPa1BtaBbfEjhCwO4="
+  "org/jetbrains/compose/material3#material3-desktop/1.13.0": {
+   "jar": "sha256-mgx3VsXdnoPyBiKH8l+gRZ0VEYgz0huMugqGjzl+P8A=",
+   "module": "sha256-VNpKpNqRSn+XfhU6lcGJXWuJKGSxTweZ1LOd8i490BI=",
+   "pom": "sha256-0I4XMrx63gQFpnqaZCPSa693rCoVDeaeE2g9hj6C2hg="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.5.12": {
    "jar": "sha256-YT5NtlCh397WcQq1SzMWYdrcMjhM3lVkHCGrSJJGKn0=",
@@ -2932,38 +2968,30 @@
    "module": "sha256-8k6gvUIXSQX9Mq+I84qKTRXYBlQ8qxiyT/5mnxjnWY0=",
    "pom": "sha256-2uS4gKerRfs4sPOijcOSbbWiOdGxfn6i5xY3+WMLtUw="
   },
-  "org/jetbrains/compose/material3#material3-ripple-desktop/1.13.0-rc01": {
-   "jar": "sha256-zge+QZs/662RtInR2pKYIfCX/0jn6E1sn2kjYBRuPb0=",
-   "module": "sha256-JOQFZUaPcKuoIhVblxWwa2RCKgz9oM7Qy7hiat73ddM=",
-   "pom": "sha256-aQR+tQPQlN8ojHCFrMUta7T9G+IBAeeR423k5e3p2PY="
+  "org/jetbrains/compose/material3#material3-ripple-desktop/1.13.0": {
+   "jar": "sha256-39GvnFqKDJTUd1VLOqkcjHbg5mghbWrGSq9HCdTqkrA=",
+   "module": "sha256-MIbqjo7KGwuO1orhq+JYhKhiDVeF7xEAkHkdvqleu34=",
+   "pom": "sha256-7wtic0eIOUcs8HdT31vXaVvTKECN74iMHvBC9KIFF7Q="
   },
-  "org/jetbrains/compose/material3#material3-ripple/1.13.0-rc01": {
-   "jar": "sha256-nVh+ht/5uis+1IFqvS/gmTFYvLnqQ/8M72YGv4Fe5ys=",
-   "module": "sha256-O4myJpilsa9j+cIDmqTn7gO2j1bgD82q4DBrFg0R+Bc=",
-   "pom": "sha256-D4ZvgU8CNv2KEwuxw0VrAFCzHrUGQlOdh9LyVDv/AC0="
+  "org/jetbrains/compose/material3#material3-ripple/1.13.0": {
+   "jar": "sha256-8xHzd01Cko9Ar8Ql0YZMa8MlqBcbIPrYwIwsurYkHPA=",
+   "module": "sha256-HOJ9Z2sB7Hu0FR9217L2ZcEvEcGXidzC9AcpTph4YsY=",
+   "pom": "sha256-7bfDIDyDpwRubDEyDzzAcUSEjVeFVqLNvGe6XSo864o="
   },
-  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.13.0": {
    "jar": "sha256-CxXLmNCNh2xnMWvE+Ku3AwRm9rYxDYbWZ+ai/hThr2c=",
-   "module": "sha256-6M9enjQ8naJTc2d4MpNlf3Ky4iimeUuDUXospowp668=",
-   "pom": "sha256-/b5GvjDqw0y1JGNzCpd8P8Unmk+KhvbzCAFiuW6rG+I="
+   "module": "sha256-sFLe4NpNAmduUj4P6xILVHv3ftQmuZcmIBtZUYgawG4=",
+   "pom": "sha256-DEVoIfWm2lBAsNMC+2URCTI3OiaZR48dzphiJsGAuZQ="
   },
-  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.9.0": {
-   "module": "sha256-Dw2e+OGQcrcTxEoxFvKmjLni3v5CAi5YqgR6OE2iYtA=",
-   "pom": "sha256-sEJTXJeaMudgRf54ZOBGslR8Wx01MbtVMG+vheYJGZc="
-  },
-  "org/jetbrains/compose/material3#material3-window-size-class/1.13.0-rc01": {
+  "org/jetbrains/compose/material3#material3-window-size-class/1.13.0": {
    "jar": "sha256-rTeESZ8x2AYIDVHFJa21gfeXucX8qVhicwsj1xyHJV8=",
-   "module": "sha256-DH+LQd2PgfLQ2xfefnm9J6qst261KW3VnXFwqupuRY0=",
-   "pom": "sha256-T5rVuwrAN3Aa4spXQdK3E0hiszk9EmjbeZjhJzFeCNk="
-  },
-  "org/jetbrains/compose/material3#material3-window-size-class/1.9.0": {
-   "module": "sha256-sN1j2FHQRRRxildclAPMXz+A7qVfnIyX+I+7tlYeaQ8=",
-   "pom": "sha256-gIhqZZEWv/fvkx96bNC3s3SmF9VAPBduA5JG9k536dE="
+   "module": "sha256-vVoxe88YAPLB+zCTe/hRhYfLaTWX8hyabFhspPwS10A=",
+   "pom": "sha256-whV/TfPYepCzH5jIOnS0OWO1VVFd3RJsWtVPy4zU0V4="
   },
-  "org/jetbrains/compose/material3#material3/1.13.0-rc01": {
-   "jar": "sha256-5M34J6nnHw7eSs2O6WEZnBj4rcHog4S9LoaNyDE8PUc=",
-   "module": "sha256-oE7KSIvjOqUMfe/q+PIYj5L/aC50JYnIFZ8LEh3n7us=",
-   "pom": "sha256-vz9qvIxL8K/7CzkI8yDSNnkjm00vr61JU71cEfnkXcY="
+  "org/jetbrains/compose/material3#material3/1.13.0": {
+   "jar": "sha256-48XVSTaJYu3WiWtukbIOwzjVhi96Bj6t0t3J4ngy6dY=",
+   "module": "sha256-AhvImDpuBkLsJSJDhnUbeNzcwQ2JbRjJFKtqTE8dGQ0=",
+   "pom": "sha256-kzNwOPc5n4WTuXb+C2Hhy1RuKgzIq3EMZNS16t8/L8g="
   },
   "org/jetbrains/compose/material3#material3/1.5.12": {
    "jar": "sha256-dVydwSBBwa0MVBZPRnhkSiHIAxdx2gZ+TttR2hezeYU=",
@@ -3023,20 +3051,20 @@
    "module": "sha256-IqGKlVggz4zIxmQPUf2+feRncV6suiXMU4aIPZQrzWo=",
    "pom": "sha256-+B5PSD8GxVjXclg/KNig9bPrpZZw7phPluQOEf7lmOk="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-desktop/1.13.0": {
    "jar": "sha256-s05AUOPmC7EoUdcuyn6MNvFVes0YPedoHLrddPKJwfU=",
-   "module": "sha256-JODgbJRKkC9qdOUsZKlLKD9idNqo9G+3OSdacn8TnpY=",
-   "pom": "sha256-44jhVOdjfV0olTzVRgLPnNxKkxPZmfJ0Ndr+bgjil2A="
+   "module": "sha256-UHU7CVeQDfbz2glll5OYfveJLPrQQCTdgj+u/cHS36I=",
+   "pom": "sha256-e+mKsF0i/M4vXg9h7zBxHZAlBCO2QH760dP1n2+GwHM="
   },
   "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.11.1": {
    "jar": "sha256-dpbBXdI94BQNgVDxEV9Z0qIRMx47qiQ/QYR0R36Ylxw=",
    "module": "sha256-nT3r1HAKUl7E4JspOOwX/mkw+AccE0/FTVqmiOkHB5Q=",
    "pom": "sha256-90MTqloWvsPZAbjYKYHNKgci/dwqxqji5Psne/hTTOI="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.13.0": {
    "jar": "sha256-VYMNpnuyHKZ2ad63XaM3tetZcZj3/EwwldqgvOP6bDo=",
-   "module": "sha256-XRQk22Asw0/fu2OXPuWW1vHYTEcYCUhhYZdqXFLGQ9k=",
-   "pom": "sha256-Ain6ZJOyULWz309OuHDNA6wWVXMcsl323luStEpsJNA="
+   "module": "sha256-1msny/dxg2J6hgOFZ9Hw4NeuRJQlkUb59DVrDEF88C8=",
+   "pom": "sha256-l6QEy6d3w5OkfWNdfX3S9y6DOljfCu3oGoFWlUmH2cU="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.10.0": {
    "module": "sha256-arj+tNQ/o5qZMoaY5NFHk+iu6nCcWmYc4bDfYkkbY+E=",
@@ -3046,10 +3074,14 @@
    "module": "sha256-cG31drzu1+6WQLpyHHWZwitc5Il23mW+vYXFaSfGtaU=",
    "pom": "sha256-oE+rRUIsu/z5rnu8/DT4dIpbIev067rua1NAOQE5TnY="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime-saveable/1.13.0": {
    "jar": "sha256-AQHAWhGbOixJ2e9M4NDcMJBpPtE2DSK7gluKY7lDhgc=",
-   "module": "sha256-/CDilmMjFhSLrnSjNi1M+mN4rDvpjVklRsNea1qLXUk=",
-   "pom": "sha256-UR22JNg7kw96tOsOrkWBSiSS8Cx0gIdYwq/zv/jFoz0="
+   "module": "sha256-ZRopQPG0M6dTv/aYvjOgDKuTCo/Jzm8i3P6JNxsYVqM=",
+   "pom": "sha256-8DFb5iiefgNI3YtZ00EXCiU6O84xolq0W0xPd6Jh40g="
+  },
+  "org/jetbrains/compose/runtime#runtime/1.10.0": {
+   "module": "sha256-rUuFFBnVnyVSfAbHu89H2yersz/xqlbpYjMMivCnIVg=",
+   "pom": "sha256-LERzVxsXPjkG7IQscDH1sdVC9Xqx/pNu1j8hI50vwSI="
   },
   "org/jetbrains/compose/runtime#runtime/1.10.2": {
    "module": "sha256-YVvm9uNuWeiDhCSGqspbi1NTFq+r8ltTi3nlyy74is8=",
@@ -3059,20 +3091,20 @@
    "module": "sha256-K16b4y2ouXH+yhrdU/OfXGb/rKuBCzFfXmJzPe2wEF4=",
    "pom": "sha256-ZiHJEdYlb9Em5YpDnSjnIWnD+XYJ2CGOeUbirgCf+Us="
   },
-  "org/jetbrains/compose/runtime#runtime/1.13.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime/1.13.0": {
    "jar": "sha256-3oSmrBw/JYMX8nMNmlZ98BpGlqavyBCZzgUfBZpaars=",
-   "module": "sha256-zhVQ8k6bkhbBqSEvrU8sV5JdxJZZHHJRTB1J3IR/ZAY=",
-   "pom": "sha256-JqEctjPyet3TA6n4v9MPbFA3CIk5PlgKfl3XrQApSQk="
+   "module": "sha256-KGQ4EjdAzVXh2a4YlYsOXtNq/haOaMcwe0r6EZNVaUk=",
+   "pom": "sha256-bIvgl8Kp76lmWR9DgwbIuPvNttepBVZJKLD1GusUdT8="
   },
   "org/jetbrains/compose/ui#ui-backhandler-desktop/1.11.1": {
    "jar": "sha256-AH+5qD+kBbi/4d2+/vPdkp3qK+QpU+ZRDORvhf9jXjA=",
    "module": "sha256-0QGxD3yuXegOFJdTyNg7lRaSLm79BCJaM5wJvdrEVGk=",
    "pom": "sha256-KopUqbkj11gjfd/ZXm57NxJ2gIYDJOWN0gjlqGGH+5Q="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.13.0": {
    "jar": "sha256-oZ9aSV9j27lQYhOxfYKf9mjqJuFmh7nZnRsNanc1G1U=",
-   "module": "sha256-NlUp/GLfyGw52EulmqG8afwKfxNtBZkeVEavA3+iRxw=",
-   "pom": "sha256-ui9pdZ9/QOAtq5ci9xfUYUUxIyqruQsUzybUDj8WhrE="
+   "module": "sha256-t4QDtUjM6tlPBeWeZTnPgp0jWSMlU9ifJnVbaAEKAkw=",
+   "pom": "sha256-wsOSq5bZMYrEBr4QOAfdlq8bgi2pMGkyIBUsN8QEl64="
   },
   "org/jetbrains/compose/ui#ui-backhandler-desktop/1.9.1": {
    "module": "sha256-B/5T7nWjaQIwmn4TUcls5lDMyFJ0D28QMgevNPR9QV8=",
@@ -3082,10 +3114,10 @@
    "module": "sha256-TDymAUhUKkHYT5IkioExCUqgXOad7SLB4KkL5kIbGt4=",
    "pom": "sha256-ro3VqyhA7HVN3PsFy4H4erLHf/NkFkA+7MWWr1PwDXQ="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-backhandler/1.13.0": {
    "jar": "sha256-zZlrzbjBfIAV6y0GHHQhYAsq+4VDVfL6Rg5QoKhA0OA=",
-   "module": "sha256-thi8cABO3uG+UMyZVioGmBWkrhZvsvP2ZwkYsAFetw4=",
-   "pom": "sha256-SkJwopYq8cGaKtM3Vw4C7bunK/ZhWYMzOKc3+DuPbck="
+   "module": "sha256-98YZV2RUz1RxRSCeBlEpluOy/5MDDJD2IE7PPDfULDE=",
+   "pom": "sha256-ZaL0KKaYPCx1jedDTHlYNVbXNHX/Oi+OoN2TllYsI+s="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.9.1": {
    "module": "sha256-Md+hhs1xs1XLG+eGB//VJW3Mg8/xFaJg6k1pdJIJJYI=",
@@ -3096,39 +3128,39 @@
    "module": "sha256-J26MT45zVFyDgdA1SQcvu7hsO5j0fzqS5N3mO3hwGt4=",
    "pom": "sha256-OBBx4nN56euSbGNATHbtIm+4+CEQ+PJkMANFYkzQwtQ="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-desktop/1.13.0": {
    "jar": "sha256-2Tl2ffiHUCdJjsgJ/IMss3NcjXQcUHS1DE5yXUXqhgU=",
-   "module": "sha256-62adqx8D+UV9fa4nHLzd1UDGrqoVdHmfYglEFVOgBvM=",
-   "pom": "sha256-IAQhk2fFSV8JL73TnPLB+Td4Fo8X9+7eg5dpRZnWXZ0="
+   "module": "sha256-euBtF7CwgtTbFMm4htZYdbc9P7qc1+5Fyv7m8ADJDSE=",
+   "pom": "sha256-5N9hthJBIBaHJeg/od8cVHIZkzujzJdqcN9FILi6aps="
   },
   "org/jetbrains/compose/ui#ui-geometry-desktop/1.11.1": {
    "jar": "sha256-rW1VV1cnCKzuvxqmJsWQDo/OYfBAptXZcbGtylhpq4w=",
    "module": "sha256-nkZ3Rd+KER895SD6pftnlFFEdTCrmbak58QnyEww0ig=",
    "pom": "sha256-4TnWipls4mpydKoJrfPl9yGtjse0gnVzz7N6Bn8rMAs="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.13.0": {
    "jar": "sha256-Lo+r1JZgynKDVnm2InzDJXyyzLTTphHhdJzgDto5krs=",
-   "module": "sha256-gztm+SqR+Vj+ph0w1uDhJ1hmP8yUOyVI7gPbiP1SD3I=",
-   "pom": "sha256-catn0d1xTrAdEmoG2lgj/JZknOpQU3m3gDcTqfgqV/8="
+   "module": "sha256-QpxfAZBgik2ZOD9KCC1cGW4mpnvnhbKgYFXIBYRsLjE=",
+   "pom": "sha256-zIZbvahNF+9BWzZT8eyRdsgpebWDno8bOsMDsmkfTR0="
   },
   "org/jetbrains/compose/ui#ui-geometry/1.11.1": {
    "module": "sha256-8frXRcmYYY5Tgm+iSVfYjhwKFueCs/ctNxYAA78MerQ=",
    "pom": "sha256-uhc2rmi4+mQZMdUpkwXoPRCpzn0cZOWIbUyfou+AJEU="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-geometry/1.13.0": {
    "jar": "sha256-4F9wjhpYkCgWE7StP0ZmLbxstOdzm0evi8IfXqK/3sA=",
-   "module": "sha256-lgY5RYrHHYAmeBycgQlZvy934QBfJrQtaBgXh3Wuef8=",
-   "pom": "sha256-GIu2/Oyofnc5t+FNmodYO6JUZCl1hmr/RmQMSSNmWt8="
+   "module": "sha256-wFxujTTPs+lo59oY6qh9elNEsp8tE9q9bj0CGBfpTZs=",
+   "pom": "sha256-lAwHsmQ9XrUU4WfXyEFFTPcHVYuHBHM3tm4KsWXNyfM="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.11.1": {
    "jar": "sha256-x9diDHjw5kBS8fKN9UqWmzbPSRjnlltWaHWFVWk0blk=",
    "module": "sha256-eMKnTI0R9NfIxAE9ksmqkhML4wYloE7VvyK7UkziRcM=",
    "pom": "sha256-sbg9CWCygnJssIXQPwsmx2CvmcQ1mgeuiIqmAOwZ+8U="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.13.0": {
    "jar": "sha256-8Hc18EB/8cMgsMRwuGpk9zZ7Ptw8G2nk7aXlMTQQK9M=",
-   "module": "sha256-v+6pBl/AFGkVmzPHb9ua2BnP+SsdSyyl1VgYWb7AjJk=",
-   "pom": "sha256-3i8do1fFIbzb2g/DyVHXEa2QwzwDcvncjl7jACZ+zpc="
+   "module": "sha256-FtGq8YBh1ai+dZan5dQUF+uyeRVGqnENSSSrrOPbzSs=",
+   "pom": "sha256-qYzRXmmFJ4OdmUhOpy/1J/sUyX0qDNE2OznTWJe+WvQ="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.9.1": {
    "module": "sha256-tpQ8gMILb9kA87BdGA9sM57hr/lwzCwkBynffqLVrcM=",
@@ -3138,34 +3170,34 @@
    "module": "sha256-26V/jt8uDPbelpKYFQXGi+Tnj+7yhS7c2s/JFfs68Sc=",
    "pom": "sha256-d6XkNSQTllS293GgVBAofQEc7sjnq3roZCcE/Up5L2o="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-graphics/1.13.0": {
    "jar": "sha256-5toGO+SQenMW1QDxDHX6Krzurr9C9dFU6W+SyHxJGew=",
-   "module": "sha256-VrLbrgwjEIHqded7zMYH3nkIVgTiLrSxL2QTGD0pksc=",
-   "pom": "sha256-NmCGxSEm0mIpeBwjFqiuUmid6d2RB1p//iYvm177YR8="
+   "module": "sha256-V4+EwBwEKReP7+mBhhYMIThROnj6sOmX0TnnbKkiEjg=",
+   "pom": "sha256-9z+2vzMyAU2MRjN3n75u9M1sR/WcOJ7QSZI3EBQ7M+0="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.9.1": {
    "module": "sha256-ttJkrI5cSN1PbxPZ/YGQeA8aOG5KEL2Qw7sFVlLUdAE=",
    "pom": "sha256-Fg1bjrRrnNaYMU32OM+sNDC5aC3fm1RAG3kWxjd7z6c="
   },
-  "org/jetbrains/compose/ui#ui-skiko-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-skiko-desktop/1.13.0": {
    "jar": "sha256-rUorDox0y2JQPQFFPFvT0F/Cn4A+vH4kxyNdes8ktvI=",
-   "module": "sha256-q+045S6OdkW6xi3Dcz1K6nXtdnSvGEOEoOVI371jGVU=",
-   "pom": "sha256-gbAaBoBcqzQogTOdG14LiqQ0lBoH938z7oEK2QP9u4Y="
+   "module": "sha256-BXD2dSp6lkc8Db6g3bGBl+UpbptbSX+q2wduQJG6/Ro=",
+   "pom": "sha256-ROyKd68IQvZA6xY9ZSgtO/1JkE0aItQ/npxy/J4iKDg="
   },
-  "org/jetbrains/compose/ui#ui-skiko/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-skiko/1.13.0": {
    "jar": "sha256-sStWnphr3+l1gMO1Z+HdgzNZxU7HokfnynKwF5XRrHU=",
-   "module": "sha256-M1+ZU2PiFKE8CX9LsK1GRUUIC+z4dt0t7X5+KPNNw3U=",
-   "pom": "sha256-i6GvjQq+CQIxqRdwNQrqIyv8akJ1QH48UAc8sv/jsso="
+   "module": "sha256-+pS1bZ+5DkU+EuIL7qELXgYaOr0nzh/YB+MW07QUviM=",
+   "pom": "sha256-UjaThzQ+QD6V4gZHFULjdpDgV2VEW8Rq4CNMIZWlOig="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.11.1": {
    "jar": "sha256-wajOseh1xvG7LmfsqHePwEAn3WGPMaafiGNoy9017uw=",
    "module": "sha256-9scak1ko0uAWzsZveE52qtzUKhnXaKyBrXpFUXSgt1I=",
    "pom": "sha256-hcEWmHvTA0hEYx1kLTP9goNcuZqc7J2bZ94s4wNDQNE="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.13.0-rc01": {
-   "jar": "sha256-Y/qNv/tjX6QyNqBuFjV/aY3sToviumCj4xbc5rSoLb8=",
-   "module": "sha256-tql888TlUSF5bFOGPMUvULeT6kAm4bmOCQ+r/5AluL8=",
-   "pom": "sha256-ob4nufEIWmlvASyvMlDhBv6nlRRapbISQqoLj/g++5s="
+  "org/jetbrains/compose/ui#ui-text-desktop/1.13.0": {
+   "jar": "sha256-855I7AyJa1Ahh774xwfvbIki9jxG0tRwRflPhXVmkxU=",
+   "module": "sha256-BBwegh6Rg4LDkfiSu4FtOXyw8do7GEfN1CguZENprrE=",
+   "pom": "sha256-2QoDLc+55rI5raKj+LHfBJ55cvEB7EfC+2ir86rfmPI="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.9.1": {
    "module": "sha256-g3cBvn0yU8FDn4EYNZMj5dH1oR/2oaIXoERAfl7arxM=",
@@ -3175,10 +3207,10 @@
    "module": "sha256-YymeOu/iaYtpeI/e/NDyz6C41ybk/Uxw0119qvexek0=",
    "pom": "sha256-LoyJ7XELS9uTjWgqHFaY+ubFVMleMoRCAchw1mAEpNQ="
   },
-  "org/jetbrains/compose/ui#ui-text/1.13.0-rc01": {
-   "jar": "sha256-S8HpUbuRKu92cSWCFk3g9qM/yML8z3yzL/SCSplNeZI=",
-   "module": "sha256-Z0UqK0rumGNcSndR6E7Lh8fYgHhR6EEpOjRxyem58NA=",
-   "pom": "sha256-EGNNu7w8+hqvjpSm5S12gnxC9WHjO7bmpilUNepi18s="
+  "org/jetbrains/compose/ui#ui-text/1.13.0": {
+   "jar": "sha256-lchmo/UgcPcBwOFUmqaeWdkF4XvLAO0D6XRgLoIVFZY=",
+   "module": "sha256-CSngygwdRT/7n6UECP+DdoFzgW8MXOadOhD8yFVcfZQ=",
+   "pom": "sha256-hgS4NRpiG25aLPVUDFCltUsS2HCdYQNMDzt1VOqTgtI="
   },
   "org/jetbrains/compose/ui#ui-text/1.9.1": {
    "module": "sha256-lEvw4Xg0uVarRga3jgXG90MxqSVAcnYJ0Qq1cjd6F9k=",
@@ -3189,34 +3221,34 @@
    "module": "sha256-EtH9xNyF1SIYoD3GzD4QHchll8+PW9APQvBYmUqHVXE=",
    "pom": "sha256-tTgw2EyCDGaI3pFSDEL2l3dQ00gqJKLfOQWS86F3/9A="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.13.0": {
    "jar": "sha256-jwGsS+MBqY21xKI5mAHNoPcZyjRNtvM8ZZK+ogGSxU0=",
-   "module": "sha256-xtVzDPVJJINWOgZh22STwcHhR6xlh23SAfDumtTZUrw=",
-   "pom": "sha256-8AyDKFtTaqHa9fA4qcJXwk1cIwsHbsK/N3l2HEh2uIk="
+   "module": "sha256-ASVeLtB5Dn08oXI5nfQZ5Ker2INKxFFOEKz5k4ui534=",
+   "pom": "sha256-rghPWOxNTYHKmWl8XyedoU8V/cLwOMusGWoN3Gi3X2I="
   },
   "org/jetbrains/compose/ui#ui-tooling-preview/1.11.1": {
    "module": "sha256-eI6dM0RECTpSX6AYmyTJak3yVxX5NhV11yxzuVAyttI=",
    "pom": "sha256-n+vWaCE0Zl/E6ucbMa3AtpZcHO6nOaBH1PoovUdi06o="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.13.0": {
    "jar": "sha256-WGn9hORaM0l4ttHVk4wZJnLPEEI8xSwdRPQG8MrPGmw=",
-   "module": "sha256-1+82pCevo6i08+BUIW76bvskICznkJan85Nli/5da80=",
-   "pom": "sha256-dCdTM0kl99Lmk6qCX+wtQCPNV/U2g+iSdHWD9s4OBlk="
+   "module": "sha256-GfHq1A6BZ6/OHtKj3VLdcqE6062m1Nk7T0JsAv6D8rg=",
+   "pom": "sha256-1Lb4BRErH+e+TpLeKxV2M4EF5rleJcHfJ+RuWfewq9k="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-uikit/1.13.0": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-Kkjgerme73pHISlKeaDCbfZfIav6QjbfJyMO8vVgR48=",
-   "pom": "sha256-x9htR3rKEylaWDpxE/uvCfuJg8HqI0ceXwsxN8OVfMc="
+   "module": "sha256-qKjs3NVSrxekf/SDxd53+G+ur5AFSAZvogSBy9491wo=",
+   "pom": "sha256-KdswFuKmCTX9wbcuNyA/CrpBqstPy4Mjg28ZuCru/zI="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.11.1": {
    "jar": "sha256-nJGGiwvZZ9ZPcm7cMZyJXjWYcaRO9+ddxp/wytRqwNo=",
    "module": "sha256-mmIUrNREcxfb9da5Xj7DopDK15Gca8W7p/n2ETT/LzY=",
    "pom": "sha256-QWbnNxm2rjaMRwE8mTjZ032FOOmST2YhsxRj92gg83s="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.13.0": {
    "jar": "sha256-GK7QBlvJ42EAzZinE6yVR5lOM0+34AFvRmMdhUvT0BU=",
-   "module": "sha256-BMlOo2oCGL3ySAb/jla/4VLFbMRaA50Xm1jDpwtqEhA=",
-   "pom": "sha256-tC3RL63vltVQbtPfO3ohhI4gDuW5oAXLeIy1bybmgjU="
+   "module": "sha256-zE5+ScaD4aA74ItiiVA+Z6/DKLsbIQ7ixwu/FyohYGg=",
+   "pom": "sha256-LtnEMPBjW9IuueKWZCXji/ogLBSDWEEr1MuGa8GPGfg="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.7.3": {
    "module": "sha256-Tscp7nc71qd6x6bKCayPqPUFejgJjclUnYSm44ml7pw=",
@@ -3230,10 +3262,10 @@
    "module": "sha256-zR8anUPkHHrlt9gVAEbd4BPjxlayx62fol4c3gI2gLg=",
    "pom": "sha256-4CbxFkMTGn+jwtZzTgP4JX4+NS6eHxJpxDUh80EwiWs="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-unit/1.13.0": {
    "jar": "sha256-6iKhmCvwtzSD662xL4dgAj+Ts5tf0goiwYMvU9Ej4s8=",
-   "module": "sha256-5IwIh/C1Bp0yXd7Q5nDifo9L1NBEneVrF3UW0JjcBbA=",
-   "pom": "sha256-6T7RILDoQZvP/AN1fJVMnAS4s/EX3Fmum8GlG/bTkWo="
+   "module": "sha256-sOyNqbm9sy3fWDAy9LC91+vIyecFG56r/lJkvIwk1qs=",
+   "pom": "sha256-nCbrzaHk3z/KgARWSqegGxUJgXn9MZuU4zIgFxqQmKI="
   },
   "org/jetbrains/compose/ui#ui-unit/1.7.3": {
    "module": "sha256-12BSTnbgmCj0oa3tvG89ZGZ+g4GP9A2G8MXOANlIrWg=",
@@ -3244,157 +3276,157 @@
    "module": "sha256-Y/eRvdSFrp2hu+mhKs192NlJRUi3rSxih7OCfgh99yM=",
    "pom": "sha256-x1kLUwQm1IyRQ+KYivDfHuWzWuIPm5kjrILdiJw4L8w="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-util-desktop/1.13.0": {
    "jar": "sha256-JINTJJkugOOV1EhEqzwEyrSMqKb+wTLz3hgJbZTbbow=",
-   "module": "sha256-eBilDGMgfvvix3wRE7NxxtjL7VMD3TGaLrtledNltqg=",
-   "pom": "sha256-EQYO/KrwaWZX28WQXXcva7OnHzfohEH+UAfWfrOegiE="
+   "module": "sha256-baIIjiJwsHORUSkYV2D7qmzfPjMo/3gksiPMk5polak=",
+   "pom": "sha256-7tcUi86celMeIorYWgV+XzBPxCX7VG4HE/wuv/PwyFU="
   },
   "org/jetbrains/compose/ui#ui-util/1.11.1": {
    "module": "sha256-j488kSfdGBmN9aMoBH7vbum/UU9aMNo9MD8D52ryrQg=",
    "pom": "sha256-adivGuv/w0tIRdaGyLuam1IJwDhhDFDDeBO6Az5dJhg="
   },
-  "org/jetbrains/compose/ui#ui-util/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui-util/1.13.0": {
    "jar": "sha256-wohdCaf7ROFYCFsf3hVwKzGC/ux32V57oG+N88MnLLo=",
-   "module": "sha256-rYn6B7kf1/laqqeCDjaEigV0N/WTWbjfj5jUHGhNErg=",
-   "pom": "sha256-cu66rk/Fo+X4yNRGt51p3keYEctAQ9RDxHUj1gc6CaQ="
+   "module": "sha256-Ui/QghrLASsu4n/howzWOZ6seyVur1GzV12yTOxOR6Y=",
+   "pom": "sha256-bUserWOTCfRXHTpicYu9uXk769ClomX2FvSmhaeL1GQ="
   },
   "org/jetbrains/compose/ui#ui/1.11.1": {
    "module": "sha256-jOjNcE6cjIFg87/k3Ks2hqSNJUzQTMoyBHDn6HKifdI=",
    "pom": "sha256-XcGk1dMXvlIA7gRZYzaxb75Jl8MDNPwhzxvfn0xDETw="
   },
-  "org/jetbrains/compose/ui#ui/1.13.0-rc01": {
+  "org/jetbrains/compose/ui#ui/1.13.0": {
    "jar": "sha256-YZmb9hQEEBuBzdWq1uLoR9I0TSF3GvkBE9pzC2Nsvt8=",
-   "module": "sha256-5n33aovNid4gidKhg7wz0mxN/ET2d2PBt/MmL4DKhnQ=",
-   "pom": "sha256-Am13xbJiH3wqCeu7i5UtCMa+3MJZSbLk5j0rk3eKv1Q="
+   "module": "sha256-IzIjMxDjFAi9+pMYtEN3AjXquRFDNjpl9QY/W/fdA1c=",
+   "pom": "sha256-LZAAYHtn+jX3nY83RUvT71h01LUUEIcWn9BWkXd+2Ug="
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
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21": {
-   "module": "sha256-MJC06HMFTNwpmRrpTJL6Ra+0wUXUYEQdgDuvbvFlu7g=",
-   "pom": "sha256-bhMeAkxZd1A7f/HyCsQz8zMqUDQpZduqJR/2D9A42lY="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.5.0": {
+   "module": "sha256-T/b+7YiICIbPTiXLHTRSJ1xJaWELTBd+XCpu2CdnU0s=",
+   "pom": "sha256-/zz2IDzjT6M8f/WRsOyQEq1Ui0jK22XtuI5ObEZMxag="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21/gradle96": {
-   "jar": "sha256-RKB7kgPrLHXOstMzJ/ibmR8tNQlalqDxwiSgEsVGU2c="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.5.0/gradle96": {
+   "jar": "sha256-zfyFVN5Yq+D2yxuVAuPe/ebsm07y2w2FPb4bSJOoCBM="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.21": {
-   "jar": "sha256-+RckmZf+SNHrEgSQa0yryCML8yodn7OF5SMRrKpuvGg=",
-   "pom": "sha256-Ssn+OicGn5rYfcNu3hX8BjNWY9SuRvrAmha7CQ4WA4w="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.5.0": {
+   "jar": "sha256-E7xQFcs/EqlPegNAJG2CNo1tQwqr5Llws37BLKXDwdk=",
+   "pom": "sha256-OVv8UzoO+H2xA0z2mCVY2spj6Q7DeGXlQRk4WZvdiZg="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
    "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
    "pom": "sha256-lob6jxaGeyq6LlwOTPxKCu7PWf5t5Bn4n3vYOP3ejnQ="
   },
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
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.21": {
-   "jar": "sha256-XDhrD6KHWESXsH1ir5VOMNBZB+bahnIhEk0LuTaYm70=",
-   "pom": "sha256-sPa4ejXUvnrgblVO/bJh6kvF1Z+igsI+4oBh0wgF3dY="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.5.0": {
+   "jar": "sha256-Mz9kHayOsTYVI6p8x2aCpHyAu5aHRIm574G9Rb8oavM=",
+   "pom": "sha256-KBR4QKmSaMfyZufcqV6uqcpc3bmDjOtp8Pr/iJHVlgY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21": {
-   "module": "sha256-uK4cnuWXYUXU/XklAS5WmeLfXff+lhO6xB1ZQEpY6BU=",
-   "pom": "sha256-KnfqRcIebOBqzp8lEW2YnpCQjaROtwH/ftp9vNunshk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.5.0": {
+   "module": "sha256-aqCQ8+XuRd40trEKptMTRDDMJemU5KLf1N7t4gyXmP4=",
+   "pom": "sha256-/CY2tqBeMqIBwd/uYluYKOh0euKaerTmWpT1CFDCniE="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21/gradle96": {
-   "jar": "sha256-Q7jHPz5PEjsaXkvI5ivZsljfqEEp5lZL67A8X62oTSM="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.5.0/gradle96": {
+   "jar": "sha256-HSOt0XSOxJQQljBOMaATZ4qpijUrn7qbjRkSnE23drA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.21": {
-   "jar": "sha256-RVnZLFwXWKPh7FcogisFmy60rr7xPHAe6Gx2iKzxZNU=",
-   "pom": "sha256-PG7/IWbrRqhHS3vMyqfRylB0JgyGbMS7K6NnghanvBU="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.5.0": {
+   "jar": "sha256-VCDa+PHHe+C3c2muJbsjfr4nzQ9ToZXyvwAIQLV1WD4=",
+   "pom": "sha256-giS4LlYdo/S6Ih29nfUYRMEJcTmCQ9ODaEohQJvBgiY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.21": {
-   "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
-   "module": "sha256-3dK7jzGafEaLovtaQEt5XGngZr1a0tVltHuG+iozdgY=",
-   "pom": "sha256-fN1ptF14bsCXunuUbNvH1ac2SG8/WnoY9DGuhsyHIjA="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.5.0": {
+   "jar": "sha256-FrrBR2ctZpTPgHPx+Qod0k7+k87TJl/lRxUL9j13TmI=",
+   "module": "sha256-VT/A0yJDryG2Ug0kvZOgHK+BPKYM/2q2mgEr7/5eDA4=",
+   "pom": "sha256-HbMSvzqDfUf4/9jbcw1MvTpj1J+ILOwqk9WZDx1JXuU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21": {
-   "module": "sha256-pBKuyru0DH7S+tUxHQEU1MoOOpaQZYrTxMrtYZ5ADZQ=",
-   "pom": "sha256-ITieEcdO3FUrBhW7y5bSRz3O2SYX6qtZbY11V5GPbhc="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.5.0": {
+   "module": "sha256-HO3oZRFtTQWXNuNzxeXTxuOgdfiAMvbaPPotsLY6hJM=",
+   "pom": "sha256-LWgpYX+aHePDd5otUi/XNegbSXrNTLFl0UFClavXjeI="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21/gradle96": {
-   "jar": "sha256-0KEZEpNsiAHxdzpH6PxRg1pqtWjXPk4dGIKBlVp/V1s="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.5.0/gradle96": {
+   "jar": "sha256-DAVLWqAWm9+XZ/4sBfZJvMoXgncmDr3I24nf67+42e8="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.21": {
-   "module": "sha256-BPanOiw0IXrDFZm47V/yS4Xr1BDTIkLrJ5ZceyE/VsM=",
-   "pom": "sha256-YkwMhps/zxZlr+ycXFGoB74KjJg5MeuxiFSN3NsFV4A="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.5.0": {
+   "module": "sha256-OeQy6gNJe1o0hkDgZvWf/iwtI1uDga5DFk0yi+xbOhI=",
+   "pom": "sha256-glfKcefd/o330ZTnA05+GPTI2S07pB67I8AybMxSivY="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.21": {
-   "jar": "sha256-YuvjL89pYAElsoOI8KgHgSdnhNkOFNMzu9UIC0gHIgw=",
-   "pom": "sha256-GGpTzm8hjkNHKAjcMsq2J+GcFE3yUXOYeUvbU9LfFKA="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.5.0": {
+   "jar": "sha256-yDTT7qliJATm0lKUronJjtzWvi7R95ba3p/ZG1a8qfM=",
+   "pom": "sha256-OtrBW9A9JbdFkgeQVR1CoT4PGbjA/ApmO7iIsdbjio8="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.21": {
-   "jar": "sha256-L434nHVntvcyuD5xhK97ucA57NYpDAgF/gFdl0O7XPc=",
-   "pom": "sha256-X0PXyuVBBM8KzA4Pnbzg8T8d8MATglaw8ymfX/HgSgc="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.5.0": {
+   "jar": "sha256-CtJSOtmWGyEhsUPpp0PGadaOp4ZuIlUczozloi7Fuy0=",
+   "pom": "sha256-Xt2vJZGKKb33hA6lPLtJNR0lAtI88zGD2GtM3JfmYAQ="
   },
   "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.20": {
    "jar": "sha256-FyZLlpD+7TSqi459VW+y55UfaABGLxFyQ/upYgEBT30=",
    "pom": "sha256-DF/7/5dG1Ca56GasBWviiSizGKJc3FaDkIHsRJspzZc="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.4.21": {
-   "jar": "sha256-4YWL8ftbuxc4xPoPnPtQK5Ecq/MTpd5MrmhtbFDXSBQ=",
-   "pom": "sha256-mIIVYRPZb3kREBpyHM4q3v4sjZrMiET7Y5e4UjU42zc="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.5.0": {
+   "jar": "sha256-6aq8ohu3yUIs2Qhn+rQubd9AvE2DJTUKrYFVgHWfOoo=",
+   "pom": "sha256-ckkpqgFC/hsNRnpW64u8E13L8aH/ITD+R3KWPOSAM/Q="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -3416,36 +3448,36 @@
    "jar": "sha256-GW6Oy/Y9r0d+NOZ8L4ce4jKue/izd0Mth20bv50nPeM=",
    "pom": "sha256-znBcUOfgr7IimKz/Cpg8226g9/4tG0c87kKzhAW8NX8="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.21": {
-   "jar": "sha256-pljPWQKhUloGwmSl5CtDfpemZ53e74ymQSRvJwz2oBM=",
-   "pom": "sha256-Ql0Wg6kD0IWhcYEikYJCrWrQJGx5KDeGaXOV5NOoyAE="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.5.0": {
+   "jar": "sha256-qZCTLGp+JMBtqBOPFkE2bzzPa3Z8eacDyJPk0Zh4niE=",
+   "pom": "sha256-+ZjJifBVkIixw038McaoFc1Eiu+QzCvvFWoyWCRejbA="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.21": {
-   "jar": "sha256-Z4F+7uE9ofgn96ublh4wDCpsYSwpDf67Etsur88IE7M=",
-   "pom": "sha256-W/FXbxUZ707gezVHC/ebkh07AhK1K84uIzPojsVL4lc="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.5.0": {
+   "jar": "sha256-j+JGWYuJs70D2jUQcqN4JyCndOR4H0j+rgi1pqL0QXY=",
+   "pom": "sha256-rScGL6Bo0bKZjO2syQCooFMfrhV7w0pCGC7/Nv2eoTA="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.21": {
-   "jar": "sha256-qaL0qrLQHr7DqLqRxMwHpFiSBYZzeOmIVPKj0Ozw8xo=",
-   "pom": "sha256-zw/TNOI/QdGljRx4S2Hoq7PI/0HzSMYxln+YyNawOdQ="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.5.0": {
+   "jar": "sha256-c0cAwkuUVZqroM5mdPhGem2wKlPcE6miKkZ8eCgESBg=",
+   "pom": "sha256-Ibaxudn8z9vYsm9HZJDZOgOKyAdddcluu0mgi0XSBdk="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.21": {
-   "jar": "sha256-V5ToS7g7hVVAwRBZl6WWN0XXwV0SZUuwcwS7EVVkp8s=",
-   "pom": "sha256-WPEcp+0hLrJr+EQW7jmncUYY8Epd0RnAnTcIy7w893E="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.5.0": {
+   "jar": "sha256-on4VgalMshm8TDCG0cYL/1Q9Nl/gZbn03gM2QZCLiNo=",
+   "pom": "sha256-UnKKvIKaSd6iQ6+/J8aAcsg4gWyb3Ktx8Sfgq0mwF/4="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.21": {
-   "jar": "sha256-8AvAU4ZdfChk4mCHzlC2Dui90w+aJSiQ0ho04105jxc=",
-   "pom": "sha256-+d5oz0nzViUv5K+RhfHdOipc9sojbaA0Uqg1E+Ij2/w="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.5.0": {
+   "jar": "sha256-pDUiQ5O6xB4od+XijZb9OcbwaIAmA60xBml70zut/so=",
+   "pom": "sha256-zANMoSAcFrBh/P5zjiVENM6cj1FM9PtgMstkp/Fhl2Q="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.4.21": {
-   "jar": "sha256-Y7OBAYp9RSIXldGDARUPuAodAPMKrnvgVQq4b53dDOg=",
-   "pom": "sha256-UxIpC6+mhkirXeRIeTKFK+KiEqdi7TsQOEjvL6sc7Ec="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.5.0": {
+   "jar": "sha256-k7hlv0ovTDNpOlDu0+W9yuYq393mx+OapAYkziM0BpU=",
+   "pom": "sha256-W4+l6WYJeisOY9O0lqpbr8tsVaQaRNFAT8kEgh5OQ5s="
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
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.24": {
    "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
@@ -3459,6 +3491,10 @@
    "module": "sha256-rq5PJGiOHdfr7mSKsrEr5oXL4z6ccrwUOXMKeU1uLVs=",
    "pom": "sha256-YCAuh/OAVQGHZZTDStpja30zekYlFu3BOEKKbOEpbBU="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.5.0": {
+   "module": "sha256-uPjb9gHVWfD0cCC+72WcaZTb/ywkW0v6NtU8FG4pm1g=",
+   "pom": "sha256-XBFerORMsosimaU5HIgFY87t8KJPQKdRMIO9oAdx66k="
+  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.9.0": {
    "jar": "sha256-t5eaeqyUBV8Nnx/TtHzl/+HLYDKoQrqfvnGG8IUokXg=",
    "pom": "sha256-wRB08MiYqYuGPGFEcdQ409+Soewzgqbjf5NdfXGVS1o="
@@ -3504,49 +3540,58 @@
    "module": "sha256-A7DfZ8DNdKlIpFxbA8S7z7MaubmHn7OArffBh7ZZS38=",
    "pom": "sha256-uSsj7JxESyV4uYUkR1Ze/HLCSz6ne0w79OZE9oXu7wc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.21/all": {
-   "jar": "sha256-dNnXzxErvz0UYSu5+4Z0VqCuNjmNMw34F48N5Cph9HY="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.5.0": {
+   "jar": "sha256-YWPN1+Y10Bv58DKfm05/Z7tGRUSXwjXoLRKf7kcBg6c=",
+   "module": "sha256-zTxNujuAYlfo+2t/4OGtTsk2u4Hv4uqa6WCBCgcMtfg=",
+   "pom": "sha256-lzuSUItizBVx9arVgqjhwHArf8Mn/wbEC6SI4CcsspI="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.5.0/all": {
+   "jar": "sha256-rUFhPyFoY4pFbvlDqzdYaUi3xV6xI5KffM7FpoeGLz4="
+  },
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
+  "org/jetbrains/kotlin#kotlin-util-io/2.5.0": {
+   "jar": "sha256-pcmZ3Iaf0hzqyYLTMz6zI70ACaSVGy1cTeYDU/D5THA=",
+   "pom": "sha256-D6PtXCdLc+Y6ZMRjBYFtIjeHoFLaBU0xZy8jCn/VfDI="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.4.21": {
-   "jar": "sha256-WCEXXyRXjKjx70BbyYKzZo8/QPGl3Si7MoPdUhWpItE=",
-   "pom": "sha256-oW+JiqjGhtwLg9VWrErez8rbtmYspUf8p4Ar9TbW09M="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.5.0": {
+   "jar": "sha256-toNliuMQZKasJ/vtNZXoNH8BIlsHDaQzfJ94HF6EpOs=",
+   "pom": "sha256-bibQtBc2k8g+fKomgP2YcUHHcST6+Y9h5CMG5fPfHDg="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.21": {
-   "jar": "sha256-pH+IO4L8O5n+PWZkmLIjEmKK+1zBubJugYgXW+LaYGA=",
-   "pom": "sha256-oPfzFcn2C1NFjMHgNKfFXhdhnOfbUdtD77fTzay7XGw="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.5.0": {
+   "jar": "sha256-kenNdzTypPhChyyvJx3c75oP6h4Ri90mpHJCd8IEBhM=",
+   "pom": "sha256-TYdf1LR44eRTJnj2eg5yKTpb62ttwOfKtkTVLWKEPWU="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.4.21": {
-   "jar": "sha256-8B951UlolB36g6Ulrhc76TRgu4WwvyzJ/wb26whkaR4=",
-   "pom": "sha256-l7WUld6Sx4nGlj5OcNVUXOzNLw+rZ9fOcvfFqHuUgDA="
+  "org/jetbrains/kotlin#typescript-export-standalone-embeddable/2.5.0": {
+   "jar": "sha256-ib0mOe592Fcn+tK9qwB+8gHuOepURFgNZun8jJQchjM=",
+   "pom": "sha256-Hz0dTq88W4UyqdFeZDTLXgtGgeNc36dhxzXzEahvnbg="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.4.21": {
-   "pom": "sha256-5qV+Y+xcVLfzYTvCeXJ61LsIrBPTRZG2SkVEG2+ubGs="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.5.0": {
+   "pom": "sha256-7/0HoixJCaVGiI2ZiKOOfMrCMsGDL8LT3qIOrwvYByc="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.4.21": {
-   "pom": "sha256-dY/o3JOh1wP9l91nxtY3FAgIfBfKZ5bMlgEREfPfcWg="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.5.0": {
+   "pom": "sha256-2M3cOyF+qiXhw67rIaUTxqtozeL+dsM309c8H+Do3Ns="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.4.21": {
-   "pom": "sha256-7mZxKxAG6XFjbxFVSvY8VoNcrzFTgs4j5U9Z9bi51Pk="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.5.0": {
+   "pom": "sha256-49Bw67eRBFJXhiiEWXTzrh0hBjYv+IdbTyUJoUGUbOk="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.21": {
-   "pom": "sha256-hCCudAU0KAqg0OuFlb7HfdDvA+SPwdBEqk1FRykwtyU="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.5.0": {
+   "pom": "sha256-W8kqSF2fM48Wtb0lHuUZ/FCYtSO9ukKdy6QJ7Gdvwyc="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
    "module": "sha256-9frJHDc6AJjlzK5iIeibtxoUkM9qiUnuNI1G7hyo06Y=",
@@ -3650,6 +3695,11 @@
    "module": "sha256-Y+5zYNbKAGeMuLtZAKcJWTF8x5OhmyGHKo+1l/XATVU=",
    "pom": "sha256-6x1TsBUqNd7nZsj0pO4IlCfXw36ZVAC83V4Qhdo9RYE="
   },
+  "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.6.2": {
+   "jar": "sha256-ECdkkhEp4eRKdPQIt6C42sbRiSxgQuDkj4vbu/eMbS4=",
+   "module": "sha256-NU2xXaMv4YfblMbCNe96hDNrLdx5PQw3JEOZ320Kx9M=",
+   "pom": "sha256-OnOPkC80uNtLRGTRs9kj0mVuLKzEY2woadrFIO/Rbik="
+  },
   "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.7.1": {
    "jar": "sha256-O4uYZXya/zvn9rS1denz+5o6H0UqgB2g9DiQFzSs2t4=",
    "module": "sha256-2iG17aY2QqSURWXCqMhEzkj17+c0cDrFkYKglBusino=",
@@ -3660,15 +3710,15 @@
    "module": "sha256-X+Uto4d86+Pq52X53qh1gAmolNJEHN1uisb7pTjxcec=",
    "pom": "sha256-ZqScb1N5kQZRonMqtzhY+IimhqVpybHL8vYAoDRYKCc="
   },
-  "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.8.0-0.6.x-compat": {
-   "jar": "sha256-x2TLSIK7MKW0J54HMk72DtT4LyOnu0IO5iVQJm0PYWI=",
-   "module": "sha256-EdGdej6TeSRItAOw58PAEA/4FempYUcyEuxMYbP0g5U=",
-   "pom": "sha256-QY7cORrKRadyR/axaw+L6Frr1Gfbo77yZ9F/QEo+VTE="
-  },
   "org/jetbrains/kotlinx#kotlinx-datetime/0.4.0": {
    "module": "sha256-SeJ5X9uEguALg2mktw2TsRYjC0dptdx1OSXKg2noe6M=",
    "pom": "sha256-4FmkXe9qI4eSg9SJcDBmL0lP6JBq7gCL8ZhM2flPp10="
   },
+  "org/jetbrains/kotlinx#kotlinx-datetime/0.6.2": {
+   "jar": "sha256-gZ1OTgmmi0foQqBHN7568eGyqyM6VvauSTp57lj3Jrs=",
+   "module": "sha256-F5UTkzbHp4fwwvvyHSFc/1mRxx+AIZyjyiYOA0eIzCg=",
+   "pom": "sha256-6LX1lHxGTDyHzUJEdZ1odW/Db3pvZGQAFHGmXEX0z6U="
+  },
   "org/jetbrains/kotlinx#kotlinx-datetime/0.7.1": {
    "jar": "sha256-s9gJ0hpBtyrp3gsy3FqhlIV7F7Px7kEHv84zSE+gXQU=",
    "module": "sha256-R0gD1qR3t8OV7otCw0zK52ZftdIx/bBa0I7TCFwk03o=",
@@ -3678,21 +3728,11 @@
    "module": "sha256-NHk8CZGv1NbNDfhzfVw4D7hNoJcUfHDs7BodaLBszGM=",
    "pom": "sha256-80wfr0blQG5y5jyzjqPkPujf7THCv0FmDBLyW0Z4tak="
   },
-  "org/jetbrains/kotlinx#kotlinx-datetime/0.8.0-0.6.x-compat": {
-   "jar": "sha256-0wctuTcMB3ReUbuwdkZfjCJJy5pmXaQSFWhOnTHN3Ig=",
-   "module": "sha256-RQuWXET8wf0EnOwaHsuNDC2djjdyvWC0Taz2SzkfziQ=",
-   "pom": "sha256-ITbCO38//+qtwxXa1X451IspsK4QLxGERg4wagCaj+I="
-  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.9.0": {
    "jar": "sha256-Q6jJ18VGBiLE/+fnyUQ3Nq8aaRgzFrUy3nipqvqGtjY=",
    "module": "sha256-0RrPnfTLjwsBXNARZici1ySQwIiZhCJOpW3+TCc0rqQ=",
    "pom": "sha256-jQD25Qd/O76Bod8yi+te79AIzI+B//5srNUm8BXcnoQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.9.1": {
-   "jar": "sha256-hYneC3xHa/3QKiRkFoX2Ca3nL15ZXPKQnBaKzbp+a6Q=",
-   "module": "sha256-bg1bxVGvKIRyg5eerohOnfGsSgldSM9nCQtpYe288uU=",
-   "pom": "sha256-xC9KI5StvopK5ViFKPX2Tl1O3ddDQkCMLyU8xslcI6U="
-  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.9.3": {
    "jar": "sha256-H73X/3DqOGpVhGzh/j2PaoCzFanXWrEJi17ofpQrGgw=",
    "module": "sha256-R+Ro/kqahMbSb8OspNicKhy8zTD+adVunJQNpOxRQXg=",
@@ -3703,7 +3743,6 @@
    "pom": "sha256-1DAvY5qQe0AlwH89LuQ+3KC369+2rtWA2k0gdjQLIGc="
   },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.9.1": {
-   "jar": "sha256-Siu1X59CjfC/p3WsVAZAzA5tYz7Gb1IM0hV7/hC+L0g=",
    "module": "sha256-ACtgq7Zief9ZVJz6LnnHLI2uKeGbDEZJjtlZsOcClYE=",
    "pom": "sha256-kuCEpM0bw0w4gQNbC/dV9M44Tdg/2ddyZWCEuTEt3g8="
   },
@@ -3721,11 +3760,6 @@
    "module": "sha256-GtjQ5PgKNhxWevWqkEYHYp5TAN7hU6RnPmUX+HayFDY=",
    "pom": "sha256-fLkR4mPRz0Lm1zY+1WAaYaxYgZdo1SB9+RsPaeIqbOg="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.9.1": {
-   "jar": "sha256-dl2IUdjKaUcGkxMxuSOGhEgAhn4EG3IPHxk9vah003A=",
-   "module": "sha256-tToKE0wAD4MvTfJcRgRdaOYVMkkUHapOBs9VZCOH5R4=",
-   "pom": "sha256-aaAhOJ7iqClIQtPdHEAIxcXfIMJdcmprrWZD70IM3yA="
-  },
   "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.9.3": {
    "jar": "sha256-oQ4KVqpPCzoTgdZ0f0k80P4PEImmYXV5DyaMRoMngW4=",
    "module": "sha256-UsHQzhfNePqMtEPCjP2Rh7K6hGNAJEru7/Ql6J+BsRw=",
@@ -3740,7 +3774,6 @@
    "pom": "sha256-rYa7iYQNaLA2Wz0hnRACStrUxkZOBBNsakKeG7do/qY="
   },
   "org/jetbrains/kotlinx#kotlinx-io-core/0.9.1": {
-   "jar": "sha256-7yi18O49Zm/1B49uGwjAjRCj/ioWkUHfx2PeluqvvK0=",
    "module": "sha256-kK017PfkovutRYa+tMcSQEgKB1ZPLCtcG773v3GJwb4=",
    "pom": "sha256-VKzgH5zhflCIiKWTQ8ZCzNUpgA8SZIay7GYBjV49/UQ="
   },
@@ -3998,6 +4031,10 @@
    "jar": "sha256-6R/21yBgnnoZT/51jD7VyE55hheuB7Cg9qT+IpdBtLs=",
    "pom": "sha256-sEpIQ+qimWaAfMlQip8lE/pWPQ0HlMsO3WqNLI9GINA="
   },
+  "org/slf4j#slf4j-api/2.0.20": {
+   "jar": "sha256-fhRGSZs1lnXYqr5q8t6GuF5yrooqkywLQNDlulcJdDk=",
+   "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
+  },
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
@@ -4007,6 +4044,9 @@
   "org/slf4j#slf4j-bom/2.0.19": {
    "pom": "sha256-4UqasYD2AkfzR942m3pEzNWR0MR/TZa8ZEBWxPg7UaA="
   },
+  "org/slf4j#slf4j-bom/2.0.20": {
+   "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
+  },
   "org/slf4j#slf4j-parent/1.7.30": {
    "pom": "sha256-EWR5VuSKDFv7OsM/bafoPzQQAraFfv0zWlBbaHvjS3U="
   },
@@ -4019,6 +4059,9 @@
   "org/slf4j#slf4j-parent/2.0.19": {
    "pom": "sha256-RSgx75b76+ZNhV3VyY7GCG10eKnlaEIsg0PG2gCydQ0="
   },
+  "org/slf4j#slf4j-parent/2.0.20": {
+   "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
+  },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
   },
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 89f11f85d08c..c755a311f8d6 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -35,13 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "7.5.3";
+  version = "7.5.5";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-I0bPNL9qoU9VHBwrHMVX2zJ3sDxDU+mGtKt80a66uTM=";
+    hash = "sha256-d2pTwZ+S5uQt4DUBmqf3n/9DkGs/jnGhfYlhcgHX74w=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ru/rush-lyrics/remove-android.patch b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
index c0ce2000fd35..568063223a20 100644
--- a/pkgs/by-name/ru/rush-lyrics/remove-android.patch
+++ b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
@@ -1,10 +1,8 @@
 diff --git a/settings.gradle.kts b/settings.gradle.kts
-index 1535716..ccca9fb 100644
+index 9b166c2..e53f5e1 100644
 --- a/settings.gradle.kts
 +++ b/settings.gradle.kts
-@@ -45,8 +45,4 @@ plugins { id("org.gradle.toolchains.foojay-resolver-convention") version "1.0.0"
- 
- include(":shared:core", ":shared:ui", ":shared:logic")
+@@ -47,6 +47,2 @@ include(":shared:core", ":shared:ui", ":shared:logic")
  
 -include(":androidLibs:romanization", ":androidLibs:visualizer-helper")
 -
@@ -40,7 +38,7 @@ index c937f2f..393c4bd 100644
  
      //    listOf(iosArm64(), iosSimulatorArm64()).forEach { iosTarget ->
 diff --git a/shared/logic/build.gradle.kts b/shared/logic/build.gradle.kts
-index 578a81d..91b351e 100644
+index a2ba1fa..acbfd56 100644
 --- a/shared/logic/build.gradle.kts
 +++ b/shared/logic/build.gradle.kts
 @@ -19,7 +19,6 @@ import java.util.Properties
@@ -51,7 +49,7 @@ index 578a81d..91b351e 100644
      alias(libs.plugins.compose.multiplatform)
      alias(libs.plugins.compose.compiler)
      alias(libs.plugins.build.config)
-@@ -35,17 +34,6 @@ kotlin {
+@@ -121,17 +120,6 @@ kotlin {
          freeCompilerArgs.add("-Xexpect-actual-classes")
      }
  
@@ -69,7 +67,7 @@ index 578a81d..91b351e 100644
      //    listOf(iosArm64(), iosSimulatorArm64()).forEach { iosTarget ->
      //        iosTarget.binaries.framework {
      //            baseName = "SharedLogic"
-@@ -83,10 +71,6 @@ kotlin {
+@@ -174,10 +162,6 @@ kotlin {
          //            implementation(libs.ktor.client.darwin)
          //            implementation(libs.androidx.sqlite.bundled)
          //        }
@@ -80,7 +78,7 @@ index 578a81d..91b351e 100644
          jvmMain.dependencies {
              implementation(libs.ktor.client.okhttp)
              implementation(libs.androidx.sqlite.bundled)
-@@ -122,7 +106,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
+@@ -213,7 +197,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
  
  dependencies {
      add("kspJvm", libs.androidx.room.compiler)
@@ -89,7 +87,7 @@ index 578a81d..91b351e 100644
      //    add("kspIosArm64", libs.androidx.room.compiler)
  }
 diff --git a/shared/ui/build.gradle.kts b/shared/ui/build.gradle.kts
-index 305fa65..d9f4811 100644
+index cd7c51c..d9f4811 100644
 --- a/shared/ui/build.gradle.kts
 +++ b/shared/ui/build.gradle.kts
 @@ -18,7 +18,6 @@
@@ -100,7 +98,7 @@ index 305fa65..d9f4811 100644
      alias(libs.plugins.compose.multiplatform)
      alias(libs.plugins.compose.compiler)
      alias(libs.plugins.koin.compiler)
-@@ -42,15 +41,6 @@ kotlin {
+@@ -42,16 +41,6 @@ kotlin {
          )
      }
  
@@ -109,6 +107,7 @@ index 305fa65..d9f4811 100644
 -        compileSdk {
 -            version = release(libs.versions.compileSdk.get().toInt()) { minorApiLevel = 2 }
 -        }
+-        withHostTest {}
 -        minSdk { version = release(libs.versions.minSdk.get().toInt()) }
 -        androidResources { enable = true }
 -    }
@@ -116,7 +115,7 @@ index 305fa65..d9f4811 100644
      jvm()
  
      sourceSets {
-@@ -83,10 +73,6 @@ kotlin {
+@@ -84,10 +73,6 @@ kotlin {
              implementation(libs.koin.compose.viewmodel.navigation)
              implementation(libs.koin.annotations)
          }
@@ -127,7 +126,7 @@ index 305fa65..d9f4811 100644
          commonTest.dependencies {
              implementation(kotlin("test"))
              implementation(libs.kotlinx.coroutines.test)
-@@ -95,12 +81,5 @@ kotlin {
+@@ -96,12 +81,5 @@ kotlin {
  }
  
  dependencies {
