From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skeditor: 2.9.3 -> 3.0.1
Date: Wed, 16 Dec 2026 23:18:05 +0000
Message-ID: <603448.patch.af053c6c9738@nixpkgs.nixlore.dev>
In-Reply-To: <603448@nixpkgs.nixlore.dev>
References: <603448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603448/commits/af053c6c9738c04a61dfbbad79d2ad33e3f6e5f1
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (deepseek-v4.1-flash)
---
 pkgs/by-name/sk/skeditor/nuget-deps.json | 657 +++++++++++++----------
 pkgs/by-name/sk/skeditor/package.nix     |  15 +-
 2 files changed, 376 insertions(+), 296 deletions(-)

diff --git a/pkgs/by-name/sk/skeditor/nuget-deps.json b/pkgs/by-name/sk/skeditor/nuget-deps.json
index 4337ed2e9e8b..77272e738d18 100644
--- a/pkgs/by-name/sk/skeditor/nuget-deps.json
+++ b/pkgs/by-name/sk/skeditor/nuget-deps.json
@@ -1,328 +1,338 @@
 [
   {
     "pname": "AsyncImageLoader.Avalonia",
-    "version": "3.3.0",
-    "hash": "sha256-blhfKI+vX+ojT2cOvSHu3Kp2CuxvhW/l+as88Dia4bA="
+    "version": "4.0.0",
+    "hash": "sha256-bhj9pOTTS7+lqhJrPSYnF5/4eJOSCflsJjyPbZHZeaE="
   },
   {
     "pname": "Avalonia",
-    "version": "11.3.0",
-    "hash": "sha256-Hot4dWkrP5x+JzaP2/7E1QOOiXfPGhkvK1nzBacHvzg="
+    "version": "12.1.0",
+    "hash": "sha256-G824thlSx6grixZdFX0yonwGXQYequFLwFAyhEyuPzk="
   },
   {
-    "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.22045.20230930",
-    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+    "pname": "Avalonia",
+    "version": "12.2.0",
+    "hash": "sha256-lvoCi2MdH8n2STO+LBmV/wwkB93/0OEVq053YNmzd78="
   },
   {
-    "pname": "Avalonia.BuildServices",
-    "version": "0.0.31",
-    "hash": "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA="
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
   },
   {
-    "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.0.0",
-    "hash": "sha256-xzbJvbOYGHtd8rtKgsMTtOarbVQ8mIvs7IruODv8jxs="
+    "pname": "Avalonia.BuildServices",
+    "version": "11.3.2",
+    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
   },
   {
-    "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.2.5",
-    "hash": "sha256-gWGIqXrac0fOnmGbovcFWv5Uj14hOyC+n0l45N7owMg="
+    "pname": "Avalonia.BuildServices",
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.3.0",
-    "hash": "sha256-ee3iLrn8OdWH6Mg01p93wYMMCPXS25VM/uZeQWEr+k0="
-  },
-  {
-    "pname": "Avalonia.Controls.DataGrid",
-    "version": "11.0.0",
-    "hash": "sha256-Ukvt2JebIWb+y1x77EAVl2Nbay92OX30k5TdwElvjGI="
-  },
-  {
-    "pname": "Avalonia.Controls.DataGrid",
-    "version": "11.2.5",
-    "hash": "sha256-eGKc+UnsO5nNiUd7+n3CQW6vIWq2qpazYvYXrVTQY7s="
+    "version": "12.2.0",
+    "hash": "sha256-ND1L/OJ5gV622gH7EwsI1m/ukHS2Kf5Ylc7NR4oGTeg="
   },
   {
     "pname": "Avalonia.Controls.ItemsRepeater",
-    "version": "11.1.5",
-    "hash": "sha256-k4ZYqXFtyLet3wJB4ZJvaPYbcl0K0oKK04yoesbmCXQ="
+    "version": "12.0.0",
+    "hash": "sha256-ID6S9JeWwmzy8Q0pB600kZBe3QK59GN5fcZ6OZUPurQ="
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "11.3.0",
-    "hash": "sha256-XZXmsKrYCOEWzFUbnwNKvEz5OCD/1lAPi+wM4BiMB7I="
+    "version": "12.2.0",
+    "hash": "sha256-OBgFy6J/8X/QYy+PEuNihgHL52lvYUzCvorwQzv39/w="
   },
   {
-    "pname": "Avalonia.Diagnostics",
-    "version": "11.3.0",
-    "hash": "sha256-jO8Fs9kfNGsoZ87zQCxPdn0tyWHcEdgBRIpzkZ0ceM0="
+    "pname": "Avalonia.FreeDesktop",
+    "version": "12.2.0",
+    "hash": "sha256-JKgxv+VZXxUrvOAdSQvSdNwXVN+ejFionNEM4o6WCzI="
   },
   {
-    "pname": "Avalonia.Fonts.Inter",
-    "version": "11.3.0",
-    "hash": "sha256-/ObA3b0iPpPFcXBUiD8TmdCXFVqZKToK7YRuU3QUWtg="
+    "pname": "Avalonia.FreeDesktop.AtSpi",
+    "version": "12.2.0",
+    "hash": "sha256-HqjxYgR8zHIi5zRZ29uvSTx0On1rA0fR3wcVHD+WwRg="
   },
   {
-    "pname": "Avalonia.FreeDesktop",
-    "version": "11.3.0",
-    "hash": "sha256-nWIW3aDPI/00/k52BNU4n43sS3ymuw+e97EBSsjjtU4="
+    "pname": "Avalonia.HarfBuzz",
+    "version": "12.2.0",
+    "hash": "sha256-57vmnYI8yBBXSuaW/wDO5bIigQnoaF8yYnQzeDx5cPo="
   },
   {
     "pname": "Avalonia.Markup.Xaml.Loader",
-    "version": "11.3.0",
-    "hash": "sha256-qeduf1p1sacV2KmlaTcK/EPMePXytkU548TJilmnNjw="
+    "version": "12.2.0",
+    "hash": "sha256-tfHlOK/GU1XScQ+oVePzczbmXqyxJK0gZrikHGXlDp0="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "11.3.0",
-    "hash": "sha256-l6gcCeGd422mLQgVLp2sxh4/+vZxOPoMrxyfjGyhYLs="
+    "version": "12.2.0",
+    "hash": "sha256-zejf97A3CvGafzIyx7o+CFSHuXepfblS/zLft0JZyP4="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "11.0.0",
-    "hash": "sha256-gkVpdbk/0RDM7Hhq0jwZwltDpTsGRmbX+ZFTjWYYoKw="
+    "version": "12.1.0",
+    "hash": "sha256-PXrrCyFLIdrcEnNUz2ZzjFjs65hVaxEm5h/ux8tOo0k="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "11.2.5",
-    "hash": "sha256-Mpml6U6Fl8FUvENGQxpxuw0+pOPvoWbZXV4V1bLUS9w="
+    "version": "12.2.0",
+    "hash": "sha256-dRVzI6VPugeUdNSqxw4Z8WL5xgIOpnPkT9enxoryL1M="
   },
   {
-    "pname": "Avalonia.Remote.Protocol",
-    "version": "11.3.0",
-    "hash": "sha256-7ytabxzTbPLR3vBCCb7Z6dYRZZVvqiDpvxweOYAqi7I="
+    "pname": "Avalonia.Skia",
+    "version": "12.1.0",
+    "hash": "sha256-6f/isIqnWUCEeWlfooN32tkbi78DKdBBuTka70br9U4="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "11.0.0",
-    "hash": "sha256-A01nrs3Ij1eTo6tPmu7++T1K+Wo/H/9LvpeuOUGbQeU="
+    "version": "12.2.0",
+    "hash": "sha256-lQQyD67iyzhO2b14Kd8mbi7aFfdda39BfJDNQKVKMIo="
   },
   {
-    "pname": "Avalonia.Skia",
-    "version": "11.2.5",
-    "hash": "sha256-su1K1RmQ+syE6ufjrzpQR1yiUa6GEtY5QPlW0GOVKnU="
+    "pname": "Avalonia.Wayland",
+    "version": "12.2.0",
+    "hash": "sha256-l7RwZyRdIFRTJ+aggHSEXsOjh/hT4h3CDay+xHmWgxY="
   },
   {
-    "pname": "Avalonia.Skia",
-    "version": "11.3.0",
-    "hash": "sha256-p+mWsyrYsC9PPhNjOxPZwarGuwmIjxaQ4Ml/2XiEuEc="
+    "pname": "Avalonia.Win32",
+    "version": "12.2.0",
+    "hash": "sha256-mlN6pW4Sozt5TY2Q6sLiZbilUOipbbFHNwqOWeA13Ak="
   },
   {
-    "pname": "Avalonia.Svg.Skia",
-    "version": "11.3.0",
-    "hash": "sha256-4MY70GVJYZI4eGYw+++lXfpuoKJuvc9EJoU/ty4yF0E="
+    "pname": "Avalonia.X11",
+    "version": "12.2.0",
+    "hash": "sha256-1PXqD3f/eiseXiXMQlBS3HB4LEz/YrKXBqtP2j1HufQ="
   },
   {
-    "pname": "Avalonia.Themes.Fluent",
-    "version": "11.3.0",
-    "hash": "sha256-o5scZcwaflLKXQD6VLGZYe4vvQ322Xzgh7F3IvriMfk="
+    "pname": "AvaloniaUI.DiagnosticsSupport",
+    "version": "2.2.3",
+    "hash": "sha256-JIFcmHnxVAreGaFJ7nK1RESg0zYINL6Zyc79k2QwFUk="
   },
   {
-    "pname": "Avalonia.Themes.Simple",
-    "version": "11.3.0",
-    "hash": "sha256-F2DMHskmrJw/KqpYLHGEEuQMVP8T4fXgq5q3tfwFqG0="
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
   },
   {
-    "pname": "Avalonia.Win32",
-    "version": "11.3.0",
-    "hash": "sha256-Ltf6EuL6aIG+YSqOqD/ecdqUDsuwhNuh+XilIn7pmlE="
+    "pname": "CommunityToolkit.Mvvm",
+    "version": "8.4.2",
+    "hash": "sha256-jLS1vo6V+fHsJs80HYT77oJE6IEC68fIgkLpYODjWAU="
   },
   {
-    "pname": "Avalonia.X11",
-    "version": "11.3.0",
-    "hash": "sha256-QOprHb0HjsggEMWOW7/U8pqlD8M4m97FeTMWlriYHaU="
+    "pname": "FluentIcons.Avalonia.Fluent",
+    "version": "2.1.345",
+    "hash": "sha256-A7pQCZwXHX7Wf+DuyzO3Jz2sP1OR5MTF4jnrDAYpq70="
   },
   {
-    "pname": "CommunityToolkit.Mvvm",
-    "version": "8.4.0",
-    "hash": "sha256-a0D550q+ffreU9Z+kQPdzJYPNaj1UjgyPofLzUg02ZI="
+    "pname": "FluentIcons.Common",
+    "version": "2.1.345",
+    "hash": "sha256-pr7veryNOKzYCyt9cU1J9t36HIzkluAf8xwibx59yu4="
   },
   {
-    "pname": "DiscordRichPresence",
-    "version": "1.3.0.28",
-    "hash": "sha256-KdwSl5ysunAbC21cXRrSROO2XN/ZscIVdq6+IH+5Fbs="
+    "pname": "FluentIcons.Resources.Avalonia",
+    "version": "2.1.345",
+    "hash": "sha256-VFN5C3zJQlRBYSZA+udt4nLLbCf+ne613DKeQP1rftY="
   },
   {
-    "pname": "ExCSS",
-    "version": "4.3.0",
-    "hash": "sha256-7QGbwOlT1EEkgUULKWSJO3H8BzvV4KP/mUZE/9/3r6M="
+    "pname": "Fody",
+    "version": "6.9.2",
+    "hash": "sha256-rQAVA3ybnZhbX/n5QaMEg0qbM2fKTOHcLLr84CQt1G0="
   },
   {
-    "pname": "FluentAvaloniaUI",
-    "version": "2.0.0",
-    "hash": "sha256-LyBiRiv/mbp4mDpLmGD665l+kxEK9XiuKgcqpRi6cDg="
+    "pname": "HarfBuzzSharp",
+    "version": "8.3.1.3",
+    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
   },
   {
-    "pname": "FluentIcons.Avalonia",
-    "version": "1.1.303",
-    "hash": "sha256-VPncsnvU25kiEf9agoZmlco9gzB+zfH/nYqDtFS96Qg="
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "8.3.1.3",
+    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
   },
   {
-    "pname": "FluentIcons.Avalonia.Fluent",
-    "version": "1.1.303",
-    "hash": "sha256-ECT3M85Vor+8se+D47FqMbvlXFkZlR2HWCpXMM3YtQo="
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "8.3.1.3",
+    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
   },
   {
-    "pname": "FluentIcons.Common",
-    "version": "1.1.303",
-    "hash": "sha256-wZ5Ju/3Wh6j8o5WCDTrqlFP0RuiDufHhfE5s4ydrXJU="
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "8.3.1.3",
+    "hash": "sha256-arBiI82fXPjAqftqnG7Wc3BRzZ6+vKd7b58vQSWJVk0="
   },
   {
-    "pname": "Fody",
-    "version": "6.9.2",
-    "hash": "sha256-rQAVA3ybnZhbX/n5QaMEg0qbM2fKTOHcLLr84CQt1G0="
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "8.3.1.3",
+    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
   },
   {
-    "pname": "HarfBuzzSharp",
-    "version": "2.8.2.3",
-    "hash": "sha256-4tbdgUabPjlkBm3aUFeocj4Fdslmms2olDFpzOLyqoQ="
+    "pname": "HotAvalonia",
+    "version": "3.1.5",
+    "hash": "sha256-TMahveJjt0u7TcUrPJrTlriCrcq++TTc1sQwHw5Kxkc="
   },
   {
-    "pname": "HarfBuzzSharp",
-    "version": "7.3.0.3",
-    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+    "pname": "HotAvalonia.Core",
+    "version": "3.1.5",
+    "hash": "sha256-S4JY4oOUkbjP9i7JIK/q7RhxGrhTk0Hfjzz8PWWPZNY="
   },
   {
-    "pname": "HarfBuzzSharp",
-    "version": "8.3.0.1",
-    "hash": "sha256-ZQwyxpI6jB804Z3d1JAhLqyHIu42fo6mpmk5GVFbEzk="
+    "pname": "HotAvalonia.Extensions",
+    "version": "3.1.5",
+    "hash": "sha256-KnOa2lk04lhSA06NEqWy5kd58aQ54NKPg/+DQ1faBJM="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "2.8.2.3",
-    "hash": "sha256-3xwVfNfKTkuLdnT+e3bfG9tNTdEmar7ByzY+NTlUKLg="
+    "pname": "HotAvalonia.Fody",
+    "version": "3.1.5",
+    "hash": "sha256-aJozwL9VBPoNkj2tYwJAOBfIjPQxh8gjNGVMDB3brY4="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "7.3.0.3",
-    "hash": "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM="
+    "pname": "MemoryPack",
+    "version": "1.21.4",
+    "hash": "sha256-igv/uFoMWP1KBc/Mh8wjgKlQKvum/i6vXnANEzOy0Pg="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "2.8.2.3",
-    "hash": "sha256-ZohUEaovj/sRB4rjuJIOq6S9eim3m+qMlpHIebNDTRQ="
+    "pname": "MemoryPack.Core",
+    "version": "1.21.4",
+    "hash": "sha256-H2h883BIxKgx217wSpoyyGBNz71dsonGWnrSHBCOxVg="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "7.3.0.3",
-    "hash": "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w="
+    "pname": "MemoryPack.Generator",
+    "version": "1.21.4",
+    "hash": "sha256-EfYSagDue/bGYs7d5iP/jMzQCyDY0aOnCMaQbvyR/pQ="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "8.3.0.1",
-    "hash": "sha256-bpow26ydfzv9w6XCtZOcsGqMUVcfmvnIo5qPqtl9NQo="
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.6",
+    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
-    "version": "2.8.2.3",
-    "hash": "sha256-ZsiBGpXfODHUHPgU/50k9QR/j6Klo7rsB0SUt8zYcBA="
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
-    "version": "7.3.0.3",
-    "hash": "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I="
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "10.0.10",
+    "hash": "sha256-5r0eu7pUUm+BaxoDeJ3FnL/J/z3WzoNKRbSATY8QOUI="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "2.8.2.3",
-    "hash": "sha256-5GSzM5IUoOwK+zJg0d74WlT3n1VZly8pKlyjiqVocCI="
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.11.0",
+    "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "7.3.0.3",
-    "hash": "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I="
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.0.0",
+    "hash": "sha256-g4ALvBSNyHEmSb1l5TFtWW7zEkiRmhqLx4XWZu9sr2U="
   },
   {
-    "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "8.3.0.1",
-    "hash": "sha256-2+FA4EfAQ68q1nJlXUuqDcETwIA+6OvD0DB/lMnbKVY="
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.0.0",
+    "hash": "sha256-ctBCkQGFpH/xT5rRE3xibu9YxPD108RuC4a4Z25koG8="
   },
   {
-    "pname": "HotAvalonia",
-    "version": "3.0.0",
-    "hash": "sha256-Y4XM1tvillcGh7Xa5ilDVIr7Inyod3fXPtu+d/LEay8="
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "11.0.0",
+    "hash": "sha256-671tFJZwfnbsh+9TZh1lQW6T0VK7rwr9xuEluQVu6i8="
   },
   {
-    "pname": "HotAvalonia.Core",
-    "version": "3.0.0",
-    "hash": "sha256-4yICwumuV1DenqjiJ6B4ULE++c6JWHcQSfdLXoNH618="
+    "pname": "Microsoft.Extensions.Configuration.Binder",
+    "version": "11.0.0",
+    "hash": "sha256-JkEtdLlcdP1W95Zp1G+UGFg0X0yvGrmx24pCpraMLck="
   },
   {
-    "pname": "HotAvalonia.Extensions",
-    "version": "3.0.0",
-    "hash": "sha256-nnn2uHkul8+73FtR3qpYA3knITG8TFKOWixmuFGAprM="
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "11.0.0",
+    "hash": "sha256-TFlRVeUCPzcEZH2wYWZdvZNUxO3QmIP3dI7BnyRDY/U="
   },
   {
-    "pname": "HotAvalonia.Fody",
-    "version": "3.0.0",
-    "hash": "sha256-5lLLAakzPRc8HKnabMmp7Vg9zfxHxzYgR926IPeFH0A="
+    "pname": "Microsoft.Extensions.Diagnostics",
+    "version": "11.0.0",
+    "hash": "sha256-bYNpLl9EPjNZpKEKWJLJVmvBIoVAAk+nAImECnA/hfY="
   },
   {
-    "pname": "MicroCom.CodeGenerator.MSBuild",
-    "version": "0.11.0",
-    "hash": "sha256-TsxziX9V8T3qRrEA3o9wY84ocDcUUUBzvARi5QZW23o="
+    "pname": "Microsoft.Extensions.Http",
+    "version": "11.0.0",
+    "hash": "sha256-DykvS9azG3wRBbSgzLfgtLjrg0rE7joDN/oABRy6PYU="
   },
   {
-    "pname": "MicroCom.Runtime",
-    "version": "0.11.0",
-    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "10.0.12",
+    "hash": "sha256-U5kZ3JCVbSc6xn0k6Zrn2SqJOEi279NowdDmHlvJVak="
   },
   {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "2.0.0",
-    "hash": "sha256-IEvBk6wUXSdyCnkj6tHahOJv290tVVT8tyemYcR0Yro="
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "11.0.0",
+    "hash": "sha256-oT1Vzv1rJXi4xcQNWdjtp7g4xukeA/n7utd1pjFFhto="
   },
   {
-    "pname": "Microsoft.Win32.Registry",
-    "version": "4.5.0",
-    "hash": "sha256-WMBXsIb0DgPFPaFkNVxY9b9vcMxPqtgFgijKYMJfV/0="
+    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
+    "version": "11.0.0",
+    "hash": "sha256-/BL3lsMOiDomHIH8A8b3t1TkyLjyeL6XfFnQc5Ehe3U="
   },
   {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "pname": "Microsoft.IO.RecyclableMemoryStream",
+    "version": "3.0.1",
+    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
   },
   {
-    "pname": "NuGet.Common",
-    "version": "6.14.0",
-    "hash": "sha256-jDOwt3veI1GSG8CfBnf2+dJxD3E/Nmlc+vHtD4J76Ms="
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
   {
-    "pname": "NuGet.Configuration",
-    "version": "6.14.0",
-    "hash": "sha256-1PN9s6fhCw3wd2260U6hQ4vG3jIvcG8GIn1oQgxMXA0="
+    "pname": "NETStandard.Library",
+    "version": "2.0.3",
+    "hash": "sha256-Prh2RPebz/s8AzHb2sPHg3Jl8s31inv9k+Qxd293ybo="
   },
   {
-    "pname": "NuGet.Frameworks",
-    "version": "6.14.0",
-    "hash": "sha256-3ViM3R1ucQMEL2hQYsivT86kI6veMQK2xDsiAcFcVQk="
+    "pname": "NWayland",
+    "version": "0.11.0",
+    "hash": "sha256-6I5F9aYQCP7JWsNMCkvUCYvsp20Gn+eYNO2ySuKUuhY="
   },
   {
-    "pname": "NuGet.Packaging",
-    "version": "6.14.0",
-    "hash": "sha256-Yafbnxs3maj55bJ1oKQiZ0QkntFUzXdhorL94YEUOhY="
+    "pname": "ObservableCollections",
+    "version": "3.3.4",
+    "hash": "sha256-/4SPmTazrQcF5IW/kT0ZYyDwOCWAPGmFUVywCrvDgxs="
   },
   {
-    "pname": "NuGet.Protocol",
-    "version": "6.14.0",
-    "hash": "sha256-uLDKfs+QN1MdnuQtTES8qfNzzsmYKM6XB9pwJc4G+eo="
+    "pname": "ObservableCollections.R3",
+    "version": "3.3.4",
+    "hash": "sha256-oOQ7j/U2XnMsooMTs8VenoiuupoixfXcJmppYy8/5tI="
   },
   {
-    "pname": "NuGet.Versioning",
-    "version": "6.14.0",
-    "hash": "sha256-DqdOJgsphKxSvqB8b60zNPCaiLfbiu3WnUJ/90feLrY="
+    "pname": "Onigwrap",
+    "version": "1.0.11",
+    "hash": "sha256-GiBbZ8LCbe4Rk5xwJESKT86AZa3o+F4U+NrkudY0+AM="
   },
   {
-    "pname": "Octokit",
-    "version": "14.0.0",
-    "hash": "sha256-pTSI7Tz5VFd4Ydx1laE+VkZfhsl7Rbgw42PBqhyVvyI="
+    "pname": "R3",
+    "version": "1.3.1",
+    "hash": "sha256-G/wFTLFuhueMhHrQ75FUwoWpv7FTMdnC+p52q1jT+po="
+  },
+  {
+    "pname": "R3Extensions.Avalonia",
+    "version": "1.3.1",
+    "hash": "sha256-BySPvmShxR/8Y2oE+sFxIa4EXBLJH2nnlDX+vXl37Mw="
+  },
+  {
+    "pname": "Semver",
+    "version": "3.0.0",
+    "hash": "sha256-nX5ka27GY6pz9S73H6sLSQCrnAyyI9xDVdzrtlMp4BQ="
   },
   {
     "pname": "Serilog",
-    "version": "4.2.0",
-    "hash": "sha256-7f3EpCsEbDxXgsuhE430KVI14p7oDUuCtwRpOCqtnbs="
+    "version": "4.4.0",
+    "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
+  },
+  {
+    "pname": "Serilog.Sinks.Async",
+    "version": "2.1.0",
+    "hash": "sha256-LDoLpXkleD2MVPK2KBsLGRf5yqrwckBiAnYDbuIbaUM="
+  },
+  {
+    "pname": "Serilog.Sinks.Console",
+    "version": "6.1.1",
+    "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
   },
   {
     "pname": "Serilog.Sinks.File",
@@ -330,198 +340,263 @@
     "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
   },
   {
-    "pname": "ShimSkiaSharp",
-    "version": "3.0.3",
-    "hash": "sha256-Nngzb1buTzSYvNBS5TUOiJcN71ySM8i6HrPskLEQttM="
+    "pname": "SkAvaloniaEdit",
+    "version": "12.0.0",
+    "hash": "sha256-db2vFm30kT0CmKZQ8na3PNCMvEXbFyK3mlwReqNGVUw=",
+    "url": "https://nuget.notro.me/v3/package/skavaloniaedit/12.0.0/skavaloniaedit.12.0.0.nupkg"
   },
   {
     "pname": "SkAvaloniaEdit",
-    "version": "11.3.1",
-    "hash": "sha256-YyI/VFSnX1mFsCai048PQUvZEHYeZgMf3Em/XTyiGPM="
+    "version": "12.0.0-rc5",
+    "hash": "sha256-2g5VhGeRXNEbqeK4GXc92TV154qxK4GjS0+/v9sPMSQ=",
+    "url": "https://nuget.notro.me/v3/package/skavaloniaedit/12.0.0-rc5/skavaloniaedit.12.0.0-rc5.nupkg"
+  },
+  {
+    "pname": "SkAvaloniaEdit.TextMate",
+    "version": "12.0.0-rc5",
+    "hash": "sha256-vkQ8+bRVAULMZOvYS44q+30RmF4Fd1HR3saz9AJjmg0=",
+    "url": "https://nuget.notro.me/v3/package/skavaloniaedit.textmate/12.0.0-rc5/skavaloniaedit.textmate.12.0.0-rc5.nupkg"
+  },
+  {
+    "pname": "SkDiscordRPC",
+    "version": "1.0.0",
+    "hash": "sha256-lWGmHqt8CqUBdAX+brSqrnRC1UA1gORw7YI0JXIrhr0=",
+    "url": "https://nuget.notro.me/v3/package/skdiscordrpc/1.0.0/skdiscordrpc.1.0.0.nupkg"
   },
   {
     "pname": "SkFluentAvalonia",
-    "version": "2.2.1",
-    "hash": "sha256-2ElW3/hSaOd81GEpRbDpSqVqnJwc7KrRqgs45DXipH8="
+    "version": "3.1.1",
+    "hash": "sha256-25xiNDrlypfohnmIDvNg09JND7QmvRZZCyt2m1rwmCo=",
+    "url": "https://nuget.notro.me/v3/package/skfluentavalonia/3.1.1/skfluentavalonia.3.1.1.nupkg"
   },
   {
-    "pname": "SkiaSharp",
-    "version": "2.88.3",
-    "hash": "sha256-WyMAjnQt8ZsuWpGLI89l/f4bHvv+cg7FdTAL7CtJBvs="
+    "pname": "Skia.Controls.Avalonia",
+    "version": "12.2.0",
+    "hash": "sha256-2m0Kp8Xx11VGFdr+TKWwsX18SLULEVMULdzrF7QjsIo="
   },
   {
     "pname": "SkiaSharp",
-    "version": "2.88.9",
-    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+    "version": "3.119.4",
+    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
   },
   {
-    "pname": "SkiaSharp",
-    "version": "3.116.1",
-    "hash": "sha256-EQW/zjk+GsJbpJ3zqyGARh3oHep8XgneWXcSTNnYwuk="
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "3.119.4",
+    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
   },
   {
-    "pname": "SkiaSharp.HarfBuzz",
-    "version": "3.116.1",
-    "hash": "sha256-GYu9itkxAJUmj7Z4etHGUvPLdtdNr+y0mcUauArRnhE="
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "3.119.4",
+    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "2.88.3",
-    "hash": "sha256-eExWAAURgnwwm2fRwsK/rf+TeOAPs2n02XZzC0zeUjU="
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "3.119.4",
+    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "2.88.9",
-    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "3.119.4",
+    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "2.88.3",
-    "hash": "sha256-8G4swiLMr6XS3kjfO/YC1PyoVdfSq7nxZthZZ+KTKqQ="
+    "pname": "SkPorta.Pty",
+    "version": "1.0.0",
+    "hash": "sha256-gzggcaWJgF9taAdA27/ANGVSrJklR36h6tLkCwSBXkg="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "2.88.9",
-    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+    "pname": "SkTerminal",
+    "version": "1.0.1",
+    "hash": "sha256-YIA/4R2vRMcnYJOkAE8yZn7X3HWYgbX8eSJcgHJOYWI="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "3.116.1",
-    "hash": "sha256-GntlOA+Blrh43l97gHP7sZl4HY0+Hx84xId3+YTXLCE="
+    "pname": "SSH.NET",
+    "version": "2026.0.1",
+    "hash": "sha256-yTPE4BY819eJYHlvzye1kIzy/rBf2VzP2dPMNzNKWys="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "2.88.3",
-    "hash": "sha256-/SkV2pIZnt0ziSKB7gt7U2Rltk2Id+zOzbmqgfWUtvA="
+    "pname": "System.Buffers",
+    "version": "4.6.0",
+    "hash": "sha256-c2QlgFB16IlfBms5YLsTCFQ/QeKoS6ph1a9mdRkq/Jc="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "2.88.9",
-    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
+    "pname": "System.Buffers",
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "2.88.3",
-    "hash": "sha256-2PhMTwRHitT13KCKiZltKIFieAvNY4jBmVZ2ndVynA8="
+    "pname": "System.Collections.Immutable",
+    "version": "9.0.0",
+    "hash": "sha256-+6q5VMeoc5bm4WFsoV6nBXA9dV5pa/O4yW+gOdi8yac="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "2.88.9",
-    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+    "pname": "System.IO.Hashing",
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
   },
   {
-    "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "3.116.1",
-    "hash": "sha256-oraulwAja3vee2T2n9sEveSTVI8/Kvku7r09yXLENI4="
+    "pname": "System.IO.Pipelines",
+    "version": "10.0.10",
+    "hash": "sha256-5zgRyEXDa3tdoLJfT9tXMwDGkf2fRdVpj4QD3hNs+I4="
   },
   {
-    "pname": "Svg.Custom",
-    "version": "3.0.3",
-    "hash": "sha256-faH73+8y0A7p+koyd3Y4CcYI8U/cAbH1X566bMd3dI4="
+    "pname": "System.Memory",
+    "version": "4.5.5",
+    "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
   },
   {
-    "pname": "Svg.Model",
-    "version": "3.0.3",
-    "hash": "sha256-ncQwRRi51A12bpZKjG2ZhaLUJ7MD9ny1lwKUYwr63LE="
+    "pname": "System.Memory",
+    "version": "4.6.0",
+    "hash": "sha256-OhAEKzUM6eEaH99DcGaMz2pFLG/q/N4KVWqqiBYUOFo="
   },
   {
-    "pname": "Svg.Skia",
-    "version": "3.0.3",
-    "hash": "sha256-tQ8a1Gt92IPAXhEY9osBZXUZk2sXM19CWf4zt71mwk8="
+    "pname": "System.Memory",
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   },
   {
-    "pname": "System.Collections.Immutable",
-    "version": "8.0.0",
-    "hash": "sha256-F7OVjKNwpqbUh8lTidbqJWYi476nsq9n+6k0+QVRo3w="
+    "pname": "System.Numerics.Vectors",
+    "version": "4.6.0",
+    "hash": "sha256-fKS3uWQ2HmR69vNhDHqPLYNOt3qpjiWQOXZDHvRE1HU="
   },
   {
-    "pname": "System.Collections.Immutable",
-    "version": "9.0.3",
-    "hash": "sha256-9ZQAo1V0z+PCsEApWFAf7ryrfCnHb8ltUKtu2BKFYiI="
+    "pname": "System.Numerics.Vectors",
+    "version": "4.6.1",
+    "hash": "sha256-K8UAqG3LAvIDLW2Hf54tbp5KeQgOVyObQZhnnUAx8sc="
   },
   {
-    "pname": "System.Formats.Asn1",
+    "pname": "System.Reflection.Metadata",
+    "version": "9.0.0",
+    "hash": "sha256-avEWbcCh7XgpsSesnR3/SgxWi/6C5OxjR89Jf/SfRjQ="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
     "version": "6.0.0",
-    "hash": "sha256-KaMHgIRBF7Nf3VwOo+gJS1DcD+41cJDPWFh+TDQ8ee8="
+    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
   },
   {
-    "pname": "System.IO.Pipelines",
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.1.0",
+    "hash": "sha256-NyqqpRcHumzSxpsgRDguD5SGwdUNHBbo0OOdzLTIzCU="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.1.2",
+    "hash": "sha256-X2p/U680Zfkr622oc+vg5JYgbDEzE7mLre5DVaayWTc="
+  },
+  {
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "11.0.0",
+    "hash": "sha256-JkXREGxiyfsBR+i57HRyaJqnqATF5lYNlX2s8x9bs34="
+  },
+  {
+    "pname": "System.Text.Encoding.CodePages",
     "version": "8.0.0",
-    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
+    "hash": "sha256-fjCLQc1PRW0Ix5IZldg0XKv+J1DqPSfu9pjMyNBp7dE="
   },
   {
-    "pname": "System.Reflection.Metadata",
-    "version": "9.0.3",
-    "hash": "sha256-57O/tttsJHnDr/1+gVkv+qmfncoXxP0s2i5U0dYEma0="
+    "pname": "System.Text.Encodings.Web",
+    "version": "10.0.10",
+    "hash": "sha256-9pXOjNDFcHTbyGHL6Rro/saYm7jxSgOjlUJ+aLBQegM="
   },
   {
-    "pname": "System.Security.AccessControl",
-    "version": "4.5.0",
-    "hash": "sha256-AFsKPb/nTk2/mqH/PYpaoI8PLsiKKimaXf+7Mb5VfPM="
+    "pname": "System.Text.Json",
+    "version": "10.0.10",
+    "hash": "sha256-vlC76Dp0+NY2DC6O5vFm6b9loGJfg/tghOJfKS6i778="
   },
   {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "6.0.4",
-    "hash": "sha256-2e0aRybote+OR66bHaNiYpF//4fCiaO3zbR2e9GABUI="
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.6.0",
+    "hash": "sha256-OwIB0dpcdnyfvTUUj6gQfKW2XF2pWsQhykwM1HNCHqY="
   },
   {
-    "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "4.4.0",
-    "hash": "sha256-Ri53QmFX8I8UH0x4PikQ1ZA07ZSnBUXStd5rBfGWFOE="
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.6.3",
+    "hash": "sha256-GrySx1F6Ah6tfnnQt/PHC+dbzg+sfP47OOFX0yJF/xo="
+  },
+  {
+    "pname": "TestableIO.System.IO.Abstractions.Wrappers",
+    "version": "23.1.0",
+    "hash": "sha256-h3yZf1j6+OJqcY86Ju5lpaKMxH+qGTM/pilN+u8hN90="
+  },
+  {
+    "pname": "Testably.Abstractions.FileSystem.Interface",
+    "version": "11.1.0",
+    "hash": "sha256-tpB+O7BiQEMXqkbsXt+dl4YSzXQgcwn4qfkGoukcX/E="
   },
   {
-    "pname": "System.Security.Principal.Windows",
-    "version": "4.5.0",
-    "hash": "sha256-BkUYNguz0e4NJp1kkW7aJBn3dyH9STwB5N8XqnlCsmY="
+    "pname": "TextMateSharp",
+    "version": "2.0.4",
+    "hash": "sha256-6Bg2Iwnnm8wdM0zSo7G9ZJAtbZK4fGMBTb1ihDW6y7c="
   },
   {
-    "pname": "System.Threading.AccessControl",
-    "version": "9.0.6",
-    "hash": "sha256-XxdqPb0aNINWFL+QRpJ5hPLjGIzsyVBh2J2WF29fT84="
+    "pname": "TextMateSharp.Grammars",
+    "version": "2.0.4",
+    "hash": "sha256-BXEazW/AlvnjqlDq/5H6YXG1W6xSwoeAqiDxjY9ImKI="
   },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.21.2",
-    "hash": "sha256-gaK/5aAummyin6ptnhaJbnA0ih4+2xADrtrLfFbHwYI="
+    "version": "0.94.1",
+    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
+  },
+  {
+    "pname": "Unicode.net",
+    "version": "2.0.0",
+    "hash": "sha256-OkmaGayVPFHQj6XV4idY2MypeoYn/gmxs1IxsQkV8PU="
+  },
+  {
+    "pname": "Wcwidth",
+    "version": "4.0.1",
+    "hash": "sha256-r9HxW/S4CjLPd7f646KdYoXGUKgllrPqhMYOmJStwB4="
+  },
+  {
+    "pname": "Xaml.Behaviors.Animations",
+    "version": "12.2.0",
+    "hash": "sha256-vEjP5mW5FScl6kD7E3JaVxLJfYKBO6bEbfSlARyGf9I="
   },
   {
     "pname": "Xaml.Behaviors.Avalonia",
-    "version": "11.3.0.12",
-    "hash": "sha256-WlQP8FOWsLCtEjsGkE9nMkqSHCM4GJplypcL5Z0nmLY="
+    "version": "12.2.0",
+    "hash": "sha256-0sP8KmqVOIjG8X5zg4TExF/Rf4g+NUAKClTLoUzoUh4="
   },
   {
     "pname": "Xaml.Behaviors.Interactions",
-    "version": "11.3.0.12",
-    "hash": "sha256-uJJwWVobmI8k4pVqv7JwF8PVqQ93zW0/Imk2DJs3dLc="
+    "version": "12.2.0",
+    "hash": "sha256-U/lwJKx4RzCBvf1JHO6LYP02rEqo7e9o6o6Ak7Y/jzU="
   },
   {
     "pname": "Xaml.Behaviors.Interactions.Custom",
-    "version": "11.3.0.12",
-    "hash": "sha256-P3X37lZFI5TX7CKaXanLWP1FOvy6ZKvL7PIK7AeSBZ0="
+    "version": "12.2.0",
+    "hash": "sha256-21aUKiIkYep4s6Jx9sfaJNXJnP/PuNJHVQHRt4HQfMo="
   },
   {
     "pname": "Xaml.Behaviors.Interactions.DragAndDrop",
-    "version": "11.3.0.12",
-    "hash": "sha256-BYdJnZ0Rv9HKP3CKL0ZpUTr2xWnIRI756K8eIg8iAa4="
+    "version": "12.2.0",
+    "hash": "sha256-CkunNv9gHdTlr7Rl6lCsIs5S7m2X/pJk1+s5tTQk7UA="
   },
   {
     "pname": "Xaml.Behaviors.Interactions.Draggable",
-    "version": "11.3.0.12",
-    "hash": "sha256-SFRguBV/DefH6b9qlwf5bNx8P7G97weYBNJEHt8Afhk="
+    "version": "12.2.0",
+    "hash": "sha256-4ZGSeuzqHKA/MTjLsdhzhiM2lv9TSazQUBF7dsK8G5M="
   },
   {
     "pname": "Xaml.Behaviors.Interactions.Events",
-    "version": "11.3.0.12",
-    "hash": "sha256-DWwJEWUIKSlVWNgssGra7Vm/QFiKZY8yuHwGP0c5c8A="
+    "version": "12.2.0",
+    "hash": "sha256-Z0oU7e2bH+SruFZSC/nU+qjZJty8GvGWfidWzwWPR14="
   },
   {
     "pname": "Xaml.Behaviors.Interactions.Responsive",
-    "version": "11.3.0.12",
-    "hash": "sha256-JhfKxpVBK9KjnMwGHE+l2N73uiTEUibnsTxOhDbGigc="
+    "version": "12.2.0",
+    "hash": "sha256-8rMBeFYgyGToPH9mzAnFjgBI+oJZX7L/pO/HUorbSGE="
   },
   {
     "pname": "Xaml.Behaviors.Interactivity",
-    "version": "11.3.0.12",
-    "hash": "sha256-eXzvQO5CD/ELIjU0G53dS3NenA1S0M5utZ/lg/5YgW4="
+    "version": "12.2.0",
+    "hash": "sha256-6xd+PR3NF8VZKncqy43RgZ82Xn5SGhjXpyasNvzKkTs="
+  },
+  {
+    "pname": "Xaml.Behaviors.SourceGenerators",
+    "version": "12.2.0",
+    "hash": "sha256-qYdKiqm8vDqNh/aBvY4PvznRLcmgfEQ89KUffeQmekk="
   }
 ]
diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
index 66b0cd9d9f3f..ef4bfc4d89b4 100644
--- a/pkgs/by-name/sk/skeditor/package.nix
+++ b/pkgs/by-name/sk/skeditor/package.nix
@@ -9,21 +9,26 @@
 }:
 buildDotnetModule rec {
   pname = "skeditor";
-  version = "2.9.3";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "skeditorteam";
     repo = "skeditor";
     rev = "v${version}";
-    hash = "sha256-KC9s9FE/6te8JnLcSBZNQ05DpKFG7jT6eHDS6OWsOBU=";
+    hash = "sha256-I9dQkdVyMx0oEOKRFQvQuGPJwfFBDQh7pEgnyHSq8pA=";
   };
 
   projectFile = "SkEditor/SkEditor.csproj";
   executables = [ "SkEditor" ];
   nugetDeps = ./nuget-deps.json;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  # Native AOT requires trimming, while the dotnet hook disables trimming for
+  # non-self-contained publishes ("PublishTrimmed is implied by native
+  # compilation and cannot be disabled").
+  dotnetInstallFlags = [ "-p:PublishAot=false" ];
+
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
 
   nativeBuildInputs = [
     iconConvTools
@@ -39,7 +44,7 @@ buildDotnetModule rec {
       name = pname;
       desktopName = "SkEditor";
       exec = meta.mainProgram;
-      icon = "SkEditor";
+      icon = "skeditor";
       startupWMClass = "SkEditor";
       genericName = "Skript Editor";
       keywords = [
