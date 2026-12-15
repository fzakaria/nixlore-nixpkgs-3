From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 14.2.5 -> 14.3.1
Date: Tue, 15 Dec 2026 14:01:20 +0000
Message-ID: <602784.patch.e0972568c4b1@nixpkgs.nixlore.dev>
In-Reply-To: <602784@nixpkgs.nixlore.dev>
References: <602784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602784/commits/e0972568c4b106ccfbb5087723c7799e98b3a1ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 235 +++++++++++++++------------
 pkgs/by-name/li/libation/package.nix |   4 +-
 2 files changed, 132 insertions(+), 107 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index 962817adb62e..e551754df9fb 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -1,18 +1,18 @@
 [
   {
     "pname": "AAXClean",
-    "version": "3.1.0",
-    "hash": "sha256-ioLKntq4rmnMsSUxIHnZnob75e5mALSCOfdgzBqz+Sc="
+    "version": "3.1.1",
+    "hash": "sha256-eXFp6HTevqjFWcMwKBHt2iWCF94ifP6TSRj2QyYmP30="
   },
   {
     "pname": "AAXClean.Codecs",
-    "version": "3.1.0",
-    "hash": "sha256-Czehb3Egrb2mEToacfRXzZ20B+VqhrxUEods7v8q1Zw="
+    "version": "3.1.1",
+    "hash": "sha256-c5SD9PeybB3Z8mvZH9lsCTj6/6XQ6i6FIYu70hX8t+I="
   },
   {
     "pname": "AudibleApi",
-    "version": "14.1.2",
-    "hash": "sha256-eKBIjV1K2iaDt29ioY2NmLs7bv8JbUCxe4EtF4+eYqw="
+    "version": "14.2.1",
+    "hash": "sha256-afjx+qpoKCAIVg/KozyxEuEBi6gTn640GEKCyfml7rw="
   },
   {
     "pname": "Avalonia",
@@ -26,13 +26,13 @@
   },
   {
     "pname": "Avalonia",
-    "version": "12.1.3",
-    "hash": "sha256-3/tmBbAuFEhmyyN2XrWvclU3nrt+3nXPEQZvMkjYNzQ="
+    "version": "12.1.6",
+    "hash": "sha256-P8FfgJeG7pl5FiDF08JUUkh8tw1c2ZOT+FPk0kE2ElU="
   },
   {
     "pname": "Avalonia",
-    "version": "12.1.4",
-    "hash": "sha256-kM+WOg5f7X/A5c2c7+PBWbeN4IYnLD3d6Ux1y4P5xKw="
+    "version": "12.2.1",
+    "hash": "sha256-Xq/hjYa4V37iPZ5bEsuR3CBcB9gM8N8tB0ACcMrjhH4="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -41,13 +41,13 @@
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
-    "version": "12.1.4",
-    "hash": "sha256-Sx1gP65XY3Y92K8/84W+nFyky1wENMQ2D9Sa2QrlfgY="
+    "version": "12.2.1",
+    "hash": "sha256-2MP8LVERcjlIXA7Fce9IM2Q2a4Gt97TZBQR/NZWmMOw="
   },
   {
     "pname": "Avalonia.Controls.DataGrid",
@@ -56,58 +56,58 @@
   },
   {
     "pname": "Avalonia.Controls.WebView",
-    "version": "12.1.1",
-    "hash": "sha256-rCCCbFZyT7DnSz6idl7BDnKkmN0i5N4WvFqGQHzKCIA="
+    "version": "12.1.2",
+    "hash": "sha256-Sm9yLezEGmgXQjngj5dYPb6q3RQTxRe+dIU6w924b84="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.1.4",
-    "hash": "sha256-XaV99PVtMvOJRHXahp01ValoCF9dk7c7P1ron3ClzVg="
+    "version": "12.2.1",
+    "hash": "sha256-wqA10ZOzkRiKizs6HZQQWYJq8uAPmh8i1WFhLbRPP4c="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.4",
-    "hash": "sha256-5ol5EzhTOUOiRtNSIFXttEIpqhnreoIzgB8Niftj2nI="
+    "version": "12.2.1",
+    "hash": "sha256-GE6MERQx0F0ZpMPpXwCdPumuHLyQHv9H5IZZjky63bQ="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.4",
-    "hash": "sha256-2NKWgMF65G6Id3XmhA+Ww35oAW+e2su7e2LUU+VoVkk="
+    "version": "12.2.1",
+    "hash": "sha256-Xfvt8otXb/D7x27qN1Y51PU57KnSLL855IDrOfgswlw="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.4",
-    "hash": "sha256-9S5cG2oAiG70aBbtL8miwohEKJsa8wvX6iR+Ig0gwMs="
+    "version": "12.2.1",
+    "hash": "sha256-Oqb+8itsd7Gwsap+l9sYZGFdYlm+5VrLRJQ8+/avCiY="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.1.4",
-    "hash": "sha256-QY2/RSUnSMUpWpSENtZG7ZDVSlhy6DUkZ9GBWHvBtR0="
+    "version": "12.2.1",
+    "hash": "sha256-sugP36Hla1GwhxqeDWtTAAeBSmROeaaX0TkF0lyDNGo="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.4",
-    "hash": "sha256-4RX1FD7w/HRc8XG7kmrRCD7UyDPKl3oOsRvbDEFgX1w="
+    "version": "12.2.1",
+    "hash": "sha256-rybohX1rsTD4HJ2E+ajxzLRqrupzbGhpQzRTUXE4QoE="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.4",
-    "hash": "sha256-9C4S0G35KuEW5bqqxeAxnOwJDZkKMD7cGv0OfCAqbmk="
+    "version": "12.2.1",
+    "hash": "sha256-8tBzJTxn9267xM7nSQ4rBkSsdtikgI6SsX7FvAJ7rzA="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.1.4",
-    "hash": "sha256-CywxfuTbybEsnLVk1PmbEIcrZVpFDJGmasBj2QVqPDg="
+    "version": "12.2.1",
+    "hash": "sha256-Njc2ebRUO97CCpBZGTdVvVjVmGxRSBDhMHdGHYmeCXo="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.1.4",
-    "hash": "sha256-dDq+riEPKHuEakLSkrLYzIWzRb743xOgHkgdJSCQuBs="
+    "version": "12.2.1",
+    "hash": "sha256-rGK0l1H+yYCEkb96Vqrti3Z5Eb6i13MB5/K/7ZnOZpk="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.1.4",
-    "hash": "sha256-wQF50to9DX36dbppioBnSjvtm1Gk06ROyCmDLGjm1pY="
+    "version": "12.2.1",
+    "hash": "sha256-MQVgq2eprf15dTweJzKl4Skl5h24oNJeBGPBCXfNXDE="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -136,8 +136,8 @@
   },
   {
     "pname": "Dinah.Core",
-    "version": "11.0.1.1",
-    "hash": "sha256-gsr1DSNh/wOYaW3CgJZDFEjFDEc30XwKr3WoG4WQYUM="
+    "version": "11.1.2",
+    "hash": "sha256-CJ5V1Jnvku924myL+WRBZa2ZETTbjS83zZtbsnmdrNc="
   },
   {
     "pname": "Dinah.EntityFrameworkCore",
@@ -206,8 +206,8 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.6",
-    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
   {
     "pname": "Microsoft.Build.Framework",
@@ -371,8 +371,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.14",
-    "hash": "sha256-sMoVuQeKRc/12LSIz9HHVzXMQCDRPDDbeXM+QkJu9a0="
+    "version": "11.0.0",
+    "hash": "sha256-671tFJZwfnbsh+9TZh1lQW6T0VK7rwr9xuEluQVu6i8="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -394,6 +394,11 @@
     "version": "10.0.4",
     "hash": "sha256-bvEQLGSOpJHKdPD6kd59IIi4x57lKapVMgOORtcjJPs="
   },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "11.0.0",
+    "hash": "sha256-QI6W7Q7AGcnKVO8rMMesnekebcBmKMVoHSqXYcGL2Fs="
+  },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
     "version": "10.0.0",
@@ -406,8 +411,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.FileExtensions",
-    "version": "10.0.14",
-    "hash": "sha256-//+jjPt3w9x0RYZ340dfiwbroRMggqhUW4DEc2x5zcg="
+    "version": "11.0.0",
+    "hash": "sha256-ZNtNNv3NOzdlEWuSLrKeX6zg9bDoPfuTqOonreX9xPg="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
@@ -416,8 +421,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "10.0.14",
-    "hash": "sha256-Hk4XSD1jsaU3GBrBNo/hH/wV7DfZaarRnmu6x6HN9QM="
+    "version": "11.0.0",
+    "hash": "sha256-b42q3Ku4qqvpBBYwMqoKzKcA+gnyVQbqZFFOqN1SlAY="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -466,8 +471,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-w8oXMVNZjf6c5z7emAR5GNXtmhGK9Wrr/xjuxSpgbVs="
+    "version": "11.0.0",
+    "hash": "sha256-1ZoOQy8EWgSpHWMhnFps+aFcLmj2ClOjWpfSDLxFi4Q="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
@@ -476,8 +481,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "10.0.14",
-    "hash": "sha256-LzM+T7HEd6yMTvEaW/dMyXN5+hg0w2ylhyMe0b4utFI="
+    "version": "11.0.0",
+    "hash": "sha256-3ep3iK+se6WHMLH8kI87ut6jgLFp57HCmujXtiTxqZY="
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
@@ -486,8 +491,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "10.0.14",
-    "hash": "sha256-POHDvJdb78bvhU/JWXLs/sdAQGUAClDNTPCxwqcKbYk="
+    "version": "11.0.0",
+    "hash": "sha256-MLzCIE2cJ3VmYgWOlAxuZl1H6GtG3syqWthEeR/t5Ug="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -554,6 +559,11 @@
     "version": "10.0.14",
     "hash": "sha256-8u1dXFbG/Uzw5CN9oSHnbz0Ukulj83eW1cXi3Gh+7iw="
   },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "11.0.0",
