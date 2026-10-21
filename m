From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uvtools: 7.0.3 -> 7.2.1
Date: Wed, 21 Oct 2026 16:21:34 +0000
Message-ID: <576909.patch.185e6c727ebb@nixpkgs.nixlore.dev>
In-Reply-To: <576909@nixpkgs.nixlore.dev>
References: <576909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576909/commits/185e6c727ebbcc28e304a11093c800fe5c230c17
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uv/uvtools/deps.json   | 487 ++++++++++++++++------------
 pkgs/by-name/uv/uvtools/package.nix |  21 +-
 2 files changed, 300 insertions(+), 208 deletions(-)

diff --git a/pkgs/by-name/uv/uvtools/deps.json b/pkgs/by-name/uv/uvtools/deps.json
index 0b4cc07f2e02..f05339763bde 100644
--- a/pkgs/by-name/uv/uvtools/deps.json
+++ b/pkgs/by-name/uv/uvtools/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Avalonia",
-    "version": "12.1.3",
-    "hash": "sha256-3/tmBbAuFEhmyyN2XrWvclU3nrt+3nXPEQZvMkjYNzQ="
+    "version": "12.2.1",
+    "hash": "sha256-Xq/hjYa4V37iPZ5bEsuR3CBcB9gM8N8tB0ACcMrjhH4="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -11,83 +11,83 @@
   },
   {
     "pname": "Avalonia.BuildServices",
-    "version": "11.3.2",
-    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "12.1.3",
-    "hash": "sha256-gNusbpdl2w1h4ENp+K8r+CZ0jNLLrTLlNgpw6lhRnhk="
-  },
-  {
-    "pname": "Avalonia.Controls.DataGrid",
-    "version": "12.1.2",
-    "hash": "sha256-EKv+UnSScgONwbIY9NLTRHyGlK9QTCvXIT/bFP+13Go="
+    "version": "12.2.1",
+    "hash": "sha256-2MP8LVERcjlIXA7Fce9IM2Q2a4Gt97TZBQR/NZWmMOw="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.1.3",
-    "hash": "sha256-y3ZqNYglcHlE0Z8iC9DKkiySEZ3a1wG42M2aJXjMnDs="
+    "version": "12.2.1",
+    "hash": "sha256-wqA10ZOzkRiKizs6HZQQWYJq8uAPmh8i1WFhLbRPP4c="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "12.1.3",
-    "hash": "sha256-9rSwNg8uc1w/5Pzuw2fxC6I7U1271HrChMUkUeg5Lko="
+    "version": "12.2.1",
+    "hash": "sha256-8VQC0OWqb+zGH0clGkBid97wOpdEDlx6tF+fO94cRr4="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.3",
-    "hash": "sha256-KUgO49V84mV4sgmKNNFPevnbjmyCndIrpSfmLTh8FHU="
+    "version": "12.2.1",
+    "hash": "sha256-GE6MERQx0F0ZpMPpXwCdPumuHLyQHv9H5IZZjky63bQ="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.3",
-    "hash": "sha256-AZSQga8H29EFuPgJKcEFYcolLv87p04d8m0LCvboXcw="
+    "version": "12.2.1",
+    "hash": "sha256-Xfvt8otXb/D7x27qN1Y51PU57KnSLL855IDrOfgswlw="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.3",
-    "hash": "sha256-a8iP29LyZLjHsy4cjHcVMpCYlfE4P6qDJZQPDRqqtzQ="
+    "version": "12.2.1",
+    "hash": "sha256-Oqb+8itsd7Gwsap+l9sYZGFdYlm+5VrLRJQ8+/avCiY="
+  },
+  {
+    "pname": "Avalonia.Headless",
+    "version": "12.2.1",
+    "hash": "sha256-mZ+Rbgd+av4FrfjbWTziLlKsWZiIFBbMjlJ1fb+Kx3I="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.1.3",
-    "hash": "sha256-Zh+hlPbeeFZHoZ7KaTSVhJb60tDypN2i55H1Zc0siO4="
+    "version": "12.2.1",
+    "hash": "sha256-sugP36Hla1GwhxqeDWtTAAeBSmROeaaX0TkF0lyDNGo="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.3",
-    "hash": "sha256-+JL6fQxCz44Bc5jGoeM1DlMqRt+TsCw4T7oL4/auFpY="
+    "version": "12.2.1",
+    "hash": "sha256-rybohX1rsTD4HJ2E+ajxzLRqrupzbGhpQzRTUXE4QoE="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.1",
-    "hash": "sha256-9oPb5fXc395iy4vuDMdeO5vsldn5JHlso2J72ov6TyU="
+    "version": "12.2.0",
+    "hash": "sha256-lQQyD67iyzhO2b14Kd8mbi7aFfdda39BfJDNQKVKMIo="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.3",
-    "hash": "sha256-4pykG9/rHJQTYWA+LGna9H6pBoFBajEp/QVVlWeIHio="
+    "version": "12.2.1",
+    "hash": "sha256-8tBzJTxn9267xM7nSQ4rBkSsdtikgI6SsX7FvAJ7rzA="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.1.3",
-    "hash": "sha256-ZuMdfXYWi9DNBQ0zJKVJeR3kauCD0TPQzuVfP2UbwbE="
+    "version": "12.2.1",
+    "hash": "sha256-Njc2ebRUO97CCpBZGTdVvVjVmGxRSBDhMHdGHYmeCXo="
   },
   {
     "pname": "Avalonia.Themes.Simple",
-    "version": "12.1.1",
-    "hash": "sha256-08yqLPYRleCNOh1A1GsVmHGjn8QB3F06AM27J+ZD5Gk="
+    "version": "12.2.0",
+    "hash": "sha256-DRKPOZQkIZDAarb8ASryQdQMdJ3PM9J0Pk0WT/cffgM="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.1.3",
-    "hash": "sha256-2I8/64NBvcOiwmIqj66rhdOpSTSgL4JZLmMb5qqUtyk="
+    "version": "12.2.1",
+    "hash": "sha256-rGK0l1H+yYCEkb96Vqrti3Z5Eb6i13MB5/K/7ZnOZpk="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.1.3",
-    "hash": "sha256-pjrYlZ9nVRNpp5A3UVDZOfcqGx60AOFlj+VUbg94hC4="
+    "version": "12.2.1",
+    "hash": "sha256-MQVgq2eprf15dTweJzKl4Skl5h24oNJeBGPBCXfNXDE="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -96,8 +96,8 @@
   },
   {
     "pname": "BinarySerializer",
-    "version": "10.1.0",
-    "hash": "sha256-GcjXcJmagQ03taOTzoiNTzltZ69nr6XwBU1/l3GPj1k="
+    "version": "10.2.1",
+    "hash": "sha256-BEHAecwaCgAKYa4e3yNyxJdaPCBU1mdoN46YmnIrQ+U="
   },
   {
     "pname": "CommunityToolkit.Diagnostics",
@@ -116,33 +116,38 @@
   },
   {
     "pname": "DotNext",
-    "version": "6.8.0",
-    "hash": "sha256-VwAd2tSxnh8vsTiEdusAEUiEq+F5uERYE2Avvoz+fNY="
+    "version": "6.14.1",
+    "hash": "sha256-ToA/XdwRNbUVdq5B48IvDAltdBG5a7Aa+YHVkCexj3g="
+  },
+  {
+    "pname": "DotNext",
+    "version": "6.17.0",
+    "hash": "sha256-s2OvY/+Kp9JBP1oV2RtGzJTqrPw4Dau+UyCntOAieJI="
   },
   {
     "pname": "DotNext.IO",
-    "version": "6.8.0",
-    "hash": "sha256-w1R3X4YOR+qTCGaWY2n4nnzZqQubvocviroSexarBQg="
+    "version": "6.14.1",
+    "hash": "sha256-tbWVdYXVn8Jo/WRl/SMFoiavSF3XayuJ/K4Xr/yTQic="
   },
   {
     "pname": "Emgu.CV",
-    "version": "4.13.0.5924",
-    "hash": "sha256-eqQOx679igyQHBhnJ0J7YnxosaPu7XHod/EQL5xCDfM="
+    "version": "5.1.0.6721",
+    "hash": "sha256-NZigZ8sCJyR9UtEJ4jRpHCvIFg3SAyzhosL9relN3Z4="
   },
   {
     "pname": "EmguExtensions",
-    "version": "0.2.1",
-    "hash": "sha256-qVeC8iUWOpLpbLaSdLT2pOubuKDF+ykyEbm+Dd/2YQs="
+    "version": "0.4.2",
+    "hash": "sha256-Zej7HOCESAgdkQxOJya4P/MxTbGKZccyOJVGXPe968k="
   },
   {
     "pname": "EmguExtensions.Avalonia",
-    "version": "0.2.1",
-    "hash": "sha256-Xy4LUjv3STGYKwOWzt3Y2YyBXEHPO/GpjB1dbP3vZUU="
+    "version": "0.4.2",
+    "hash": "sha256-GOGzA4cdFWqtrTHx38E3v30vneNBeKUw8IzXPqC8aIg="
   },
   {
     "pname": "ExCSS",
-    "version": "4.3.1",
-    "hash": "sha256-nNn5+YEaqKSULhtDsImNEyndU/MHna7VpZNUExmo80o="
+    "version": "4.3.2",
+    "hash": "sha256-lbTVYhePCanRJN5u2J4bHUiwO3dQL6I3NCgQF4dnwSs="
   },
   {
     "pname": "HarfBuzzSharp",
@@ -176,13 +181,13 @@
   },
   {
     "pname": "Markdig",
-    "version": "1.4.0",
-    "hash": "sha256-vdhDU6P0mfmJ8xEbM6zuvZQ0+KBpyos9oqBl8iMOe68="
+    "version": "1.6.0",
+    "hash": "sha256-WkFmiIGyhqpTGtN7XJ1MiL9o2l3xzsnxKPT84I5RC7I="
   },
   {
     "pname": "MarkView.Avalonia",
-    "version": "12.3.0",
-    "hash": "sha256-djroD4U5MNOnxZIYFPAed5Wq9YvH713QH0aMZ3Eiq/Q="
+    "version": "12.5.0",
+    "hash": "sha256-XGAEXTs2JyN7lKef6wSmqijRMRsw2Hiim5L1rzr0Fgk="
   },
   {
     "pname": "Material.Icons",
@@ -196,43 +201,58 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.6",
-    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Ref",
+    "version": "10.0.15",
+    "hash": "sha256-7WZYKkxCnRr0tXPPdpEo1Rd00HnRcF4vg6kNiRW/t7Q="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",
+    "version": "10.0.15",
+    "hash": "sha256-oQj2fkOZ/pktp4mc2eXX0bSFhnXrQGOqaNjsidPAWYc="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
+    "version": "10.0.15",
+    "hash": "sha256-aOnThSyVZw0AHgWwvuZr1Yh++iXGPRIAnweGP5e5eSk="
   },
   {
     "pname": "Microsoft.Build.Tasks.Git",
-    "version": "10.0.401",
-    "hash": "sha256-nGvkY1TljHYGP8Bsx2s1RCti0S1DMSZZcIi9eq6cp9o="
+    "version": "11.0.101",
+    "hash": "sha256-1q052vilbR/6JRJorOD/FLNQ5anh9Ym5r2Oy+IWKM0o="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "5.9.0-1.26328.17",
-    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
+    "version": "5.9.0",
+    "hash": "sha256-Oh/37B3mV4HUfJxgdC9xY6TpzpwJxwHNggLe2aINSZU="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "5.9.0",
-    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
+    "version": "5.12.0",
+    "hash": "sha256-D6W+G7XGmrOEyYIECYtRP+b8qP6DDJbBMYQqdhgJo98="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "5.9.0",
-    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
+    "version": "5.12.0",
+    "hash": "sha256-H2hNtP2hcdo7RxvjQT29G7jOK/lSXPmCaqN6Ws0XGuA="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp.Scripting",
-    "version": "5.9.0",
-    "hash": "sha256-Yf+EY8Hev0S/xMpLwxpqdNu8tExhY/3hsF3bhREUqnk="
+    "version": "5.12.0",
+    "hash": "sha256-nxsZRgBn+ZS5RNERPhyvmsbZmt3hmVr4vUp8uAYsWTI="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Scripting.Common",
-    "version": "5.9.0",
-    "hash": "sha256-BYd3o3nivWsATri8jYGq6yXwlEPYCXnyukZ5T0NLU0U="
+    "version": "5.12.0",
+    "hash": "sha256-5cKjvg9jxJSkKlQ5Xt4BTjWvFpdRcRc1IJxsOfSFv5I="
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.10.1",
-    "hash": "sha256-j6kLSrn2sJA6sUf+tcDAfwI9maDTjU5+xZl7qd+5pEA="
+    "version": "18.13.0",
+    "hash": "sha256-EhuOhvKsGuRUMmmy/BOQ7fApFrhCZP7XPxdoI5VJLA0="
   },
   {
     "pname": "Microsoft.DotNet.PlatformAbstractions",
@@ -240,224 +260,254 @@
     "hash": "sha256-RfM2qXiqdiamPkXr4IDkNc0IZSF9iTZv4uou/E7zNS0="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-RmT6sKxLVriTUzP1nunngByKuW3nxXyztuuBkqWmHFU="
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "9.0.9",
+    "hash": "sha256-0ygY8JLOIKuYFwwdVCtDl8/8fV5IC9JgivfzXsjXXsI="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+    "pname": "Microsoft.IO.RecyclableMemoryStream",
+    "version": "3.0.1",
+    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "9.0.9",
-    "hash": "sha256-0ygY8JLOIKuYFwwdVCtDl8/8fV5IC9JgivfzXsjXXsI="
+    "pname": "Microsoft.IO.RecyclableMemoryStream",
+    "version": "4.0.1",
+    "hash": "sha256-WKEsA5iw/rC5HVhykv/LIWbCQOPNiIjA3UO1BFGdJUA="
   },
   {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.13.0",
+    "hash": "sha256-fSDsPWbFCSgoDymlHlie4277iK0U5s6oIJMfNEUW17g="
   },
   {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
+    "pname": "Microsoft.NETCore.App.Host.linux-arm64",
+    "version": "10.0.15",
+    "hash": "sha256-tAeOJespE8PAHlO6TPo1FeJFkG+OztcTbcEa7OA0Yo0="
   },
   {
-    "pname": "Microsoft.IO.RecyclableMemoryStream",
-    "version": "3.0.1",
-    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
+    "pname": "Microsoft.NETCore.App.Host.linux-x64",
+    "version": "10.0.15",
+    "hash": "sha256-JR6W0HLbbOC6btXL4um2Sv29gHQOEswKlUzDtDRyuPg="
   },
   {
-    "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.10.1",
-    "hash": "sha256-12rO5bWnSE7xdrZg4zgRxu8/M4vUdR46ov0xiz2y/P4="
+    "pname": "Microsoft.NETCore.App.Ref",
+    "version": "10.0.15",
+    "hash": "sha256-cdXEawFFMdMibLcW6CsablQ0rEoVGpQdN+o04eteHI4="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
+    "version": "10.0.15",
+    "hash": "sha256-2WEGVDbXKuSvcQHSt0Diw5QQLol40Rcxcz/9hDd70qY="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
+    "version": "10.0.15",
+    "hash": "sha256-T0gFGriVdZmfQmNAZl8foPdUWCmzMZAqnZk9UT/kozg="
   },
   {
     "pname": "Microsoft.SourceLink.Common",
-    "version": "10.0.401",
-    "hash": "sha256-pMxNSTNnCuTGDP9BW1hz9Z/9iStpGEqu7+T4SX/tpJo="
+    "version": "11.0.101",
+    "hash": "sha256-tqRiX9kQDtwqg5YfcaYvMJubzWY1wrY5yMOMUP3fLpU="
   },
   {
     "pname": "Microsoft.SourceLink.GitHub",
-    "version": "10.0.401",
-    "hash": "sha256-uKCLYg1Nh6g4AkwCkrN8PS6dmKxvzXDsGKQN1KXp7QM="
+    "version": "11.0.101",
+    "hash": "sha256-CPYysvtXjktQIoN0uwkYz7xaTmd2+AOnz3wca0SP1/Y="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.10.1",
-    "hash": "sha256-rtEsNPmOjjL1VCi6CRCLROMsbIia6sv6rGYciKUkbW8="
+    "version": "18.13.0",
+    "hash": "sha256-y8HU1978VOSSNpyrW5TFYrn+uQ+Ijk0UWZYEl6I7vBU="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.10.1",
-    "hash": "sha256-1lLjkHDqSCMGjopGg0KwaNnztQrh/aP7V7E+ydtkgiw="
+    "version": "18.13.0",
+    "hash": "sha256-noEIjcxlGGAoHT8BPRm6P8s1Ek8TRfWxpfKnEpTUas4="
   },
   {
     "pname": "NativeCompressions",
-    "version": "1.0.1",
-    "hash": "sha256-h3516RMy+TiG03vHvuCb1I5o6CFEp7v7LxyzmhgKGxY="
+    "version": "1.3.4",
+    "hash": "sha256-m9GJG3PT78H9tZhXYzxjmcG+EbmXGeJCMmvEOeOswiE="
   },
   {
     "pname": "NativeCompressions.LZ4",
-    "version": "1.0.1",
-    "hash": "sha256-ugD5M4rp2nVbQhCt83SzQHyHw34FxeLKrKZX3tIFc+E="
+    "version": "1.3.4",
+    "hash": "sha256-Q43Fa9QJfMbUYrtUetEdGDJlJlma6tuK7ECXIzGEkSw="
   },
   {
     "pname": "NativeCompressions.LZ4.Core",
-    "version": "1.0.1",
-    "hash": "sha256-frzycQX1Y/xtiA9obwgHqtEvl2FB53SZdG4sy8Sy6pw="
+    "version": "1.3.4",
+    "hash": "sha256-Cctsas/W29Mh++oCQtq0u74YTcPg0xipe7kkKJHTEqQ="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime",
-    "version": "1.0.1",
-    "hash": "sha256-05TPLEaG8STqzzKBrJCQDWLmFLBgln+LYXcC6mWKYJI="
+    "version": "1.3.4",
+    "hash": "sha256-gGSLyFa1se/Q33BXP1dnyOtxoe0OJziifHXqWXuhOLA="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.android-arm",
-    "version": "1.0.1",
-    "hash": "sha256-Lq85qQzgOOyaMzIQvbwQECU6bCoHLfR8HBMn/kE4TEI="
+    "version": "1.3.4",
+    "hash": "sha256-f2wxBTmWi3nu4HGiDIwelqaoXzQEkPkqznrGV3pl2i0="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.android-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-91xJ8bqT6UE398E7ShwLVdSxx2NtoAwc4tMUc+GZPOM="
+    "version": "1.3.4",
+    "hash": "sha256-Jqi/5WGO4Xka6AnYwf12aB0XvNySmYcEObktFAtpZF8="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.android-x64",
-    "version": "1.0.1",
-    "hash": "sha256-oeoeNcD/bzJxE3Sl5j5oeiR9meZcPA5ih2p3gcRAhuU="
+    "version": "1.3.4",
+    "hash": "sha256-Zj9YE9L+gJ2lLUdBxIIFAtM2Xcm/rUR517SymkpdvVg="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.ios-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-JN1rnIzUPkI0xyyTNJ/MtuggQbuWJ9IMWtJ6+1NVX8s="
+    "version": "1.3.4",
+    "hash": "sha256-luGurytvjhfiAoI7zh3wNHdm/5fND0p54AII5zJUTBw="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.ios-x64",
-    "version": "1.0.1",
-    "hash": "sha256-zq4rvRDFyTXUJ9zHseQdNi6StGs6JwHL5zhaIBnIezY="
+    "version": "1.3.4",
+    "hash": "sha256-as/M39X1TygPWzM9//nQF2i3BuqMNq0u/onVwGFMlF8="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.linux-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-oMySWDaOe2VLk8C8icFz44UIVx12Nf3aWx0nbyuiok8="
+    "version": "1.3.4",
+    "hash": "sha256-g5p1NkRqPZ5AFKkPQDbi2Q2DxnEiIpMUiv81MOO8U1k="
+  },
+  {
+    "pname": "NativeCompressions.LZ4.Runtime.linux-musl-arm64",
+    "version": "1.3.4",
+    "hash": "sha256-3BbnmvMo+EEbkS5QOfeL4aJIWC+IUSBM5HNX0rUHhNo="
+  },
+  {
+    "pname": "NativeCompressions.LZ4.Runtime.linux-musl-x64",
+    "version": "1.3.4",
+    "hash": "sha256-gK0/vX0LZRL5SRzrWOHXIOLKrnkHKjoNq0IKfCRAwYQ="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.linux-x64",
-    "version": "1.0.1",
-    "hash": "sha256-uUqH0000dQHKtKVF5/xa71LTiDwQ3+yrc8c1aa2tXdc="
+    "version": "1.3.4",
+    "hash": "sha256-cpaVG62DAdLKB/X+dkqvLlnTt3n2Q/vcJqXH/HHDG8I="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.maccatalyst-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-AF4QnDbt0WFqFiKaFhGTjONZPRkJC6K2uR4HuisAiJ4="
+    "version": "1.3.4",
+    "hash": "sha256-sEckWTYNliu+WAkuYhu6fDInO84+I2aFoBR43ciIUtM="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.maccatalyst-x64",
-    "version": "1.0.1",
-    "hash": "sha256-xvA25D+AZKAgayCS7JxyKsgj1jDIYlbSBygoBDLYX7E="
+    "version": "1.3.4",
+    "hash": "sha256-CRCD5ISM/XpM6c3YvzB9Zc5S/Hu/P2K5xZjop6NMyLM="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.osx-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-LN20o7PtzSlMLm7ROCCMxXo8KQX2RcZ7td3JrnQn7fg="
+    "version": "1.3.4",
+    "hash": "sha256-pTzacDUMcVq5tdu2OqmYSiduKxPzSqq+rXrfgflVHPg="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.osx-x64",
-    "version": "1.0.1",
-    "hash": "sha256-iHpqeJcPMzMHPgyyRlQoeReeNUns6heViPOW9Pm0mtI="
+    "version": "1.3.4",
+    "hash": "sha256-JyjOcS99JNSlp+AXET3Is8uOXIybhLzPEuhlDfsqKT8="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.win-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-26cuWHvUKW5fLyEx9lVSr8UrRvdsyt2L3wy3QB7XX38="
+    "version": "1.3.4",
+    "hash": "sha256-4vpbAY+W0XmBMozxfROFt5ozd7cU0VdV+lu1QnaM0uI="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.win-x64",
-    "version": "1.0.1",
-    "hash": "sha256-YLvSMTpV89Z8CFxO8cfVCgtXM9wcv/8UFWXIC/ZhVVQ="
+    "version": "1.3.4",
+    "hash": "sha256-gZ5LtFkQ94nxOx/CWZt+bTmiLHiwmZ1u8486zN9kdPY="
   },
   {
     "pname": "NativeCompressions.Zstandard",
-    "version": "1.0.1",
-    "hash": "sha256-Qh+DHZkWXu3WRwofOhU4MGNTzSRZrc5IzsIfLq4+2bk="
+    "version": "1.3.4",
+    "hash": "sha256-mRxdAq/ZOVyUif/9Kq8NcWe68VrpIbwDQTfgSlQCS3o="
   },
   {
     "pname": "NativeCompressions.Zstandard.Core",
-    "version": "1.0.1",
-    "hash": "sha256-rr7QciyyI8A2qAL2xzd6BOb5DnB4rG/IeaEEXXbzZeM="
+    "version": "1.3.4",
+    "hash": "sha256-/UOd537kk/IeWFWvXTL+FUA99wk3pKDfWDCUWhLD0oQ="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime",
-    "version": "1.0.1",
-    "hash": "sha256-IqvFqNn43C/DGQNFr/qDDq0f8imyH5Nc1+9CNwaJ8sU="
+    "version": "1.3.4",
+    "hash": "sha256-M5x+m8qyK0FG6R9OvtbYPiKz/9j/6BuBN5YaT2+5YIc="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.android-arm",
-    "version": "1.0.1",
-    "hash": "sha256-Jq9zjLgADx9G07KXQV+JDsB/RpqF+MgIaH4hgT68yNo="
+    "version": "1.3.4",
+    "hash": "sha256-/+5+bP0DC/rgmsghc10F8KXhlUbcYakaN3ZJDhff4rM="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.android-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-Ly/2ZbZZIdXmf9F+wwV+pB57s7wP11L+qmKTmpogr6E="
+    "version": "1.3.4",
+    "hash": "sha256-Y3ShbCdq3mY492/4DE0pX/fa3SgajmKM4fsyPRWgIQE="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.android-x64",
-    "version": "1.0.1",
-    "hash": "sha256-z6d8ud+KT8Kba+NnFSb6Pu4IjuGOMQ6RRaGT8L4DfCg="
+    "version": "1.3.4",
+    "hash": "sha256-98OviXmMlfmzvEl5aV+etFpsGRT6gA8ibd1fbZRWn8I="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.ios-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-cbb0A6GI6iwXdr8tMF8fPsrM5/IESdJw6sq58aeh2Y8="
+    "version": "1.3.4",
+    "hash": "sha256-VOVGxQ1xx7JaU0+otu4GqtlnKkLpnIErbTqBZ5ucWLc="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.ios-x64",
-    "version": "1.0.1",
-    "hash": "sha256-mRmgadnHcSgubS4M+g5UVQZrpRqPcPcXX/NiC63BwkE="
+    "version": "1.3.4",
+    "hash": "sha256-kkzcLrcMqhLppOAPdqQZvTJ+TdEWtHXlWZ7iOZJJ6rY="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.linux-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-QFwYSnk3SshCtem7gfrS669oxy4j9Cjr4Ls4VXDof+k="
+    "version": "1.3.4",
+    "hash": "sha256-WZN+Ej8C8xj686H74TtrCCoxTl8wMSyFPZgGwdnvT4k="
+  },
+  {
+    "pname": "NativeCompressions.Zstandard.Runtime.linux-musl-arm64",
+    "version": "1.3.4",
+    "hash": "sha256-12FHPXr4VizNp/BpeGdQYU/GJJnPK4ALCKhRKJ7pNKw="
+  },
+  {
+    "pname": "NativeCompressions.Zstandard.Runtime.linux-musl-x64",
+    "version": "1.3.4",
+    "hash": "sha256-ZRUc354MeE0Spd7xTtthI36+fUQF6htgUABmQex/058="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.linux-x64",
-    "version": "1.0.1",
-    "hash": "sha256-bj/LranyzemQE8IBCn8cYGQL65vU5ywtW5+4o33iXOo="
+    "version": "1.3.4",
+    "hash": "sha256-htim/9OW90tbObQpGJWlbjp7qlQyXB5EDEHEZzp0tPU="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.maccatalyst-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-yBgp77+TxXz+Zl9FlgXcL1SOBZUVf1hLLlUMut1ys88="
+    "version": "1.3.4",
+    "hash": "sha256-JMUdiDkM388wSiHZxdGpW+GkiMz9gAjPw29L/aoVUHQ="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.maccatalyst-x64",
-    "version": "1.0.1",
-    "hash": "sha256-5WyMjUS19C/ePFtS972a5A6+F3Mpi+84xofMSq8Nvj0="
+    "version": "1.3.4",
+    "hash": "sha256-uk4Q4mpkk4lsX+p/XUVNyR8PeNzqh++iTHMXup7wllQ="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.osx-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-ZSlln6PWjeieC3yI+uYS0r8KwljTBcDJ6Y8TPk/Rsc8="
+    "version": "1.3.4",
+    "hash": "sha256-mE2s5WdyFIrHQ5PYFxE0Sz0yzm2AOmx9b+Ay/VIZA/w="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.osx-x64",
-    "version": "1.0.1",
-    "hash": "sha256-7j5E10aZrn63b1Azv1QT98JgUxvND77gv260fHxpf1I="
+    "version": "1.3.4",
+    "hash": "sha256-lDDujkvgS0IqkmTOTThs2kaAK5hjLlfpXBowEKfAS0U="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.win-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-e5nB0dd6KXbrnfv0PKOr3y/kIuiXTPDw6GIxaUD9uao="
+    "version": "1.3.4",
+    "hash": "sha256-7Kl9Z8SsZedchV7yO7JNeJzbPid//dpjoa98+1FL/Dw="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.win-x64",
-    "version": "1.0.1",
-    "hash": "sha256-TgKqeZdUF+MuDv6YsFnBzk2S5WlwJBpWy3Tkj2vuEQQ="
+    "version": "1.3.4",
+    "hash": "sha256-25bQG1Cv9+VmX5VQVv/H3vwXuekwunYWTmFQpU4VYps="
   },
   {
     "pname": "ObservableCollections",
@@ -474,10 +524,25 @@
     "version": "1.9.0",
     "hash": "sha256-GOXM4TdTTodWlGzEfbMForTfTQI/ObJGnFZMSD6X8E4="
   },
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
+  },
   {
     "pname": "ShimSkiaSharp",
-    "version": "5.2.3",
-    "hash": "sha256-ByxOSD1i8uqeHu/yBl9g12Hx2HBeDVm3Yrce96b5+lg="
+    "version": "5.2.5",
+    "hash": "sha256-jRLteuKEjpsHzHFnUPTyqDOqetLUBRkKWdWAesCf/bY="
   },
   {
     "pname": "Silk.NET.Core",
@@ -496,8 +561,8 @@
   },
   {
     "pname": "SixLabors.ImageSharp",
-    "version": "4.1.2",
-    "hash": "sha256-vAvrIqy5gwkhrjHb75PjHg+P7iYbcLqv8AuW5p7JKKM="
+    "version": "4.1.4",
+    "hash": "sha256-L++OXleyK4vzC9wOdSBz5st6crC4t8O2kw+BbsrVAIY="
   },
   {
     "pname": "SkiaSharp",
@@ -526,68 +591,88 @@
   },
   {
     "pname": "StageKit",
-    "version": "0.4.1",
-    "hash": "sha256-DpQVwzVoxSRgtQF7DYICmlxWwStduZRC/ZC31qMekHw="
+    "version": "0.5.1",
+    "hash": "sha256-ybhFZvHyzJeg9f+NxuDhT358urfHxZioOZUO40R1hCw="
   },
   {
     "pname": "StageKit.Primitives",
-    "version": "0.4.1",
-    "hash": "sha256-treNF8PPMYGa2EH2tc2U3mP3ikwwuoExqF0FmR49zso="
+    "version": "0.5.0",
+    "hash": "sha256-lL+ZylFQ457JOBJ3CE+EplQRfjMqQzP9uGHGf5AcBVs="
+  },
+  {
+    "pname": "StageKit.Primitives",
+    "version": "0.5.1",
+    "hash": "sha256-b4x0fAyzPyckiVAv+fxBXETNNpaXp9PVj8Jq1438GZ4="
   },
   {
     "pname": "StageKit.Runtime",
-    "version": "0.4.1",
-    "hash": "sha256-ggX9Xojd5+V8y+2/O/cPXuuMgedhC9XJK8phDTYWXj8="
+    "version": "0.5.1",
+    "hash": "sha256-6jbN6ZrHJrG1R9/8Cb6Rn2YtMm3SEbD7WwH8edJHqQ4="
   },
   {
     "pname": "StageKit.Updatum",
-    "version": "0.4.1",
-    "hash": "sha256-+waSFjua1T9q4e6mqx/Btey348OSnFupkCt4wRJ42Ak="
+    "version": "0.5.1",
+    "hash": "sha256-FFcyg9DBxFzBFXAuuVdD5+Hfq7QbxSJ80EI4b67KSJg="
   },
   {
     "pname": "SukiUI",
-    "version": "7.0.2-nightly20260902.445",
-    "hash": "sha256-cSIdNGBgh+x77wHI+A5pNOYmz4OW/Dqis0bZjM5NBBo="
+    "version": "7.0.2-nightly20261129.533",
+    "hash": "sha256-XvjsAWpCSxCTZlGdRh53heRSDyCyE5/q4vMv4IoTrlc="
+  },
+  {
+    "pname": "SukiUI.ColorPicker",
+    "version": "7.0.2-nightly20261129.533",
+    "hash": "sha256-ZJaWkAejIHYUKbFWlku43XgxUrYSXWJWk6TkhcrIyx8="
+  },
+  {
+    "pname": "SukiUI.Motion",
+    "version": "7.0.2-nightly20261129.533",
+    "hash": "sha256-jw6UJT1SKl80iFdzsNV71+sZjSlhEv1D7XTfsGnAvsM="
   },
   {
     "pname": "Svg.Controls.Avalonia",
-    "version": "12.0.0.17",
-    "hash": "sha256-6X3UYHJa7Sl4QR581JvsuVGmNf51O33uJ9e2KF3BhJQ="
+    "version": "12.2.0.1",
+    "hash": "sha256-aHlq4bPMoLV4cpNwAxZqVsV+CSZSR4MudPHHLi/XyRk="
   },
   {
     "pname": "Svg.Custom",
-    "version": "5.2.3",
-    "hash": "sha256-fbcYHwIGagcAkrf2c2l1YX+Q0Un/lOSg9S3yoegQowc="
+    "version": "5.2.5",
+    "hash": "sha256-y7z7R/JY9qyARLIB3axBkhMlL86ADrAwMWRgVx/tWUU="
   },
   {
     "pname": "Svg.Model",
-    "version": "5.2.3",
-    "hash": "sha256-YSZVS1/IO+ek/VKuIZ39DqEZsJMHZEDWN4WbuC+VfKU="
+    "version": "5.2.5",
+    "hash": "sha256-U8InR8RlhHnZ8JE1DrbqzPGy7OFQ02vSTlX7zpQ2HtU="
   },
   {
     "pname": "Svg.SceneGraph",
-    "version": "5.2.3",
-    "hash": "sha256-0g3/jeSZpN1JQapVCQuCmwQVBk5oB/zvqFG5GQkZpu4="
+    "version": "5.2.5",
+    "hash": "sha256-1M9gMLq33j8ru1pKW8HIa48IFR+eHYDm+vLrHaUCUZA="
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.12",
-    "hash": "sha256-SUCaKOYrCvfw3JjQcJhyXryXaa8ao7BmctGfYoR7zuk="
+    "version": "3.0.1",
+    "hash": "sha256-O/DNl5gkACrwPJuBeGy2fxyw0mNgmU4NsVWRD9lDj2I="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.12",
-    "hash": "sha256-2RjeBEFopI4UinPoTG22+P6lcJY4SNxMA2MarZeVjdE="
+    "version": "10.0.15",
+    "hash": "sha256-B9FK4YPPGjNXMvhtcGb+Gv0EJDycP818rOzBuKlaAJQ="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "8.0.0",
-    "hash": "sha256-szOGt0TNBo6dEdC3gf6H+e9YW3Nw0woa6UnCGGGK5cE="
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
+  },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "11.0.1",
+    "hash": "sha256-EJGghGkkkd9tieNlBXW3lX5R2sHfg2L7chzmoUdT+zc="
   },
   {
-    "pname": "System.Linq.Dynamic.Core",
-    "version": "1.7.3",
-    "hash": "sha256-wLyfZQJPwnUiSFrztXxBrEgvHlrQs4FUgXOeFWsWWZI="
+    "pname": "System.IO.Hashing",
+    "version": "8.0.0",
+    "hash": "sha256-szOGt0TNBo6dEdC3gf6H+e9YW3Nw0woa6UnCGGGK5cE="
   },
   {
     "pname": "System.Reflection.TypeExtensions",
@@ -636,12 +721,12 @@
   },
   {
     "pname": "xunit.runner.visualstudio",
-    "version": "4.0.0",
-    "hash": "sha256-1CY2ZY7UEnMdeTFXW4dX4xHD1mB4VWuU1Rsa8ROHcQE="
+    "version": "4.0.2",
+    "hash": "sha256-/ip5F2+K6n8Jjav3Xvr2nZ/xns8XNnP+iJCN5yn3hGs="
   },
   {
     "pname": "ZLinq",
-    "version": "1.5.6",
-    "hash": "sha256-Bn1Ua50XlAxyrgbkfUghlFAcpvnTsxeJRGRv+tLJ4so="
+    "version": "1.6.1",
+    "hash": "sha256-x70eh2oxwRWsyxhNuNU3kqScYiAnlRXU9ZWcek8L5os="
   }
 ]
diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
index 2c82630c8374..2dd693076929 100644
--- a/pkgs/by-name/uv/uvtools/package.nix
+++ b/pkgs/by-name/uv/uvtools/package.nix
@@ -9,6 +9,7 @@
   autoPatchelfHook,
   copyDesktopItems,
   makeDesktopItem,
+  perl,
   emgucv,
   fontconfig,
   freetype,
@@ -30,7 +31,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "uvtools";
-  version = "7.0.3";
+  version = "7.2.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +40,7 @@ buildDotnetModule (finalAttrs: {
     owner = "sn4k3";
     repo = "UVtools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ViCOAgKHOCWSBhknXgPnJnL6rxqS7bM+7NB1Hshp9UQ=";
+    hash = "sha256-XZE/DO7ngNNymdpEUEi3GQ9jQ2LX+01BrFlTprI/z/E=";
   };
 
   # UVtools.Core reaches OpenCV through Emgu.CV, whose native half upstream
@@ -48,7 +49,7 @@ buildDotnetModule (finalAttrs: {
   postPatch = ''
     # libcvextern.so and the managed Emgu.CV assembly have to come from the
     # same Emgu CV release to be compatible
-    if ! grep -q 'Include="Emgu.CV" Version="${emgucv.version}\.' UVtools.Core/UVtools.Core.csproj; then
+    if ! grep -q "<EmguCvVersion>${emgucv.version}\\." Directory.Build.props; then
       echo "Emgu.CV does not match emgucv ${emgucv.version}; the emgucv package needs updating alongside this one." >&2
       exit 1
     fi
@@ -57,7 +58,12 @@ buildDotnetModule (finalAttrs: {
     install -Dm444 ${lib.getLib emgucv}/lib/libcvextern.so \
       build/platforms/${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}/libcvextern.so
 
-    sed -i '/Emgu\.CV\.runtime\.mini/d' UVtools.Core/UVtools.Core.csproj
+    # Upstream declares multi-line platform runtime references and a Linux x64
+    # copy rule.  Replace all of them with libcvextern.so built from source.
+    perl -0pi -e '
+      s{\s*<PackageReference\s+Include="Emgu\.CV\.runtime\.mini\.[^"]+".*?/\>\s*}{}gs;
+      s{\s*<ItemGroup\b(?:(?!</ItemGroup>).)*PkgEmgu_CV_runtime_mini_ubuntu-[0-9_]+-x64(?:(?!</ItemGroup>).)*</ItemGroup>\s*}{}gs;
+    ' UVtools.Core/UVtools.Core.csproj
   '';
 
   projectFile = [
@@ -71,11 +77,11 @@ buildDotnetModule (finalAttrs: {
 
   dotnet-sdk =
     with dotnetCorePackages;
-    sdk_10_0
+    sdk_11_0
     // {
       inherit
         (combinePackages [
-          sdk_10_0
+          sdk_11_0
           sdk_9_0
           sdk_8_0
         ])
@@ -83,7 +89,7 @@ buildDotnetModule (finalAttrs: {
         targetPackages
         ;
     };
-  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
 
   executables = [
     "UVtools"
@@ -93,6 +99,7 @@ buildDotnetModule (finalAttrs: {
   nativeBuildInputs = [
     autoPatchelfHook
     copyDesktopItems
+    perl
   ];
 
   buildInputs = [
