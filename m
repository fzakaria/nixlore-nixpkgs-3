From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2rayn: 7.25.6 -> 8.0.6
Date: Mon, 30 Nov 2026 19:28:32 +0000
Message-ID: <595747.patch.c87f69d50c2e@nixpkgs.nixlore.dev>
In-Reply-To: <595747@nixpkgs.nixlore.dev>
References: <595747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595747/commits/c87f69d50c2e7e37d90aa2c372f625e7e42032ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2rayn/deps.json   | 284 +++++++++++++++--------------
 pkgs/by-name/v2/v2rayn/package.nix |   4 +-
 2 files changed, 154 insertions(+), 134 deletions(-)

diff --git a/pkgs/by-name/v2/v2rayn/deps.json b/pkgs/by-name/v2/v2rayn/deps.json
index 8ef97e1e7423..9b9e83959790 100644
--- a/pkgs/by-name/v2/v2rayn/deps.json
+++ b/pkgs/by-name/v2/v2rayn/deps.json
@@ -11,13 +11,18 @@
   },
   {
     "pname": "Avalonia",
-    "version": "12.1.1",
-    "hash": "sha256-GTv2rouQKTrLcryoodYujka0YKSFJ/Xx8Y9ikHPZ130="
+    "version": "12.1.6",
+    "hash": "sha256-P8FfgJeG7pl5FiDF08JUUkh8tw1c2ZOT+FPk0kE2ElU="
   },
   {
     "pname": "Avalonia",
-    "version": "12.1.2",
-    "hash": "sha256-mZh0FMY6w5kzRqhKhSAG35Y/+Dn5bRQFV+4x+IUNsI8="
+    "version": "12.2.0",
+    "hash": "sha256-lvoCi2MdH8n2STO+LBmV/wwkB93/0OEVq053YNmzd78="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "12.2.2",
+    "hash": "sha256-DBYh3iWVyDBt2hhUvrhGjdEkVqArHwa580A8t0xSufA="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -34,35 +39,40 @@
     "version": "11.3.2",
     "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
   },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