+    "hash": "sha256-mlDTa1dSIt73IcNrq66s4rCvb2AHZx+uDskAilraORM="
+  },
   {
     "pname": "Microsoft.Extensions.Primitives",
     "version": "9.0.0",
@@ -614,6 +624,11 @@
     "version": "10.0.3",
     "hash": "sha256-2ImviEfJ21Dk7pjLJRFCndi5fqDLOl4gkmtGxH3O48Q="
   },
+  {
+    "pname": "NuGet.Versioning",
+    "version": "8.0.0",
+    "hash": "sha256-UzA6qEqQ4qfNMypiAHM8EnSL5bXX1qiz08lIDfD7ZWU="
+  },
   {
     "pname": "Octokit",
     "version": "14.0.0",
@@ -621,13 +636,13 @@
   },
   {
     "pname": "Polly",
-    "version": "8.8.0",
-    "hash": "sha256-ZV7xox4nUTjMLoHDWFJQuGs6pffDhsefkwHkmGSZwr4="
+    "version": "8.9.1",
+    "hash": "sha256-2UWNK8OSZGc5l4BoXQVi+hS4Slkbs6GUngFReUSj8l8="
   },
   {
     "pname": "Polly.Core",
-    "version": "8.8.0",
-    "hash": "sha256-Qz675JdkvZJkcYFWRuwIzXGiiOUYUcXnDHvd3UmnlDg="
+    "version": "8.9.1",
+    "hash": "sha256-tEgYGL/UEgsMV/0zUVnCblalMygVRdFX9cldMcboLy8="
   },
   {
     "pname": "RBush.Signed",
@@ -636,58 +651,58 @@
   },
   {
     "pname": "ReactiveUI",
-    "version": "26.0.1",
-    "hash": "sha256-i45O86UdB7FtbdKP9LqohDlqftkT+JPkiKoq+h8h4RA="
+    "version": "28.0.0",
+    "hash": "sha256-HFVRSc7Wgpzs7TvYibRBB3blzLoAHuyNZBbbfgr8o6s="
   },
   {
     "pname": "ReactiveUI.Avalonia",
-    "version": "12.1.6",
-    "hash": "sha256-8eY1BTOelNenqRulDmpfHE/N9d6r/O+MRgIOiJydY7Q="
+    "version": "12.1.9",
+    "hash": "sha256-93+V8WgIVRX7q2YcuGKZGbK1H/FRY7DW2fRsLJLpZ3I="
   },
   {
     "pname": "ReactiveUI.Binding",
-    "version": "9.1.0",
-    "hash": "sha256-ufni/l0vzWOquBDVwsRajQlt/xYEwVmMErfbXyIxiKw="
+    "version": "12.1.0",
+    "hash": "sha256-4JUNQWdOmxPyWWKXLH9hWdXncWPYOU4lProf24Afdmw="
   },
   {
     "pname": "ReactiveUI.Binding.Avalonia",
-    "version": "9.1.0",
-    "hash": "sha256-acW6/7Kp7y8H7yL+yChpOvBxw6VBS8d5cRBCuO1jxKk="
+    "version": "12.1.0",
+    "hash": "sha256-8UMRlOQSXqAjb2BmY/2xC7oVE8oA8A5TXFDf06TKx+8="
   },
   {
     "pname": "ReactiveUI.Core",
-    "version": "26.0.1",
-    "hash": "sha256-aYaF+QKZiYbhnoaLZU6Oi45CjoNlLGx7x4y2mY0xzVU="
+    "version": "28.0.0",
+    "hash": "sha256-Fiweaj1ZDV8Y3tC7y4btcfMdr//UwVP+eOUcMgCjYrs="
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
-    "version": "9.0.0",
-    "hash": "sha256-SliRkKtSAj6cn9uxuMEj3f+ZMBPiZgHnQUF37OHXHl8="
+    "version": "10.2.3",
+    "hash": "sha256-8M68UsPzbfvyyowGEBsdTUH5Ys9Fsn6U4jyMa/i7yA0="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "9.0.0",
-    "hash": "sha256-9GoFS32WeS3xWJAUKPvJMPELzlIUce9aoUzBf6RPU1o="
+    "version": "10.2.3",
+    "hash": "sha256-ZX2OAYso5avJPSd1XUpMQ+c8OyA0BV7XkEbFdqyfq+s="
   },
   {
     "pname": "ReactiveUI.Primitives.Avalonia",
-    "version": "9.0.0",
-    "hash": "sha256-j75oh3Qz6MRh78AxcVNh5i/2+DheWuCQ85oro4PmZCw="
+    "version": "10.2.3",
+    "hash": "sha256-hlL0oBZyLppZRqg041ZtoBexpf5r7Ejz+3DYisBLzjo="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "9.0.0",
-    "hash": "sha256-gMne0jrJ2rvdSde3PUAJBvouN1Fxf4625wAmmI5nKX0="
+    "version": "10.2.3",
+    "hash": "sha256-d1OvfMbaRy3MrVu8bBqvrR7HImg4rbkqhO1gvCVXuKE="
   },
   {
     "pname": "ReactiveUI.SourceGenerators",
-    "version": "4.2.0",
-    "hash": "sha256-n2Md+htrHusqS5AQpIq99o/DKwkWU4CtY8Ac0DVb4LQ="
+    "version": "7.1.0",
+    "hash": "sha256-wu+/DS/bw72q4KG3GII211vfvBF67prg3vAQyYpbXyQ="
   },
   {
     "pname": "Serilog",
@@ -696,18 +711,13 @@
   },
   {
     "pname": "Serilog",
-    "version": "4.0.0",
-    "hash": "sha256-j8hQ5TdL1TjfdGiBO9PyHJFMMPvATHWN1dtrrUZZlNw="
-  },
-  {
-    "pname": "Serilog",
-    "version": "4.2.0",
-    "hash": "sha256-7f3EpCsEbDxXgsuhE430KVI14p7oDUuCtwRpOCqtnbs="
+    "version": "4.3.0",
+    "hash": "sha256-jyIy4BjsyFXge3aO4GRFAdnX4/rz1MHfBkBDIpCDsTw="
   },
   {
     "pname": "Serilog",
-    "version": "4.3.0",
-    "hash": "sha256-jyIy4BjsyFXge3aO4GRFAdnX4/rz1MHfBkBDIpCDsTw="
+    "version": "4.4.2",
+    "hash": "sha256-PRJF4Cs+BwjuNDGCATXFXcnFv5Dk2fBh8E+q2eQ/4l0="
   },
   {
     "pname": "Serilog.Exceptions",
@@ -721,13 +731,13 @@
   },
   {
     "pname": "Serilog.Sinks.Console",
-    "version": "6.1.1",
-    "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
+    "version": "6.1.2",
+    "hash": "sha256-QtfqyMogfT8fF4qFNZk3BP8wTqps181WmRlz4G1joR4="
   },
   {
     "pname": "Serilog.Sinks.File",
-    "version": "7.0.0",
-    "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
+    "version": "8.0.0",
+    "hash": "sha256-5O5eKLCH3AUBK9B0C4fRBEgbUjFFKSKQw7mQbzQaETs="
   },
   {
     "pname": "SixLabors.Fonts",
@@ -761,23 +771,23 @@
   },
   {
     "pname": "Splat",
-    "version": "21.0.0",
-    "hash": "sha256-gTP/N1Hnvjyoah+z9CdOWpyZh4Dd2Knw/yEmVe8dhq8="
+    "version": "22.0.1",
+    "hash": "sha256-ZPx8h8EobkY1k2sLx6R4lkvG2jnfBdrmwMlp8tMum5s="
   },
   {
     "pname": "Splat.Builder",
-    "version": "21.0.0",
-    "hash": "sha256-UC9spqAuxUQuTO9sZmVfidBxjcTvabz+UyNR5MrrtEg="
+    "version": "22.0.1",
+    "hash": "sha256-xU+HH9csKSNTuJaNsKWFys40qslIWUM5yp0yuhvKxWU="
   },
   {
     "pname": "Splat.Core",
-    "version": "21.0.0",
-    "hash": "sha256-GqdOIOTTSUvM7Oo1tZoR0KNXj8tJc5q6LvMJZVY8jIM="
+    "version": "22.0.1",
+    "hash": "sha256-Tt+thCN+RZG3xqSqi/uMHsIeeZmpVXNh+h1jTtMR4ac="
   },
   {
     "pname": "Splat.Logging",
-    "version": "21.0.0",
-    "hash": "sha256-8MUjMugSQOZmZIwpHkd2MZy9zClpLRd3mSSiybiBGNw="
+    "version": "22.0.1",
+    "hash": "sha256-e7+v1rSQVYfp6Ri+8pBT4Z1AcQTemtgwfgOn4hwOdE0="
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
@@ -846,8 +856,8 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "10.0.11",
-    "hash": "sha256-w/JzFTvPJr6x9srFpmeB7xPh9fkH1X9vf8izdvmxgt0="
+    "version": "11.0.1",
+    "hash": "sha256-Jjae0vsSbBY87OyFdcziRDpfwdUJmkowmq/RtBKSumo="
   },
   {
     "pname": "System.IO.Hashing",
@@ -859,6 +869,11 @@
     "version": "8.0.1",
     "hash": "sha256-xf0BAfqQvITompBsvfpxiLts/6sRQEzdjNA3f/q/vY4="
   },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "11.0.0",
