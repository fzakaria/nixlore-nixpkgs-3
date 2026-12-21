From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ss14-launcher: 0.40.4 -> 0.41.1
Date: Mon, 21 Dec 2026 14:17:34 +0000
Message-ID: <605560.patch.08a3747f402a@nixpkgs.nixlore.dev>
In-Reply-To: <605560@nixpkgs.nixlore.dev>
References: <605560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605560/commits/08a3747f402aa6498421f44378d6e0192e442c8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04d11fc9231b7581e51e3d8cbadff9aa761134b7)
---
 pkgs/by-name/ss/ss14-launcher/deps.json   | 292 ++++++++++++----------
 pkgs/by-name/ss/ss14-launcher/package.nix |   4 +-
 2 files changed, 168 insertions(+), 128 deletions(-)

diff --git a/pkgs/by-name/ss/ss14-launcher/deps.json b/pkgs/by-name/ss/ss14-launcher/deps.json
index 297016604a97..be3c1c123aa0 100644
--- a/pkgs/by-name/ss/ss14-launcher/deps.json
+++ b/pkgs/by-name/ss/ss14-launcher/deps.json
@@ -1,43 +1,48 @@
 [
   {
     "pname": "Avalonia",
-    "version": "11.2.4",
-    "hash": "sha256-CcdWUxqd43A4KeY1K4T5M6R1M0zuwdwyd5Qh/BAlNT4="
+    "version": "12.1.5",
+    "hash": "sha256-PdMHkX1RQQZscS6OtCISf/6xe4z+hP/BUEmKPvMD8BU="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.22045.20230930",
-    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
   },
   {
     "pname": "Avalonia.BuildServices",
-    "version": "0.0.31",
-    "hash": "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA="
+    "version": "11.3.2",
+    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.2.4",
-    "hash": "sha256-21Wfb4p0dCevw8Iu/Fchngt1teAnBaxEWgiUpFkerTo="
-  },
-  {
-    "pname": "Avalonia.Controls.DataGrid",
-    "version": "11.2.4",
-    "hash": "sha256-fqQBKzHcL0CwuOQ90Gp+UUZZP9OQ9U6H41bvikxQJpo="
+    "version": "11.3.22",
+    "hash": "sha256-YNd6nxOCo+DkKXiZ179lyj3+UaxegsGljEOqmTjImHw="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "11.2.4",
-    "hash": "sha256-WKTOx7RNSb0fOMg5Za4j+u9DwKXDqVzHwQCEXSm7TFo="
+    "version": "12.1.5",
+    "hash": "sha256-MZw2pxoBqscwVvjJqNi5xcA8eS8BAZBJ2/Q+sfCyvYY="
   },
   {
     "pname": "Avalonia.Diagnostics",
-    "version": "11.2.4",
-    "hash": "sha256-MUSfRXeJ1bstO2rTqWWCQyVq2EpjM5b5bxe0KxVAEU4="
+    "version": "11.3.22",
+    "hash": "sha256-ItdTNiAbNHihGwbs3Njba3U9dcqoXrxMiZjyvURLMWI="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "11.2.4",
-    "hash": "sha256-lw8YFXR/pn0awFvFW+OhjZ2LbHonL6zwqLIz+pQp+Sk="
+    "version": "12.1.5",
+    "hash": "sha256-wqBU8t7+WkjWfmGf6iVCSu4MYPTO3JU44KpQiIBwATs="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop.AtSpi",
+    "version": "12.1.5",
+    "hash": "sha256-RFn/83HxFam++51qwDfXSGsyvVKC6cssfke11mokaic="
+  },
+  {
+    "pname": "Avalonia.HarfBuzz",
+    "version": "12.1.5",
+    "hash": "sha256-mejcypVHxLm7gEuTk7jt/NWw/Ay4kZqhkmo3Zc4CPAA="
   },
   {
     "pname": "Avalonia.Markup.Xaml.Loader",
@@ -46,48 +51,53 @@
   },
   {
     "pname": "Avalonia.Native",
-    "version": "11.2.4",
-    "hash": "sha256-MvxivGjYerXcr70JpWe9CCXO6MU9QQgCkmZfjZCFdJM="
+    "version": "12.1.5",
+    "hash": "sha256-iqHdV5H+4SdgfgksVDmSYY9FtEaVJi8AU74PNvtYnq8="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "11.2.4",
-    "hash": "sha256-mKQVqtzxnZu6p64ZxIHXKSIw3AxAFjhmrxCc5/1VXfc="
+    "version": "11.3.22",
+    "hash": "sha256-UZHrMfKqWvisq3TzmoiC6Ly80m/uBSwFqZrpJzjULzw="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "12.1.5",
+    "hash": "sha256-Xu2ws+Vyp9wFczQr/YNGtbxtILB6jJh/ZB7kqmuXPOw="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "11.2.4",
-    "hash": "sha256-82UQGuCl5hN5kdA3Uz7hptpNnG1EPlSB6k/a6XPSuXI="
+    "version": "12.1.5",
+    "hash": "sha256-H2P/gMPq0/jZznAnRTezow46t3hramnWieDm0AR+/PE="
   },
   {
     "pname": "Avalonia.Themes.Simple",
-    "version": "11.2.4",
-    "hash": "sha256-rnF2/bzN8AuOFlsuekOxlu+uLI7n1kIAmC36FFXMKak="
+    "version": "12.1.5",
+    "hash": "sha256-FA8C+K6tWCR5vnru0rAAxzD5sdN9d2WjxVMgYy58DDs="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "11.2.4",
-    "hash": "sha256-LJSKiLbdof8qouQhN7pY1RkMOb09IiAu/nrJFR2OybY="
+    "version": "12.1.5",
+    "hash": "sha256-TgPLcEFzBCcyruC9mIys9t5sk2qLDK46OZhQNsub0KE="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "11.2.4",
-    "hash": "sha256-qty8D2/HlZz/7MiEhuagjlKlooDoW3fow5yJY5oX4Uk="
+    "version": "12.1.5",
+    "hash": "sha256-1TOib6DPT5i3iTL0Db33dEGdEH/1FV/fN6K6Dk3sjD0="
   },
   {
     "pname": "CodeHollow.FeedReader",
-    "version": "1.2.6",
-    "hash": "sha256-uw58N3j/ZsBmBaYeXrSwg6f4ObWChM2GduwAzmNDiak="
+    "version": "2.1.1",
+    "hash": "sha256-O3Uzx3eNYQShxEAB0SQ4KYq/ZcH8B0c6sJFEH27IGyo="
   },
   {
     "pname": "Dapper",
-    "version": "2.0.123",
-    "hash": "sha256-Ic3pMHtq5jF94tPi8l5MFDGyLnEZYofcqxbH5yDLHZY="
+    "version": "2.1.89",
+    "hash": "sha256-NJlK2Rg5N0+KH3mKTHngFsylHqJd42csa5HtEXZjI+8="
   },
   {
     "pname": "DynamicData",
-    "version": "8.4.1",
-    "hash": "sha256-r+haH5VlmZFJTEJ3UedsYybw+oddn/CSvfm6x7PrrQ4="
+    "version": "9.5.0",
+    "hash": "sha256-CLMhi0YqMQH7lL22+Cc/MoayafDyxrY3R1ZU8PfXDXQ="
   },
   {
     "pname": "Fody",
@@ -96,88 +106,88 @@
   },
   {
     "pname": "HarfBuzzSharp",
-    "version": "7.3.0.3",
-    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+    "version": "8.3.1.3",
+    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "7.3.0.3",
-    "hash": "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM="
+    "version": "8.3.1.3",
+    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "7.3.0.3",
-    "hash": "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w="
+    "version": "8.3.1.3",
+    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
-    "version": "7.3.0.3",
-    "hash": "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I="
+    "version": "8.3.1.3",
+    "hash": "sha256-arBiI82fXPjAqftqnG7Wc3BRzZ6+vKd7b58vQSWJVk0="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "7.3.0.3",
-    "hash": "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I="
+    "version": "8.3.1.3",
+    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
   },
   {
     "pname": "HotAvalonia",
-    "version": "3.0.0",
-    "hash": "sha256-Y4XM1tvillcGh7Xa5ilDVIr7Inyod3fXPtu+d/LEay8="
+    "version": "3.1.5",
+    "hash": "sha256-TMahveJjt0u7TcUrPJrTlriCrcq++TTc1sQwHw5Kxkc="
   },
   {
     "pname": "HotAvalonia.Core",
-    "version": "3.0.0",
-    "hash": "sha256-4yICwumuV1DenqjiJ6B4ULE++c6JWHcQSfdLXoNH618="
+    "version": "3.1.5",
+    "hash": "sha256-S4JY4oOUkbjP9i7JIK/q7RhxGrhTk0Hfjzz8PWWPZNY="
   },
   {
     "pname": "HotAvalonia.Extensions",
-    "version": "3.0.0",
-    "hash": "sha256-nnn2uHkul8+73FtR3qpYA3knITG8TFKOWixmuFGAprM="
+    "version": "3.1.5",
+    "hash": "sha256-KnOa2lk04lhSA06NEqWy5kd58aQ54NKPg/+DQ1faBJM="
   },
   {
     "pname": "HotAvalonia.Fody",
-    "version": "3.0.0",
-    "hash": "sha256-5lLLAakzPRc8HKnabMmp7Vg9zfxHxzYgR926IPeFH0A="
+    "version": "3.1.5",
+    "hash": "sha256-aJozwL9VBPoNkj2tYwJAOBfIjPQxh8gjNGVMDB3brY4="
   },
   {
     "pname": "JetBrains.Annotations",
-    "version": "2023.2.0-eap3",
-    "hash": "sha256-s+SCNDcc8ZHFQXwXte0dfI9NOmqFUQK2IjBA0atT04k="
+    "version": "2026.2.0",
+    "hash": "sha256-409CskrdaICXUplGs9sNplfTJfYElllVwIQwoDWfdmk="
   },
   {
     "pname": "libsodium",
-    "version": "1.0.20.1",
-    "hash": "sha256-wd/z31FRbcaVGrogSNVjefEYWjNxTGzQd04DOlY1PFE="
+    "version": "1.0.22",
+    "hash": "sha256-9m6sMepBPB1dBotGreEdMpXIbsnWzSn/FYuljvUdtRo="
   },
   {
     "pname": "Linguini.Bundle",
-    "version": "0.8.1",
-    "hash": "sha256-SirB65XjhxBkS+OERZP1e+6l2xZl9DFLz2ST5k2x9tw="
+    "version": "0.11.0",
+    "hash": "sha256-/jmZwCsAZY+YrwSJVK5jLYmdJ0i9bPHP8W+IC3Y+mxI="
   },
   {
     "pname": "Linguini.Shared",
-    "version": "0.8.0",
-    "hash": "sha256-BnCgq61zLy6MMG6gNnZiIOjJNy/So1DPUsdR83m5ACM="
+    "version": "0.10.1",
+    "hash": "sha256-reuBX6x4bMXLy6Fc+F5cwhYfgftl4Aisz3u5qWXJUUw="
   },
   {
     "pname": "Linguini.Syntax",
-    "version": "0.8.0",
-    "hash": "sha256-x5PIdYJVCvIJxsDRP0GZ1PUbAPJl6K4i+K/LNpNE1D0="
+    "version": "0.10.2",
+    "hash": "sha256-StiBDZN/QlwU2X9oomF4tvS74U+LtaEWt6al0nrM1ho="
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.0",
-    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+    "version": "0.11.6",
+    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "7.0.4",
-    "hash": "sha256-+8pB6kjwp5dNxKZ54zM7xqWSkzQYRiB8AIw2JBeSDlY="
+    "version": "10.0.14",
+    "hash": "sha256-3wgo44YaHgJAyaPsGJHNwZQs3Ee2HI0vs2ziVC8CsJI="
   },
   {
     "pname": "Microsoft.NET.ILLink.Tasks",
-    "version": "8.0.0",
-    "hash": "sha256-BAbtucZQvBgbiJ51UAL/Ilx+dz96LpWmfjnnNGlcw48="
+    "version": "10.0.14",
+    "hash": "sha256-4qcbMrXBNdwrDIfqj7psnmdzMuAL+Vn7zc7SObglt1w="
   },
   {
     "pname": "Microsoft.Toolkit.Mvvm",
@@ -191,23 +201,28 @@
   },
   {
     "pname": "NSec.Cryptography",
-    "version": "25.4.0",
-    "hash": "sha256-jwsuS+Kp+sD31S41tTHv/zkFqnzxnGOEty2iZVmBb6E="
+    "version": "26.4.0",
+    "hash": "sha256-uALH4P3UZHlLZNTzhHPt3UgX8Ew1y5eMr7xmg3dHDuc="
+  },
+  {
+    "pname": "ReactiveUI.Disposables",
+    "version": "7.1.0",
+    "hash": "sha256-kJCbzrNwkrYHfVMMlDr0mnxlgs48JHnxKNtOzx583t8="
   },
   {
     "pname": "Robust.Natives",
-    "version": "0.2.5",
-    "hash": "sha256-XHTGa14j5A/rycs7Y7iEOmDFpbyG8abVH0pBYmvtk00="
+    "version": "0.2.7",
+    "hash": "sha256-4F+dG2YWc5ssCjupeJpGUmPyVMM5sU6MHCiYyuOkkL8="
   },
   {
     "pname": "Robust.Natives.Angle",
-    "version": "0.1.1-chromium4758",
-    "hash": "sha256-UGVYx1AZ0K/vzApEshxNQinx7jg43WAMB1lf0yRtnis="
+    "version": "0.2.2-chromium8129",
+    "hash": "sha256-Cluo3Rei3DArIKBdwsvI+XwuQeuSv4c6zWk2roXzQu0="
   },
   {
     "pname": "Robust.Natives.Fluidsynth",
-    "version": "0.2.1-fluidsynth2.4.6",
-    "hash": "sha256-M5YcA5vwSABOz39WMy35wEiZ0Qkmtv6Om/tveYH67dA="
+    "version": "0.2.2-fluidsynth2.6.1",
+    "hash": "sha256-ZRAcrV3KygUwKNMBlIGzITUDSgiyWXnJa3oLqAiDTrU="
   },
   {
     "pname": "Robust.Natives.Freetype",
@@ -216,18 +231,18 @@
   },
   {
     "pname": "Robust.Natives.Glfw",
-    "version": "0.2.1",
-    "hash": "sha256-aT3hgPrrgoiwrysTWluE57siQ8WF/wH9BLcTErORJgE="
+    "version": "0.2.2",
+    "hash": "sha256-Ep/NeW0Zfm2HzhcWHNjjQLE11OaRyZlTNsh7ILwIV3o="
   },
   {
     "pname": "Robust.Natives.OpenAL",
-    "version": "0.2.1-openal1.24.3",
-    "hash": "sha256-YTv/uWovpVTF9/IM0IvAlIO0bZxt91MV7DtynJmXSYM="
+    "version": "0.2.2-openal1.25.2",
+    "hash": "sha256-Iw/qULJogyMqdmuKrqe77Fa5yjPGT06bFrITJe98u4c="
   },
   {
     "pname": "Robust.Natives.Sdl3",
-    "version": "0.1.3-sdl3.4.8",
-    "hash": "sha256-jPwa4krPM9I3zbYtWcs4JIOBDlolNKZSUfioo+X1c/k="
+    "version": "0.1.3-sdl3.4.18",
+    "hash": "sha256-4USIIRx3loBYv8m/Dy4c9hUBCdF9nerodbcUvx6ywFU="
   },
   {
     "pname": "Robust.Natives.Swnfd",
@@ -246,18 +261,18 @@
   },
   {
     "pname": "Serilog",
-    "version": "2.12.0",
-    "hash": "sha256-JD+ud+CFoLGdYGasTWKTxx5PYj2W5pBv2lMybBK7HVM="
+    "version": "4.4.0",
+    "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
   },
   {
     "pname": "Serilog.Sinks.Console",
-    "version": "4.1.0",
-    "hash": "sha256-MXIj6YJ4GQbUS8553InMUZPPEfr8h33q2GtAhyu88+Y="
+    "version": "6.1.1",
+    "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
   },
   {
     "pname": "Serilog.Sinks.File",
-    "version": "5.0.0",
-    "hash": "sha256-GKy9hwOdlu2W0Rw8LiPyEwus+sDtSOTl8a5l9uqz+SQ="
+    "version": "7.0.0",
+    "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
   },
   {
     "pname": "SharpZstd.Interop",
@@ -266,87 +281,112 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "2.88.9",
-    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+    "version": "3.119.4",
+    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "2.88.9",
-    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
+    "version": "3.119.4",
+    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "2.88.9",
-    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+    "version": "3.119.4",
+    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
   },
   {
     "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "2.88.9",
-    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
+    "version": "3.119.4",
+    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "2.88.9",
-    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+    "version": "3.119.4",
+    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
   },
   {
     "pname": "SpaceWizards.Sodium",
-    "version": "0.2.1",
-    "hash": "sha256-1x10ZvfWf1VGQM87c3Hc7ue9ibhslA1P2zE29FylOhU="
+    "version": "0.3.0",
+    "hash": "sha256-InXPP3Wvz1Rt2VAdXGSZc+L5PoAgG3ZTVfH9YniQ49k="
   },
   {
     "pname": "SpaceWizards.Sodium.Interop",
-    "version": "1.0.18-beta4",
-    "hash": "sha256-dvPwT6owmBRYZT3UhOd9xBWtVF4C2+Woa7t18Y+IqfA="
+    "version": "1.1.0",
+    "hash": "sha256-KRMuwFnXLhO/QJEeGziPo4HbbOMi12e2+sv37eZbASw="
   },
   {
     "pname": "Splat",
-    "version": "15.3.1",
-    "hash": "sha256-1MlkqywOtLr5TbQ+zAqzw0l92LK9+9h2+sJgmfV32RU="
+    "version": "21.0.0",
+    "hash": "sha256-gTP/N1Hnvjyoah+z9CdOWpyZh4Dd2Knw/yEmVe8dhq8="
+  },
+  {
+    "pname": "Splat.Builder",
+    "version": "21.0.0",
+    "hash": "sha256-UC9spqAuxUQuTO9sZmVfidBxjcTvabz+UyNR5MrrtEg="
+  },
+  {
+    "pname": "Splat.Core",
+    "version": "21.0.0",
+    "hash": "sha256-GqdOIOTTSUvM7Oo1tZoR0KNXj8tJc5q6LvMJZVY8jIM="
+  },
+  {
+    "pname": "Splat.Logging",
+    "version": "21.0.0",
+    "hash": "sha256-8MUjMugSQOZmZIwpHkd2MZy9zClpLRd3mSSiybiBGNw="
+  },
+  {
+    "pname": "SQLite",
+    "version": "3.53.4",
+    "hash": "sha256-VkHrWOiEKf1z0J/ClL2qYQpumQmfQUHekSpeSqbXc8o="
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.4",
-    "hash": "sha256-4IHC1KMcKOKHKLlf+/TIAVCQCdEDhPQw5+FUlujVDWo="
+    "version": "3.0.5",
+    "hash": "sha256-4yXOYahryjgfvTVIcmRIHhxqOWY1Rv7IIDX6ZhGYwqE="
+  },
+  {
+    "pname": "SQLitePCLRaw.config.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-HDkIERpKFOiYg5g2vqnE2jkO3GabKXxATekkIqvuOrE="
   },
   {
     "pname": "SQLitePCLRaw.core",
-    "version": "2.1.4",
-    "hash": "sha256-jSI3SIE/HBLEvM+IzhfnAS0QU+JQzIokC/lGLNLvUyU="
+    "version": "2.1.13",
+    "hash": "sha256-2T1ferP4ZMR3IqLZAEjDGhqsdD4VPYe59KB1ie4vna8="
   },
   {
-    "pname": "SQLitePCLRaw.lib.e_sqlite3",
-    "version": "2.1.4",
-    "hash": "sha256-dk7eEcw+lgpZuWdZn2794hQ6GHDeIfCRNGSysPUsiIY="
+    "pname": "SQLitePCLRaw.core",
+    "version": "3.0.5",
+    "hash": "sha256-dHa0uOBn2IxMtZijGJO1EQN7iOBcKNUk9LRDP+n2kEg="
   },
   {
     "pname": "SQLitePCLRaw.provider.e_sqlite3",
-    "version": "2.1.4",
-    "hash": "sha256-Zdj676VT6j6k9ZCL2hYVl4F8bi4TK/ldvQBPmW0oDi0="
+    "version": "3.0.5",
+    "hash": "sha256-EMbT2qxDK7OC3aBsNeX3/8zjYYeSFBvZFlZSfwbvWyU="
   },
   {
     "pname": "System.Net.Http.WinHttpHandler",
-    "version": "8.0.0",
-    "hash": "sha256-wSK5KtWvlDp8WLNddCmAM66uGyj9/KfJyCh8ht1PD1M="
+    "version": "10.0.14",
+    "hash": "sha256-e4ciOVJgZLEApET2gf9JSwRbHnwo7g56eg44xNOKpZI="
   },
   {
     "pname": "System.Reactive",
-    "version": "6.0.0",
-    "hash": "sha256-hXB18OsiUHSCmRF3unAfdUEcbXVbG6/nZxcyz13oe9Y="
+    "version": "6.1.0",
+    "hash": "sha256-zACYoZmKxHo0qKY8FOVa7jIsw7dN7WjdXdRRV95qY2Y="
   },
   {
     "pname": "TerraFX.Interop.Windows",
-    "version": "10.0.26100.2",
-    "hash": "sha256-dIyetiPHgFg3cXN620ur3O/O3c+7Piw+KKzr88SlpHw="
+    "version": "10.0.26100.6",
+    "hash": "sha256-oC1WDA7w1kVB9adGZh2KDCvJisRcOkw4Cy87wDjh2qc="
   },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.20.0",
-    "hash": "sha256-CRW/tkgsuBiBJfRwou12ozRQsWhHDooeP88E5wWpWJw="
+    "version": "0.94.1",
+    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
   },
   {
     "pname": "YamlDotNet",
-    "version": "13.0.2",
-    "hash": "sha256-aCI7NH5iDAOcQJZNdyArt9ksqfrINreCzV7uFg3bNww="
+    "version": "18.1.0",
+    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
   }
 ]
diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
index 10fe8a1b7a1e..5766d8c31167 100644
--- a/pkgs/by-name/ss/ss14-launcher/package.nix
+++ b/pkgs/by-name/ss/ss14-launcher/package.nix
@@ -37,7 +37,7 @@
   soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
 }:
 let
-  version = "0.40.4";
+  version = "0.41.1";
   buildType = "Release";
 in
 buildDotnetModule {
@@ -49,7 +49,7 @@ buildDotnetModule {
     owner = "space-wizards";
     repo = "SS14.Launcher";
     tag = "v${version}";
-    hash = "sha256-yXgIc3jCeFJ4OdCifIccCO0v20r+EYsDhZZhqC/Vlmc=";
+    hash = "sha256-BnimTkMlCDmdGebX41uMYpNdohf7AmDKjF2bqq0t4Xk=";
     fetchSubmodules = true;
   };
 
