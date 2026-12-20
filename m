From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ps3-disc-dumper: 4.5.2 -> 4.6.0
Date: Sun, 20 Dec 2026 00:12:44 +0000
Message-ID: <604862.patch.2c9872555fab@nixpkgs.nixlore.dev>
In-Reply-To: <604862@nixpkgs.nixlore.dev>
References: <604862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604862/commits/2c9872555fab3a55938ba6e05221b6b3e141b67b
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/13xforever/ps3-disc-dumper/releases/tag/v4.6.0

(cherry picked from commit 61b371124a0074a063531914f7f5218258e9fbbd)
---
 pkgs/by-name/ps/ps3-disc-dumper/deps.json   | 180 +++++++++++++-------
 pkgs/by-name/ps/ps3-disc-dumper/package.nix |  23 ++-
 2 files changed, 131 insertions(+), 72 deletions(-)

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/deps.json b/pkgs/by-name/ps/ps3-disc-dumper/deps.json
index 89201184cb51..20e6ad06bb59 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/deps.json
+++ b/pkgs/by-name/ps/ps3-disc-dumper/deps.json
@@ -1,128 +1,168 @@
 [
   {
     "pname": "Avalonia",
-    "version": "11.3.22",
-    "hash": "sha256-bV80CsjuLWwWygp1wzNgvtA8K4GQQgNEXtoMSpbsjSc="
+    "version": "12.2.1",
+    "hash": "sha256-Xq/hjYa4V37iPZ5bEsuR3CBcB9gM8N8tB0ACcMrjhH4="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.25547.20250602",
-    "hash": "sha256-LE/lENAHptmz6t3T/AoJwnhpda+xs7PqriNGzdcfg8M="
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
   },
   {
     "pname": "Avalonia.BuildServices",
-    "version": "11.3.2",
-    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "12.1.0",
+    "hash": "sha256-oq1powrap87bypo0K2APlecS1AGxS/9s4MGAlyLLVpo="
+  },
+  {
+    "pname": "Avalonia.Controls.DataGrid",
+    "version": "12.1.0",
+    "hash": "sha256-ivrjda3meZJMpoCglss5cYXxeldsR8li76tILwNQO/g="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "11.3.22",
-    "hash": "sha256-exGUplIWkvYlQHInN1H+zbA0iqDL5klSJ2+2AtsOXV4="
+    "version": "12.2.1",
+    "hash": "sha256-wqA10ZOzkRiKizs6HZQQWYJq8uAPmh8i1WFhLbRPP4c="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "11.3.22",
-    "hash": "sha256-vF8ooh0KJDUH/u9Ap2kxGoy0byiNvS2FOxsz37O1Sf0="
+    "version": "12.2.1",
+    "hash": "sha256-8VQC0OWqb+zGH0clGkBid97wOpdEDlx6tF+fO94cRr4="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "11.3.22",
-    "hash": "sha256-GVTGsjJxJZysevISUqey0L4mA6junygbYf0ikPWDoSU="
+    "version": "12.2.1",
+    "hash": "sha256-GE6MERQx0F0ZpMPpXwCdPumuHLyQHv9H5IZZjky63bQ="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop.AtSpi",
+    "version": "12.2.1",
+    "hash": "sha256-Xfvt8otXb/D7x27qN1Y51PU57KnSLL855IDrOfgswlw="
+  },
+  {
+    "pname": "Avalonia.HarfBuzz",
+    "version": "12.2.1",
+    "hash": "sha256-Oqb+8itsd7Gwsap+l9sYZGFdYlm+5VrLRJQ8+/avCiY="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "11.3.22",
-    "hash": "sha256-srhFjYlg7inKXfLjOsFzpbO3pJyesou7eFaJn0uZxYQ="
+    "version": "12.2.1",
+    "hash": "sha256-sugP36Hla1GwhxqeDWtTAAeBSmROeaaX0TkF0lyDNGo="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "12.1.0",
+    "hash": "sha256-PXrrCyFLIdrcEnNUz2ZzjFjs65hVaxEm5h/ux8tOo0k="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "11.3.22",
-    "hash": "sha256-UZHrMfKqWvisq3TzmoiC6Ly80m/uBSwFqZrpJzjULzw="
+    "version": "12.2.1",
+    "hash": "sha256-rybohX1rsTD4HJ2E+ajxzLRqrupzbGhpQzRTUXE4QoE="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "11.3.22",
-    "hash": "sha256-xQcmzS7XSQiSvIwwyg8Q9gLTLyduO2kwZYs89Mrq9t4="
+    "version": "12.1.0",
+    "hash": "sha256-6f/isIqnWUCEeWlfooN32tkbi78DKdBBuTka70br9U4="
   },
   {
-    "pname": "Avalonia.Themes.Fluent",
-    "version": "11.3.22",
-    "hash": "sha256-bOYYnO8sFSoyqKFIrX8kAXUoyPHCvcK7CekM5wXFHWQ="
+    "pname": "Avalonia.Skia",
+    "version": "12.2.1",
+    "hash": "sha256-8tBzJTxn9267xM7nSQ4rBkSsdtikgI6SsX7FvAJ7rzA="
+  },
+  {
+    "pname": "Avalonia.Wayland",
+    "version": "12.2.1",
+    "hash": "sha256-Ehx49SuJjMKr+4WNEK16DvhWV3f3+YBfaXDnQ+EDjfI="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "11.3.22",
-    "hash": "sha256-y29Pb/nAlh+IW+4AI1xnMrlJrj2Qe57cNZQYoaCLLT0="
+    "version": "12.2.1",
+    "hash": "sha256-rGK0l1H+yYCEkb96Vqrti3Z5Eb6i13MB5/K/7ZnOZpk="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "11.3.22",
-    "hash": "sha256-OURvkW5iYuTJpaQPGzJX+Mkj7e+s6fq5MEcJZTJGrjc="
+    "version": "12.2.1",
+    "hash": "sha256-MQVgq2eprf15dTweJzKl4Skl5h24oNJeBGPBCXfNXDE="
   },
   {
     "pname": "CommunityToolkit.Mvvm",
     "version": "8.4.2",
     "hash": "sha256-jLS1vo6V+fHsJs80HYT77oJE6IEC68fIgkLpYODjWAU="
   },
+  {
+    "pname": "FluentAvaloniaUI",
+    "version": "3.1.0",
+    "hash": "sha256-ETh0jQX+KS9VxR3ZZiU9T0QlZzFiVGF8g7X29bGrPZs="
+  },
   {
     "pname": "HarfBuzzSharp",
-    "version": "8.3.1.1",
-    "hash": "sha256-614yv6bK9ynhdUnvW4wIkgpBe2sqTh28U9cDZzdhPc0="
+    "version": "8.3.1.3",
+    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "8.3.1.1",
-    "hash": "sha256-sBbez6fc9axVcsBbIHbpQh/MM5NHlMJgSu6FyuZzVyU="
+    "version": "8.3.1.3",
+    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "8.3.1.1",
-    "hash": "sha256-hK20KbX2OpewIO5qG5gWw5Ih6GoLcIDgFOqCJIjXR/Q="
+    "version": "8.3.1.3",
+    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
-    "version": "8.3.1.1",
-    "hash": "sha256-mLKoLqI47ZHXqTMLwP1UCm7faDptUfQukNvdq6w/xxw="
+    "version": "8.3.1.3",
+    "hash": "sha256-arBiI82fXPjAqftqnG7Wc3BRzZ6+vKd7b58vQSWJVk0="
   },
   {
     "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "8.3.1.1",
-    "hash": "sha256-Um4iwLdz9XtaDSAsthNZdev6dMiy7OBoHOrorMrMYyo="
+    "version": "8.3.1.3",
+    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
   },
   {
     "pname": "LTRData.DiscUtils.Core",
-    "version": "1.0.90",
-    "hash": "sha256-ZolNjN/DAj/w/Vr6k2BfoiXj5C3bYP5kPsl1pdsKm0k="
+    "version": "1.0.91",
+    "hash": "sha256-1bWib8UesNmpCG4vzu7v1At2FycNhaHMrQkWIr3bX6E="
   },
   {
     "pname": "LTRData.DiscUtils.Iso9660",
-    "version": "1.0.90",
-    "hash": "sha256-Y/UMYQ0z8+Ln1HL458/K0YFAhXLfyBUhR4+KkiIb1a0="
+    "version": "1.0.91",
+    "hash": "sha256-J4PO5iJlnR3LhGbXZf9wWyar/Aufnm+2Tv7lgCZ+S9U="
   },
   {
     "pname": "LTRData.DiscUtils.OpticalDisk",
-    "version": "1.0.90",
-    "hash": "sha256-uwu5exLG3ueOrkM+jQRNmM66Toz5totiMSrLbmqiZI8="
+    "version": "1.0.91",
+    "hash": "sha256-vVXjChXN2EveTRBLFB9sF0mbuznOuhMM/0Nw8yQTabM="
   },
   {
     "pname": "LTRData.DiscUtils.Streams",
-    "version": "1.0.90",
-    "hash": "sha256-A0Um7CeX97ovYJDX+r2eqaN/zcGEgkSE5E7KaguBDmk="
+    "version": "1.0.91",
+    "hash": "sha256-wURtvav3xczO0uSvtpcmGgnyh3ttEKnxHXgerttC86M="
   },
   {
     "pname": "LTRData.DiscUtils.Udf",
-    "version": "1.0.90",
-    "hash": "sha256-i989IxLJjFbT6dFNZwUrQHSUZvsOD54kqHb2uGpRQMc="
+    "version": "1.0.91",
+    "hash": "sha256-4hV9bFS0RQevdY3yUoQY4GKpOuo6gzAQfXM39NGQOzs="
   },
   {
     "pname": "LTRData.Extensions",
-    "version": "1.0.23",
-    "hash": "sha256-dSx4zCpphDmaQThuy+WpDb/0cVPv7gwkt+yM2j1Zmbs="
+    "version": "1.0.24",
+    "hash": "sha256-uuHvVOVjc7p9gw53LcXyag6CcDdrFju0u025CHwND+I="
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.0",
-    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+    "version": "0.11.6",
+    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
   {
     "pname": "Microsoft.AspNet.WebApi.Client",
@@ -144,44 +184,54 @@
     "version": "1.0.2",
     "hash": "sha256-ZUj6YFSMZp5CZtXiamw49eZmbp1iYBuNsIKNnjxcRzA="
   },
+  {
+    "pname": "NWayland",
+    "version": "0.11.0",
+    "hash": "sha256-6I5F9aYQCP7JWsNMCkvUCYvsp20Gn+eYNO2ySuKUuhY="
+  },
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
     "pname": "System.IO.Hashing",
-    "version": "10.0.13",
-    "hash": "sha256-UudWV2IQhjERtHAWD7oUcu4q2b1pOPzAOcsH7xdYszQ="
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
+  },
+  {
+    "pname": "Tmds.DBus.Generator",
+    "version": "0.95.3",
+    "hash": "sha256-58yYBjb8DGcb4k1jopnJvFUhkQ1PhgcGTcWzrCGsDLo="
   },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.92.0",
-    "hash": "sha256-WZSB9eqSOIzsBfnpOJDIIopIhNxAH+UcZuD6W94PIN4="
+    "version": "0.95.2",
+    "hash": "sha256-6aDaOhzL6sIUzJGgzyg4Pu/hLR3AzHnVyPUIZdYqYTU="
   },
   {
     "pname": "WmiLight",
-    "version": "7.3.0",
-    "hash": "sha256-lz+G0VAaCjkEo57VlqZBErdX+xfUgfJTOVM7sQUmO1U="
+    "version": "7.4.0",
+    "hash": "sha256-poAaR8bgLjTw4J28wP4Xr5fgqAdrYWw1iKaZUfwtS2A="
   }
 ]
diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index fac73a374da8..672d720ba494 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -2,33 +2,42 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
-  zlib,
-  openssl,
+  dbus,
   dotnetCorePackages,
+  libGL,
+  libxkbcommon,
   nix-update-script,
+  openssl,
+  wayland,
+  zlib,
 }:
 
 buildDotnetModule rec {
   pname = "ps3-disc-dumper";
-  version = "4.5.2";
+  version = "4.6.0";
 
   src = fetchFromGitHub {
     owner = "13xforever";
     repo = "ps3-disc-dumper";
     tag = "v${version}";
-    hash = "sha256-Lf/8Lk8T4qVfgOMXpa7uVm4bjm7sJHFHVty3xIwStOc=";
+    hash = "sha256-GAqZNecXgvW7N5sdS/PNH7R0qa4ufJUOplu79HLXIpg=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.sdk_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+  dotnet-runtime = dotnetCorePackages.sdk_11_0;
   dotnetRestoreFlags = [ "-p:Configuration=${buildType}" ];
   buildType = "Linux";
   projectFile = "UI.Avalonia/UI.Avalonia.csproj";
   nugetDeps = ./deps.json;
 
+  # dlopen'd by Avalonia
   runtimeDeps = [
-    zlib
+    dbus
+    libGL
+    libxkbcommon
     openssl
+    wayland
+    zlib
   ];
 
   passthru.updateScript = nix-update-script {