+    "hash": "sha256-RDfyf6WjPb7p48eWMEabui+Wy54gDa5nBljDD4/NqUE="
+  },
   {
     "pname": "System.Reflection.TypeExtensions",
     "version": "4.7.0",
@@ -871,8 +886,8 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.11",
-    "hash": "sha256-YZi5wcj1Rfnt4SygMIWtdPNitbMwJeNEbtfpa0gPTtE="
+    "version": "11.0.1",
+    "hash": "sha256-AEj0WQ1rg9W6hEu/tw8N67WIFrnp0dZ05owM2eCIBZ8="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
@@ -881,8 +896,18 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "10.0.11",
-    "hash": "sha256-qOF6zuhQxrx5uXLjEkVF2YITYLeV12pwoQL7Ij8N5gM="
+    "version": "11.0.1",
+    "hash": "sha256-dI6gWjJLzgFeLiXonYezSGXGQewDAoCitnxT3YS+YBo="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "11.0.0",
+    "hash": "sha256-FYVZBByV2Yb2jgmuYXkdxWFeFEU/uTgKBu1jjnmH4VE="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "11.0.0",
+    "hash": "sha256-A/XJFdUNDZYBNUw+Up5AllWBhmB1u73fdWtBZIQqCA0="
   },
   {
     "pname": "Tmds.DBus.Protocol",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index a21ce84ce588..9122ec942402 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -17,13 +17,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "14.2.5";
+  version = "14.3.1";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-UGm2pWWVOB3KxBOPTpD64S02BWcA6PZL87uQNHRcFVk=";
+    hash = "sha256-hbVfGwtrU37eLq5pBa4CVE1KN0KeE0XXyu67LLlfFAY=";
   };
 
   sourceRoot = "${src.name}/Source";