+  },
   {
     "pname": "Avalonia.Controls.DataGrid",
-    "version": "12.1.2",
-    "hash": "sha256-EKv+UnSScgONwbIY9NLTRHyGlK9QTCvXIT/bFP+13Go="
+    "version": "12.1.0",
+    "hash": "sha256-ivrjda3meZJMpoCglss5cYXxeldsR8li76tILwNQO/g="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.1.2",
-    "hash": "sha256-wsNZFYW6jH9D8fx54xwAEsbpjqGsxzwbGlj+MVf2ZHo="
+    "version": "12.2.2",
+    "hash": "sha256-7BAqTyvAgig7FqIHqH+e/BUolzc+UGl2Ji6Ge/s0am4="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.2",
-    "hash": "sha256-Esxo2rYv/MSVmdWqY5nu1Vd4YcAr87mg4o56maQaaSs="
+    "version": "12.2.2",
+    "hash": "sha256-jvpIxAO8TWxt9eSHBHzdWMJJGJqUfsrzNIQB4ol8GXc="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.2",
-    "hash": "sha256-XMWyVgn3S5x9Z0fzffD2lSQvhJKMCjLDUlFizUqp4aQ="
+    "version": "12.2.2",
+    "hash": "sha256-QMWPrZCg3QUCddgSTwwx4Jq+2M3MBcljMrQhtD5dcx8="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.2",
-    "hash": "sha256-M2+qSEJk3MncUvFQmA5I5S+Vjf7o5aHnpgXqbbrVT2s="
+    "version": "12.2.2",
+    "hash": "sha256-4J4a6l73h5waq4vTGscc5TP//Ff7q5gMbAn3Pu/1yI4="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.1.2",
-    "hash": "sha256-46paePGddiQlQqvy6fg/QLmlKaV6B1tDbckd/pRYWMk="
+    "version": "12.2.2",
+    "hash": "sha256-s1y6qIKGteQdR6E1ridcM/OFZ8o7P9+YLuKr63hytww="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
@@ -71,28 +81,23 @@
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.0",
-    "hash": "sha256-PXrrCyFLIdrcEnNUz2ZzjFjs65hVaxEm5h/ux8tOo0k="
-  },
-  {
-    "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.2",
-    "hash": "sha256-IPuepoUzVR+llgU9CInvkrTYW00CVHdzewzE6QYcZV0="
+    "version": "12.2.2",
+    "hash": "sha256-AeJ1RJPEiGTl46HIvERd+A5MMsso0T91TOc2L0LgxfE="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.2",
-    "hash": "sha256-K4vnkvwFFGdbPKzpfD+MCKbY3fmmCMroSzJanPVlI0A="
+    "version": "12.2.2",
+    "hash": "sha256-hKujOMJDyERG6zcRv5wgp3qzQHLAyOIoiZUsKfh2JzE="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.1.2",
-    "hash": "sha256-vcVvzUkvG7ByiuTKuN0ZhrRZYyW8ynNIdVkHkLUZYII="
+    "version": "12.2.2",
+    "hash": "sha256-/KsvdCgQgzD73mEMn+Ac0WH/kfPM9ZiHiFfIgGAswMQ="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.1.2",
-    "hash": "sha256-lu2v/wUT7MGeCood/qfjizTrf8Bq1Nd/wpjcrrdMWOw="
+    "version": "12.2.2",
+    "hash": "sha256-Ex77uW7KpjajlS54/4vsIrL7pZPfKbmxKUPwPZp4NFQ="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -101,33 +106,33 @@
   },
   {
     "pname": "CliWrap",
-    "version": "3.10.5",
-    "hash": "sha256-KWHRr9d8Kga6YNDCiU6T71B9dSFIgbzS51huxprHUsY="
+    "version": "3.12.0",
+    "hash": "sha256-j9EtRhky0PYTLzlTIg98P7Fm5c71VdqpdKByFpJagPc="
   },
   {
     "pname": "DialogHost.Avalonia",
-    "version": "0.12.3",
-    "hash": "sha256-n0ZL4JZttOG6fLQHd2uPsmgUUZzafL9cPYWIlpvNT4o="
+    "version": "0.12.4",
+    "hash": "sha256-i6UFL6VetqNtVHUjLSkWtWCAlglPMjYvZadpPNOjW8I="
   },
   {
     "pname": "Downloader",
-    "version": "5.9.8",
-    "hash": "sha256-AhKvplFqNDOtpUcnZWzxGIIGhexBgY+GWZtXbifHqus="
+    "version": "7.1.0",
+    "hash": "sha256-MQg7oDXCmazq6C1ykMRBiXtzoL+6p1OK4ibYNadgD7o="
   },
   {
     "pname": "HarfBuzzSharp",
-    "version": "8.3.1.3",
-    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
+    "version": "15.0.0.100",
+    "hash": "sha256-jFF6BkDpCV/isKWlw8xkLbNKh40DFqLiQ/FH9d455Lg="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "8.3.1.3",
-    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
+    "version": "15.0.0.100",
+    "hash": "sha256-aLk5jRAQSA10KYIzNvt8waOaqPQmJExV26p0ewp2nvM="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "8.3.1.3",
-    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
+    "version": "15.0.0.100",
+    "hash": "sha256-oeAW4OMrWZO8+b4RRDlI5gEaVqPTSeTiiUOG6X57Jto="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
@@ -136,13 +141,13 @@
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "8.3.1.3",
-    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
+    "version": "15.0.0.100",
+    "hash": "sha256-5Q/G+6adsH3Oo64zk5oDcJoKDH9GkxhMPUrZBxpsgCc="
   },
   {
     "pname": "IPNetwork2",
-    "version": "4.3.0",
-    "hash": "sha256-Bixit7xbh8eX4S8yjH4CLwpNgUsMiE+yRRrUNgAqrcg="
+    "version": "5.0.2",
+    "hash": "sha256-LZI3I9zoRRjlVZY8klysbikHvvKgUkCUuDlADKK+Owk="
   },
   {
     "pname": "Irihi.Avalonia.Shared",
@@ -156,8 +161,8 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.6",
-    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -191,88 +196,108 @@
   },
   {
     "pname": "NLog",
-    "version": "6.2.1",
-    "hash": "sha256-xKUn24ZEhMugwRTl8nbaPzjCBtElQXyZr7pBknwUkWc="
+    "version": "6.2.2",
+    "hash": "sha256-vYdy+wLPnBZFHUWphM0ysBYhwCNLAhkZI9+Ag9Y0Mm8="
+  },
+  {
+    "pname": "ProDataGrid",
+    "version": "12.2.0.1",
+    "hash": "sha256-uZfLj4NWGTawQ+6+3iN/3L4LBsYA0punQu9jdQL6dWI="
+  },
+  {
+    "pname": "ProDataGrid.FormulaEngine",
+    "version": "12.2.0.1",
+    "hash": "sha256-edb6AgjrCRkZlfUqQfSHDubQnW1BVXKP8Y6El5meRYQ="
+  },
+  {
+    "pname": "ProDataGrid.FormulaEngine.Excel",
+    "version": "12.2.0.1",
+    "hash": "sha256-lEH4tsC+gWOYkVcc8fIvrO7eiW2cBZ4UhlnEpxSkdoQ="
   },
   {
     "pname": "QRCoder",
-    "version": "1.8.0",
-    "hash": "sha256-UvOeFFxUZ/bddmDs6IamiYGDIfgxybE/CSpPyy5DMxI="
+    "version": "1.9.0",
+    "hash": "sha256-VV9kfPLMXuedGumCPqVZy1Hnr2uPKqX69myxX1X9WeQ="
   },
   {
     "pname": "ReactiveUI",
-    "version": "24.3.0",
-    "hash": "sha256-2khl480kzl1oLkbBhZbtI9mNxfXsm9gIF+XATXGjMHk="
+    "version": "28.1.0",
+    "hash": "sha256-eCF/O1H1gGWUEz1Tw9uilq7lGSi1RPU38UQ9Qi4Ir84="
   },
   {
     "pname": "ReactiveUI.Avalonia",
-    "version": "12.1.2",
-    "hash": "sha256-YEyigACDOZbEb7QeKphpv7dCToll/dYE44WPqrcOCB4="
+    "version": "12.1.9",
+    "hash": "sha256-93+V8WgIVRX7q2YcuGKZGbK1H/FRY7DW2fRsLJLpZ3I="
+  },
+  {
+    "pname": "ReactiveUI.Binding",
+    "version": "12.2.0",
+    "hash": "sha256-Vu5AoGNFAmwnGUpokEtSblCEwFgLW4U8GqbXch4D5es="
+  },
+  {
+    "pname": "ReactiveUI.Binding.Avalonia",
+    "version": "12.2.0",
+    "hash": "sha256-5CA9rYI2+BLXMEkzpyTePSC3cJUfbMP3TdPL5o87DX8="
   },
   {
     "pname": "ReactiveUI.Core",
-    "version": "24.3.0",
-    "hash": "sha256-MmrEtyQ/abuatVNdiXbsS85t8B2tNUOd7lyodSav4A8="
+    "version": "28.1.0",
+    "hash": "sha256-FX1sU1A0EYO9rzKpkzVlkw93O54MEyFSGpe+IG0V0MQ="
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "7.1.0",
-    "hash": "sha256-kJCbzrNwkrYHfVMMlDr0mnxlgs48JHnxKNtOzx583t8="
+    "version": "10.0.0",
+    "hash": "sha256-4iITJ7GWgvvPtQEqA7YvX4y8HA7dU4ghRUUt2YUMOsY="
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "7.4.0",
-    "hash": "sha256-EOEOcGHhoIIlu0cyRFdcJicD6/cO5TXY9FzXlDWs39Y="
+    "version": "10.2.3",
+    "hash": "sha256-8M68UsPzbfvyyowGEBsdTUH5Ys9Fsn6U4jyMa/i7yA0="
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "8.2.0",
-    "hash": "sha256-olmyT323D8ofetv+hEQsbWpZFR9cyYxD4QsCnqNmtmI="
+    "version": "10.4.0",
+    "hash": "sha256-AXKp+iTXTN6uL2OfmVQfbSphldg0/E+mP2hHEq9n6D0="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "7.4.0",
-    "hash": "sha256-Ohj8xPSfE3KKMKhtXM/0qs5/jz6QprtYTM+1nB/Xjc4="
+    "version": "10.2.3",
+    "hash": "sha256-ZX2OAYso5avJPSd1XUpMQ+c8OyA0BV7XkEbFdqyfq+s="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "8.2.0",
-    "hash": "sha256-pUsxPdceRbO6kme3SUQ+uyIsEsDg+QPFhtJQcU67U+s="
+    "version": "10.4.0",
+    "hash": "sha256-PHASFUpcX+qVkcSOOKXPZujkukI9hmSbRaOepINlIJM="
   },
   {
     "pname": "ReactiveUI.Primitives.Avalonia",
-    "version": "7.4.0",
-    "hash": "sha256-LzlF3b+5wvp4oCAVCWwLTNr5+lI0Hg6qa4c757Ec06k="
+    "version": "10.2.3",
+    "hash": "sha256-hlL0oBZyLppZRqg041ZtoBexpf5r7Ejz+3DYisBLzjo="
   },
   {
-    "pname": "ReactiveUI.Primitives.Core",
-    "version": "7.4.0",
-    "hash": "sha256-F4WW6j+jRC645mKp+UNGpDTUhw8g3HwLY0P3bhGWeBw="
+    "pname": "ReactiveUI.Primitives.Avalonia",
+    "version": "10.4.0",
+    "hash": "sha256-oCH2Lurl7GxgOYQ9TT9nkK03Sd60UvXmY2EPIZoKAk4="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "8.2.0",
-    "hash": "sha256-rT0VOhio4/as2z0hmbnbdno/oTrPLsyAOaOWxI90eQ0="
+    "version": "10.2.3",
+    "hash": "sha256-d1OvfMbaRy3MrVu8bBqvrR7HImg4rbkqhO1gvCVXuKE="
   },
   {
-    "pname": "ReactiveUI.SourceGenerators",
-    "version": "3.2.0",
-    "hash": "sha256-QHjOjNSxZG+16xcie7uO4Uf+9QJlYdaecEx1oQOrtH0="
-  },
-  {
-    "pname": "ReactiveUI.SourceGenerators.Analyzers.CodeFixes",
-    "version": "3.2.0",
-    "hash": "sha256-9JNs03x9xCchfY44XZYBW9EFHno3d4FVpXexpnf5P1w="
+    "pname": "ReactiveUI.Primitives.Core",
+    "version": "10.4.0",
+    "hash": "sha256-BQHHGM0ajtw2SEsai7a3M2WNk7qP4+mpO817CtLmLYs="
   },
   {
-    "pname": "Repobot.SQLite.Unofficial",
-    "version": "3.53.4.1",
-    "hash": "sha256-uwdbTPGJm77zskpRYhB70FiKvOeQbcO4gD9G7Np9iUg="
+    "pname": "ReactiveUI.SourceGenerators",
+    "version": "7.2.0",
+    "hash": "sha256-2dllWOhaQ/0MsJh+OC3y/YS2bcaeTp4RHdVJSuIhUDI="
   },
   {
     "pname": "Semi.Avalonia",
-    "version": "12.1.0.1",
-    "hash": "sha256-EhraFSkS4tPoVSz1BE/Jhb/IJtQvJcdqED8emsrI9YY="
+    "version": "12.2.0",
+    "hash": "sha256-j4H/LdLpxt3aamOIW/2BMiZA0C49kyGKLlyKEnuAXjk="
   },
   {
     "pname": "Semi.Avalonia.AvaloniaEdit",
@@ -281,33 +306,23 @@
   },
   {
     "pname": "Semi.Avalonia.DataGrid",
-    "version": "12.1.0.1",
-    "hash": "sha256-N/M6G15SwRiHwnYpUs7J971SF/AS8+i3087NZOHySpY="
+    "version": "12.2.0",
+    "hash": "sha256-7z9sv8EgsVuNAjxvVc8V+g0ZtC0qQsjtCZJ0ZlbKW/o="
   },
   {
     "pname": "SkiaSharp",
-    "version": "3.119.1",
-    "hash": "sha256-TIVr52NpQ9cab5eJCcH/OYHjNOTKhwCqpClK2c8S4TM="
-  },
-  {
-    "pname": "SkiaSharp",
-    "version": "3.119.4",
-    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
+    "version": "4.159.0",
+    "hash": "sha256-vtC9Dc9Wc0GboLeHd7GogqBno6eurQ7ZxjlLZj+edwo="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "3.119.4",
-    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
+    "version": "4.159.0",
+    "hash": "sha256-oudhN3DC5mFYG5U/KJ4jj5dWrB2pU88INv4dLA2SNBA="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "3.119.1",
-    "hash": "sha256-0QJGcO91MWLSeQpE4ZNn/KUVoHRcrPeDbKklxCVB00o="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "3.119.4",
-    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
+    "version": "4.159.0",
+    "hash": "sha256-LXJs07d0Xw1TrHq9XJATusQyktf94ms2gxArCMIAbo8="
   },
   {
     "pname": "SkiaSharp.NativeAssets.WebAssembly",
@@ -316,33 +331,48 @@
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "3.119.1",
-    "hash": "sha256-ySPkn8SrShOqhihC33EJ4HJt9desDISC4gAI4FQBi2U="
+    "version": "4.159.0",
+    "hash": "sha256-oM3zIwr8ysUgDrSpgsnfsgO1mWBuB6MH9VVPmMyHa3Q="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "3.119.4",
-    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
+    "pname": "Splat",
+    "version": "22.0.1",
+    "hash": "sha256-ZPx8h8EobkY1k2sLx6R4lkvG2jnfBdrmwMlp8tMum5s="
   },
   {
     "pname": "Splat",
-    "version": "21.0.0",
-    "hash": "sha256-gTP/N1Hnvjyoah+z9CdOWpyZh4Dd2Knw/yEmVe8dhq8="
+    "version": "22.1.0",
+    "hash": "sha256-h5u+0ZZ5BdAQp2NwR1Ta22jbxO+bJlIj5cVvts2+KOI="
+  },
+  {
+    "pname": "Splat.Builder",
+    "version": "22.0.1",
+    "hash": "sha256-xU+HH9csKSNTuJaNsKWFys40qslIWUM5yp0yuhvKxWU="
   },
   {
     "pname": "Splat.Builder",
-    "version": "21.0.0",
-    "hash": "sha256-UC9spqAuxUQuTO9sZmVfidBxjcTvabz+UyNR5MrrtEg="
+    "version": "22.1.0",
+    "hash": "sha256-KuER86iBFrTMGdHLyMYXFAbwUt7Bo4BReNS5twQvFWs="
   },
   {
     "pname": "Splat.Core",
-    "version": "21.0.0",
-    "hash": "sha256-GqdOIOTTSUvM7Oo1tZoR0KNXj8tJc5q6LvMJZVY8jIM="
+    "version": "22.1.0",
+    "hash": "sha256-i9j2aUJZJA5BjBApYSSv18eVgP1X0yDlBkki9SgTk10="
+  },
+  {
+    "pname": "Splat.Logging",
+    "version": "22.0.1",
+    "hash": "sha256-e7+v1rSQVYfp6Ri+8pBT4Z1AcQTemtgwfgOn4hwOdE0="
   },
   {
     "pname": "Splat.Logging",
-    "version": "21.0.0",
-    "hash": "sha256-8MUjMugSQOZmZIwpHkd2MZy9zClpLRd3mSSiybiBGNw="
+    "version": "22.1.0",
+    "hash": "sha256-TLfzDuce6Tz8vUmdDgTgUIZADNnYhvjXTnDDffDbB/E="
+  },
+  {
+    "pname": "SQLite",
+    "version": "3.55.0",
+    "hash": "sha256-lkJnTyoZLjg+znJsR6PBBKuSa4A0hkwwDs3SzLIBJ50="
   },
   {
     "pname": "sqlite-net-e",
@@ -364,21 +394,11 @@
     "version": "3.0.3",
     "hash": "sha256-brVPu6YEBbKtfKrf5PV8sDZZsmlZFgL5Kse6FP01uF0="
   },
-  {
-    "pname": "System.Diagnostics.EventLog",
-    "version": "6.0.0",
-    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
-  },
   {
     "pname": "System.Drawing.Common",
     "version": "6.0.0",
     "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
   },
-  {
-    "pname": "TaskScheduler",
-    "version": "2.12.2",
-    "hash": "sha256-05yC1ufzZrRQU8PxG1EvDsAh0aD8+f4Cg0eLLt0Ljdk="
-  },
   {
     "pname": "Tmds.DBus.Protocol",
     "version": "0.94.1",
@@ -391,8 +411,8 @@
   },
   {
     "pname": "YamlDotNet",
-    "version": "18.1.0",
-    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
+    "version": "18.1.1",
+    "hash": "sha256-3FK+akojVJd2BmFX3X7ZJqmFp5MlcUtt/QVHRSZcROo="
   },
   {
     "pname": "ZXing.Net",
@@ -401,7 +421,7 @@
   },
   {
     "pname": "ZXing.Net.Bindings.SkiaSharp",
-    "version": "0.16.22",
-    "hash": "sha256-WAfHkROShzkMEDkDVtawztHmro+ZiPElDSbLj5pC9xY="
+    "version": "0.16.25",
+    "hash": "sha256-LexczEHX0V+HM87l4IzJiaI99Nsa8MWd/OplrinxXYs="
   }
 ]
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 3b579d24a906..6ced3394a932 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -26,13 +26,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "v2rayn";
-  version = "7.25.6";
+  version = "8.0.6";
 
   src = fetchFromGitHub {
     owner = "2dust";
     repo = "v2rayN";
     tag = finalAttrs.version;
-    hash = "sha256-EsljyeXE1UwGjV6tL8+d8lbZYktnzkzpQkkeuGt9HDg=";
+    hash = "sha256-/jp072MwA6XI4X0tqLpt31+Q56HXjnFOVJS9lHS5zbc=";
     fetchSubmodules = true;
   };
 
