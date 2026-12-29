From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kavita: 0.9.1.4 -> 0.9.2
Date: Tue, 29 Dec 2026 22:22:00 +0000
Message-ID: <609172.patch.c26c6bf52358@nixpkgs.nixlore.dev>
In-Reply-To: <609172@nixpkgs.nixlore.dev>
References: <609172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609172/commits/c26c6bf52358c1449febc48c3535f6d991e4abdb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kareadita/kavita/compare/v0.9.1.4...v0.9.2

Changelog: https://github.com/kareadita/kavita/releases/tag/v0.9.2
(cherry picked from commit f21c0bf961c9cc86891ce4de45e7561ab4466167)
---
 pkgs/by-name/ka/kavita/change-webroot.diff |  37 +-
 pkgs/by-name/ka/kavita/nuget-deps.json     | 628 +++++++++++----------
 pkgs/by-name/ka/kavita/package.nix         |  10 +-
 3 files changed, 361 insertions(+), 314 deletions(-)

diff --git a/pkgs/by-name/ka/kavita/change-webroot.diff b/pkgs/by-name/ka/kavita/change-webroot.diff
index 015ead155423..9c747b671ecb 100644
--- a/pkgs/by-name/ka/kavita/change-webroot.diff
+++ b/pkgs/by-name/ka/kavita/change-webroot.diff
@@ -1,21 +1,21 @@
 diff --git a/Kavita.Server/Controllers/FallbackController.cs b/Kavita.Server/Controllers/FallbackController.cs
-index 29012ba999512815ac5cdd45eccf2a01f228aae0..31d96c93580e211f4e444c0a4be3ee3099461544 100644
+index e91a370..b477e4f 100644
 --- a/Kavita.Server/Controllers/FallbackController.cs
 +++ b/Kavita.Server/Controllers/FallbackController.cs
-@@ -18,7 +18,7 @@ public class FallbackController : Controller
-             return NotFound();
+@@ -19,7 +19,7 @@ public class FallbackController : Controller
          }
  
+         Response.Headers.CacheControl = "no-cache";
 -        return PhysicalFile(Path.Combine(Directory.GetCurrentDirectory(), "wwwroot", "index.html"), "text/HTML");
 +        return PhysicalFile(Path.Combine("@webroot@", "index.html"), "text/HTML");
      }
  }
  
 diff --git a/Kavita.Server/Startup.cs b/Kavita.Server/Startup.cs
-index 924c9ceb0cafacbc873eaa9e16d184d215bb761d..46847d73f0da1e6c93b0e6120b256e1c1169d83f 100644
+index 439f68c..5680989 100644
 --- a/Kavita.Server/Startup.cs
 +++ b/Kavita.Server/Startup.cs
-@@ -48,6 +48,7 @@ using Microsoft.AspNetCore.StaticFiles;
+@@ -37,6 +37,7 @@ using Microsoft.AspNetCore.StaticFiles;
  using Microsoft.Extensions.Caching.Hybrid;
  using Microsoft.Extensions.Configuration;
  using Microsoft.Extensions.DependencyInjection;
@@ -23,7 +23,7 @@ index 924c9ceb0cafacbc873eaa9e16d184d215bb761d..46847d73f0da1e6c93b0e6120b256e1c
  using Microsoft.Extensions.Hosting;
  using Microsoft.Extensions.Logging;
  using Microsoft.Net.Http.Headers;
-@@ -275,8 +276,6 @@ public class Startup
+@@ -262,8 +263,6 @@ public class Startup
          app.UsePathBase(basePath);
          if (!env.IsDevelopment())
          {
@@ -32,7 +32,7 @@ index 924c9ceb0cafacbc873eaa9e16d184d215bb761d..46847d73f0da1e6c93b0e6120b256e1c
  
              // Update DB with what's in config
              var dataContext = serviceProvider.GetRequiredService<DataContext>();
-@@ -316,6 +315,7 @@ public class Startup
+@@ -303,6 +302,7 @@ public class Startup
          // Ensure static files is before our custom middleware stack
          app.UseStaticFiles(new StaticFileOptions
          {
@@ -40,7 +40,7 @@ index 924c9ceb0cafacbc873eaa9e16d184d215bb761d..46847d73f0da1e6c93b0e6120b256e1c
              // bcmap files needed for PDF reader localizations (https://github.com/Kareadita/Kavita/issues/2970)
              // ftl files are needed for PDF zoom options (https://github.com/Kareadita/Kavita/issues/3995)
              ContentTypeProvider = new FileExtensionContentTypeProvider
-@@ -534,7 +534,7 @@ public class Startup
+@@ -416,7 +416,7 @@ public class Startup
          try
          {
              var htmlDoc = new HtmlDocument();
@@ -50,16 +50,10 @@ index 924c9ceb0cafacbc873eaa9e16d184d215bb761d..46847d73f0da1e6c93b0e6120b256e1c
  
              var baseNode = htmlDoc.DocumentNode.SelectSingleNode("/html/head/base");
 diff --git a/Kavita.Services/DirectoryService.cs b/Kavita.Services/DirectoryService.cs
-index 38c88eeead9812895046e776667c9540bf4662a5..79ac745ef2f8ae630d74d605083a5b597aedbcec 100644
+index 6ad7a7d..ac04e91 100644
 --- a/Kavita.Services/DirectoryService.cs
 +++ b/Kavita.Services/DirectoryService.cs
-@@ -1,4 +1,4 @@
--﻿using System;
-+using System;
- using System.Collections.Generic;
- using System.Collections.Immutable;
- using System.IO;
-@@ -66,7 +66,7 @@ public class DirectoryService : IDirectoryService
+@@ -76,7 +76,7 @@ public class DirectoryService : IDirectoryService
          ExistOrCreate(SiteThemeDirectory);
          FaviconDirectory = FileSystem.Path.Join(FileSystem.Directory.GetCurrentDirectory(), "config", "favicons");
          ExistOrCreate(FaviconDirectory);
@@ -69,16 +63,10 @@ index 38c88eeead9812895046e776667c9540bf4662a5..79ac745ef2f8ae630d74d605083a5b59
          ExistOrCreate(CustomizedTemplateDirectory);
          TemplateDirectory = FileSystem.Path.Join(FileSystem.Directory.GetCurrentDirectory(), "EmailTemplates");
 diff --git a/Kavita.Services/LocalizationService.cs b/Kavita.Services/LocalizationService.cs
-index 5597f05cf65dac448bc893aeee8e6ecc0a0d58c7..c8b2746d45d547d4544ef2022c8bcc360772383f 100644
+index d0dd303..08cd6d1 100644
 --- a/Kavita.Services/LocalizationService.cs
 +++ b/Kavita.Services/LocalizationService.cs
-@@ -1,4 +1,4 @@
--﻿using System;
-+using System;
- using System.Collections.Generic;
- using System.Linq;
- using System.Text.Json;
-@@ -51,9 +51,7 @@ public class LocalizationService : ILocalizationService
+@@ -57,9 +57,7 @@ public partial class LocalizationService : ILocalizationService
          }
          else
          {
@@ -89,4 +77,3 @@ index 5597f05cf65dac448bc893aeee8e6ecc0a0d58c7..c8b2746d45d547d4544ef2022c8bcc36
          }
  
          _cacheOptions = new MemoryCacheEntryOptions()
-
diff --git a/pkgs/by-name/ka/kavita/nuget-deps.json b/pkgs/by-name/ka/kavita/nuget-deps.json
index 43d928b7fec3..2d95bf341be5 100644
--- a/pkgs/by-name/ka/kavita/nuget-deps.json
+++ b/pkgs/by-name/ka/kavita/nuget-deps.json
@@ -1,4 +1,19 @@
 [
+  {
+    "pname": "AngleSharp",
+    "version": "1.5.0",
+    "hash": "sha256-290+oGXJRDf3q06rRrcQmg3XbKYhgIa6xjn5vUJWRJ4="
+  },
+  {
+    "pname": "AngleSharp",
+    "version": "1.8.3",
+    "hash": "sha256-k8xv12rm5FCqNfTzixp18gG1RO2OM24CA1tpyyXYHr0="
+  },
+  {
+    "pname": "AngleSharp.Css",
+    "version": "1.1.3",
+    "hash": "sha256-Q4sQb2KrlsMQ+kdE63viowLjkEHfWgQfwJDMQtrjyR8="
+  },
   {
     "pname": "AutoMapper",
     "version": "12.0.1",
@@ -9,11 +24,6 @@
     "version": "12.0.1",
     "hash": "sha256-IfFPa1nHf9cT07gBH5/K6VfiabcHtjjO6X0oV92TWj4="
   },
-  {
-    "pname": "BouncyCastle.Cryptography",
-    "version": "2.6.2",
-    "hash": "sha256-Yjk2+x/RcVeccGOQOQcRKCiYzyx1mlFnhS5auCII+Ms="
-  },
   {
     "pname": "Cronos",
     "version": "0.13.0",
@@ -61,18 +71,13 @@
   },
   {
     "pname": "Hangfire",
-    "version": "1.8.24",
-    "hash": "sha256-Qvd4nFh2EQLiTKPs++zLXdIJMnSO3MbEXy3qajII/wM="
+    "version": "1.8.25",
+    "hash": "sha256-cgfYZJG5pH/kDouHNPFMiqhGFwETcW9QZSrg4F2GdiY="
   },
   {
     "pname": "Hangfire.AspNetCore",
-    "version": "1.8.24",
-    "hash": "sha256-fzwIxgw/0AxqEkFOqH5qB+SNwi8sZIlGlSaHPOPRL44="
-  },
-  {
-    "pname": "Hangfire.Core",
-    "version": "1.6.17",
-    "hash": "sha256-2ir8fLJJyWLxGTp2U12Pm6quH+uyJDfJvI2wRK2EIk8="
+    "version": "1.8.25",
+    "hash": "sha256-/p0jxE5ryErBYsGhTGZXgGk03QsbfiqCCq6NveCnYBE="
   },
   {
     "pname": "Hangfire.Core",
@@ -81,33 +86,28 @@
   },
   {
     "pname": "Hangfire.Core",
-    "version": "1.8.24",
-    "hash": "sha256-bNWFrGyLz5n/7Ulew8f+KKWyvTHX2OZKpe7O7WQrwC8="
+    "version": "1.8.25",
+    "hash": "sha256-FALaEb7SptFPdiM7M9IoqVYOs45NGm516fz0o+t/1PY="
   },
   {
     "pname": "Hangfire.InMemory",
     "version": "1.0.0",
     "hash": "sha256-nwMCtNl2TEJiUrG07EIEQZS8efb7/0iNgMa83ruPSTo="
   },
-  {
-    "pname": "Hangfire.MaximumConcurrentExecutions",
-    "version": "1.1.0",
-    "hash": "sha256-xkAEW9jG1pc8vRwICyJUTgRg5mEyYOdQoXXpVuAhIaA="
-  },
   {
     "pname": "Hangfire.NetCore",
-    "version": "1.8.24",
-    "hash": "sha256-fKEPeO6y31qfetzRcbxMFbE7RcELpR/t6lDr1MWIJ3A="
+    "version": "1.8.25",
+    "hash": "sha256-uNISJoZCdUUCtT3EiEEzKoXwQNPb2nQpwjgfpAQb588="
   },
   {
     "pname": "Hangfire.SqlServer",
-    "version": "1.8.24",
-    "hash": "sha256-Q8LGel2WJgwth4Cyj+s87uthWubLEU//5Pm/GZffNbk="
+    "version": "1.8.25",
+    "hash": "sha256-adEgmzJnV4rwRb8cFzfsvi27p4Ct0XgMDoLrD3J6uT0="
   },
   {
     "pname": "HtmlAgilityPack",
-    "version": "1.12.4",
-    "hash": "sha256-58ohjvtRXFwfY46Hny9GWL2r6KwZzkJWHFXwIWjkaHU="
+    "version": "1.13.1",
+    "hash": "sha256-/D9UnhyG7/HubnrYcqfA9awhzuCT0PYG+CcLPpN6/M4="
   },
   {
     "pname": "Humanizer.Core",
@@ -116,18 +116,18 @@
   },
   {
     "pname": "MailKit",
-    "version": "4.17.0",
-    "hash": "sha256-LGruedMrHrI0AXHcXOFxsYP2awwPbrC9Q41AeQk4+9U="
+    "version": "5.1.0",
+    "hash": "sha256-btgC+cgyji+u5stPZtlOmpxEBmyPyD4zzv5iOkEOEPU="
   },
   {
     "pname": "Markdig",
-    "version": "1.3.2",
-    "hash": "sha256-rlIUsV0QBtkdXHsWvJAREQr5XYNQWOGKMOgOKMJ48Zo="
+    "version": "1.6.0",
+    "hash": "sha256-WkFmiIGyhqpTGtN7XJ1MiL9o2l3xzsnxKPT84I5RC7I="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication",
-    "version": "2.3.10",
-    "hash": "sha256-Dc+FaTR5Zit4YUHjYIeExAXfbRMG4JIzfyd6n2JONFs="
+    "version": "2.3.13",
+    "hash": "sha256-uH0M6pT+i9epD+uk8tvagV+wBRRjU+zoS+l8aiQO220="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.Abstractions",
@@ -136,28 +136,28 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.Abstractions",
-    "version": "2.3.0",
-    "hash": "sha256-UwMVhuE3TBEO7G0QJrghhYrgkYw2p9WR87yHQ1ty2RI="
+    "version": "2.3.11",
+    "hash": "sha256-tFEk6C2mlDdqiM7DE3TDRs63GSPWm+vb0dTUfPx94Ow="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.Cookies",
-    "version": "2.3.11",
-    "hash": "sha256-k3e4HnTNtL9QYwUR6AKEd6Nw/2IAtDdQsq2DygA85tw="
+    "version": "2.3.14",
+    "hash": "sha256-tJGzEgjChK41elqHS8VH0yXY/o88e3acUEeQ48t1gws="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.Core",
-    "version": "2.3.9",
-    "hash": "sha256-AEr/H0mp2Kh41UIDg2St2zNMLOQNulxKCUEOuWAsqjY="
+    "version": "2.3.12",
+    "hash": "sha256-GdA2tMexBu+19b/ttuGEQ5Wg+eXaIy58VwkRzD/DFU0="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
-    "version": "10.0.11",
-    "hash": "sha256-HK+YNKX76vBkfqJaobygRjhF+juBasan8Qi6+aB6tyA="
+    "version": "10.0.16",
+    "hash": "sha256-WgnX9GhkpJ50IED1qMguwu5oVg2K9OjoPlQs9R/PuQ8="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
-    "version": "10.0.11",
-    "hash": "sha256-QJT97xf0AFQFqr85zvyGJxt/68jWTFnNd7a/Ljx7TcE="
+    "version": "10.0.16",
+    "hash": "sha256-Bkgt6fHDeMaviWYSPWybgrh2h0g2gokmuNi4g1i16FQ="
   },
   {
     "pname": "Microsoft.AspNetCore.Authorization",
@@ -176,18 +176,23 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
-    "version": "10.0.11",
-    "hash": "sha256-WlCfhVYRIbwiN7m/ufzLAk4iLaCieosx4beEuDyl1ho="
+    "version": "10.0.16",
+    "hash": "sha256-Wsa78BvqosYMFdhycPDzjfyLp9LIY9VjuiQnTS93eog="
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
     "version": "2.3.0",
     "hash": "sha256-f7pqTLIV33TjvxjMYsy6LK75Zr1lcfQt0oTP9jOb3kk="
   },
+  {
+    "pname": "Microsoft.AspNetCore.Cryptography.Internal",
+    "version": "2.3.11",
+    "hash": "sha256-Pgi9HjigLgfobBtvbWroXvVvuvndc8uT6/0dHBUxSsM="
+  },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.KeyDerivation",
-    "version": "10.0.11",
-    "hash": "sha256-CZTS51h6cWQwXQRgddyLWM+vwXsvF8W2qRGNylJSM18="
+    "version": "10.0.16",
+    "hash": "sha256-a/q8xYE3SoWGHISE4FQaXDBDUhUyECy1DW6okkt/bFo="
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.KeyDerivation",
@@ -196,28 +201,28 @@
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection",
-    "version": "10.0.11",
-    "hash": "sha256-bRFdI7XEUBIENvpC7KiWAvZA1ap/CEoWeJCKIckX4yo="
+    "version": "10.0.16",
+    "hash": "sha256-gyHfylEF/W1X0wqds7I6u5dGgccGdmcsqYX0+LLZXWk="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection",
-    "version": "2.3.9",
-    "hash": "sha256-tu9yJ1zyy7ViYbR8J9jKrxn42HfGNZcB/m3tbMYurMM="
+    "version": "2.3.12",
+    "hash": "sha256-mtCJdLLWDPnOmwNAnqSYwTnS+gLzfhWQgalzq9Rimps="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-wJKFqBW+X6ce4P164tIkrfnGjsvwltzQkq8YE8fOT1s="
+    "version": "10.0.16",
+    "hash": "sha256-4l1usWmWch7MLgSvIIaUsDTyBNfzeFZ+8i/ArdruMec="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
-    "version": "2.3.0",
-    "hash": "sha256-gSml/qrlqEyA1XM65hWYJA6oTUk9fT5wqe4cAbSBDd4="
+    "version": "2.3.11",
+    "hash": "sha256-/HpjQLtXifCbUDBI1tGLoW25wo88nyMZeK7AuTqJmA0="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.EntityFrameworkCore",
-    "version": "10.0.11",
-    "hash": "sha256-K60RxOPNzvSyGbWiBIkyRbjZj38njU1vQQ62yjtkqes="
+    "version": "10.0.16",
+    "hash": "sha256-TZ4xYUyryUavKi8vXi4qjFKWIiS0CWhptnAxtacV8DY="
   },
   {
     "pname": "Microsoft.AspNetCore.Hosting.Abstractions",
@@ -226,18 +231,18 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Hosting.Abstractions",
-    "version": "2.3.0",
-    "hash": "sha256-gtiRMQA5kO1biIVaBLjSq0/jVVpiI8WzS136z/Ex1zs="
+    "version": "2.3.11",
+    "hash": "sha256-AP3zqzVH1rQde5Q+jkFf621d9MT/t0znsp+dw1as9Z8="
   },
   {
     "pname": "Microsoft.AspNetCore.Hosting.Abstractions",
-    "version": "2.3.11",
-    "hash": "sha256-AP3zqzVH1rQde5Q+jkFf621d9MT/t0znsp+dw1as9Z8="
+    "version": "2.3.14",
+    "hash": "sha256-kIwZTjPmoRU4htNxEC2aj6+KwC9lGGNDBUhZt1cd9mk="
   },
   {
     "pname": "Microsoft.AspNetCore.Hosting.Server.Abstractions",
-    "version": "2.3.10",
-    "hash": "sha256-5kipSlimeuvA3ZWUQTkzp3dImN8NLJUeIaXzr4ddKzw="
+    "version": "2.3.13",
+    "hash": "sha256-uCODK9MfMJRaAFPzAJKPfZs2e3vqb4riQYzbCLizeGk="
   },
   {
     "pname": "Microsoft.AspNetCore.Http",
@@ -246,13 +251,13 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Http",
-    "version": "2.3.0",
-    "hash": "sha256-ubPGvFwMjXbydY1gzo/m31pWq5/SsS/tGRtOotHFfBU="
+    "version": "2.3.11",
+    "hash": "sha256-Wy+HphsrkH6r9ljPfQ+k1bgL/nsUKR5A9iCJ7DP33d4="
   },
   {
     "pname": "Microsoft.AspNetCore.Http",
-    "version": "2.3.9",
-    "hash": "sha256-XuOH9M6qd6XFz15TnWNnNCVd567B5BCb0wfl0Xoz5g4="
+    "version": "2.3.12",
+    "hash": "sha256-aXJG/CHxIdPr2Lhcr9iVrQLQLFGL74pQSoIpIdxSDsQ="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Abstractions",
@@ -261,13 +266,18 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Abstractions",
-    "version": "2.3.0",
-    "hash": "sha256-NrAFzk5IcxmeRk3Zu+rLcq0+KKiAYfygJbAdIt2Zpfk="
+    "version": "2.3.10",
+    "hash": "sha256-TlgQug0JPR5vsFsxU0btpa4SbLSLLKZ2T8izyZpkZtM="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Abstractions",
-    "version": "2.3.10",
-    "hash": "sha256-TlgQug0JPR5vsFsxU0btpa4SbLSLLKZ2T8izyZpkZtM="
+    "version": "2.3.11",
+    "hash": "sha256-TZ29MQF9aJ+Iy3NSszVVDypEv7wXhWfLf5dp1uxxuCA="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.Http.Abstractions",
+    "version": "2.3.13",
+    "hash": "sha256-pB5cs0GZoU8rxOFdSKYcrlwWaWmCVI8Ej3tpBs6PQvM="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Connections",
@@ -286,18 +296,18 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Extensions",
-    "version": "2.3.0",
-    "hash": "sha256-sOVwC5wK5w85R+HbYkBlfPpmknyAEig3g0uVnTSGwhI="
+    "version": "2.3.11",
+    "hash": "sha256-MIlX/WRqRdpJky0ya8lSxp2qR3Bp8152BroMCI8qMTg="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Extensions",
-    "version": "2.3.11",
-    "hash": "sha256-MIlX/WRqRdpJky0ya8lSxp2qR3Bp8152BroMCI8qMTg="
+    "version": "2.3.12",
+    "hash": "sha256-PGiTx6fcklzi6YBGAt0QQknctyxGVjoHCASBKJ+U6XI="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Extensions",
-    "version": "2.3.9",
-    "hash": "sha256-117nBKPITpEQrYY+nE6jaOx0R9QkkYpakCq8JnoTgN8="
+    "version": "2.3.14",
+    "hash": "sha256-OkJovVWjl4eENQBNSE8SU2scdiOBRNIZhnvghRKIr/8="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Features",
@@ -306,18 +316,18 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Features",
-    "version": "2.3.9",
-    "hash": "sha256-9VJKZ5adBKRrVp+XRWEQiazv9Q6jj7noT/X693djVgQ="
+    "version": "2.3.12",
+    "hash": "sha256-N5ccY0FCdFnbtwfuj+rFt/LUS+1D/uZ8edUvEvrXwpI="
   },
   {
     "pname": "Microsoft.AspNetCore.Identity",
-    "version": "2.3.12",
-    "hash": "sha256-1ybsrVA50zOvxqXn911iIrag42jpnamXodVXfK7Yykc="
+    "version": "2.3.15",
+    "hash": "sha256-TRYY0p34BwsSw1s24bTRE3YmkgtkXR65lVqVpdW+/pw="
   },
   {
     "pname": "Microsoft.AspNetCore.Identity.EntityFrameworkCore",
-    "version": "10.0.11",
-    "hash": "sha256-HpnbBdRHTA7PdtlfPSozS56uelP3UubR7jWJeFLhSFM="
+    "version": "10.0.16",
+    "hash": "sha256-vIfycx6jYtJR6L56ppmSDIOB8zchPYzsGh+HxdwjWtE="
   },
   {
     "pname": "Microsoft.AspNetCore.Routing",
@@ -351,8 +361,8 @@
   },
   {
     "pname": "Microsoft.AspNetCore.StaticFiles",
-    "version": "2.3.12",
-    "hash": "sha256-G7sIHQLPqndC3UxtZPJd3dQJo4sePiLOHxrbV2f6Ba4="
+    "version": "2.3.15",
+    "hash": "sha256-wtHIUZUnSLibwFeHfd/miie+sB3lQms4EcT7vzRcLS8="
   },
   {
     "pname": "Microsoft.AspNetCore.WebSockets",
@@ -366,8 +376,8 @@
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "2.3.0",
-    "hash": "sha256-oJMEP44Q9ClhbyZUPtSb9jqQyJJ/dD4DHElRvkYpIOo="
+    "version": "2.3.11",
+    "hash": "sha256-HAGuLuTRLkTTcP9oqRpqPYQmIzQTecUWHI/UTAJ2iMY="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -416,8 +426,8 @@
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "10.0.11",
-    "hash": "sha256-zCXkQ7XmO+2ZyEb1hPwr6S8HfLBC6qN2w5wke+qGb5c="
+    "version": "10.0.16",
+    "hash": "sha256-1BCt42OKRESc2Q7gHdHbXAfxzxsFRa2AEWgvf+FuHSY="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
@@ -426,38 +436,38 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.11",
-    "hash": "sha256-j+DNpi5fd077QGMKu09LKD3fV5qWmswsuypp+s5gH/0="
+    "version": "10.0.16",
+    "hash": "sha256-oiTWRnXit+189aGVJH+EduxKz8QUsLwLfVFhCVrLeIQ="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-F4Cp4dWQx3MXPu2MKaWI8H7JIoTP8J8gTfgex3N6QTU="
+    "version": "10.0.16",
+    "hash": "sha256-HoOARkr14wR9uaLvDM+FYd+LjCdj8bEF23xwOIEXxCA="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.11",
-    "hash": "sha256-WX2Z7E3wYXDfQ032C33ebQpbfD8WbuFbL/yU8XBEw7c="
+    "version": "10.0.16",
+    "hash": "sha256-AUFjTaisGYDw1Ra4yBP4AgGj2oG4cL/mAC4MGPvMpvs="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "10.0.11",
-    "hash": "sha256-4U1Ovp1F2KvfDSjxdFgz6tSuLxXblZ0Glp8NzqVOnrg="
+    "version": "10.0.16",
+    "hash": "sha256-6k2TY4EuKKIYsbXg5npGUddvUlwvKOi0qY5nb4OaXlY="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.11",
-    "hash": "sha256-aMfOqNSXcSk9yJnzWig0+Zk8pBl2/Z9Fw6GxmfTlsMM="
+    "version": "10.0.16",
+    "hash": "sha256-yu8tfqF+KFDRwXE12gJhee2W+MbWxAoz4JfzWtWVm+w="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite",
-    "version": "10.0.11",
-    "hash": "sha256-R4xhxP4ZZuHJ4nCpt5GeflxxPCrwPtMHzWrr/kE+21M="
+    "version": "10.0.16",
+    "hash": "sha256-n7Z5tscNP1+YFWtiL9dX7HMTvgRhsF0Wkv1z611zJMM="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "10.0.11",
-    "hash": "sha256-V44eYx25lkySJsh3nOKYbdylei3UhJCX4d1bGf0IWRk="
+    "version": "10.0.16",
+    "hash": "sha256-smUXT+FLXjXLPNNSIUf4DEiBPP5omxEXdLG2jVM1Fb0="
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
@@ -466,8 +476,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-hhLHPCS06OOGQMlQT3KXU7x5dSp6BN48njsGY/aOFqA="
+    "version": "10.0.13",
+    "hash": "sha256-v2br5DhFGjSVViyPuFOpOdnodeZbBAY3tmzhayMT57E="
+  },
+  {
+    "pname": "Microsoft.Extensions.Caching.Abstractions",
+    "version": "10.0.16",
+    "hash": "sha256-pIrCr77diWiG8w5oDbU5AcKq041zC6L58K1zgOeetD4="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
@@ -476,13 +491,18 @@
   },
   {
     "pname": "Microsoft.Extensions.Caching.Hybrid",
-    "version": "10.9.0",
-    "hash": "sha256-o3hcc3MNXpNaDZirukdblYqWtfHzo5hpd7kc6YXOz1I="
+    "version": "10.11.1",
+    "hash": "sha256-HNe4xt2rn0ZAO0FwJdH8vw50lrg2HKLHmtF3FyT4Fig="
+  },
+  {
+    "pname": "Microsoft.Extensions.Caching.Memory",
+    "version": "10.0.13",
+    "hash": "sha256-yelCZXR03Krk61Xd/QVNixS/U8TnOz0d/wVcyMys++4="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.11",
-    "hash": "sha256-1LXlZK3RnwIxdFqG+8BH0+lc7NhKjA99xN2fe/nIq2I="
+    "version": "10.0.16",
+    "hash": "sha256-KGhWigTBYjz8Y0zjL3sCE+pbMzvq6LTPpTY7jt7V4yM="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -491,8 +511,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.11",
-    "hash": "sha256-hhXsutV4pzMdy8CCG12Pqh4jV/emiQsuWUl1WpClZOs="
+    "version": "10.0.16",
+    "hash": "sha256-NT+hXOzF4BVvwBczUZSnR99NMPISOycLqCCbL18GvkE="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -501,8 +521,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-gx/afsc4v9zRAUPsiySt6BcZVSMc9QJE4vqJMQpiOPk="
+    "version": "10.0.16",
+    "hash": "sha256-X/6Gw3Ptors1yPczlzWQWPY4IA9vh03AgtNdysqpi10="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -526,8 +546,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.11",
-    "hash": "sha256-qcSKa+uJdahahMucYIIUO1pg/zrlsHlK1kg/lWHP/qo="
+    "version": "10.0.16",
+    "hash": "sha256-tDC4nKHIReIltQkKilGpHcl/9I9QpbaWXCR/6ebsBj8="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
@@ -536,33 +556,33 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.CommandLine",
-    "version": "10.0.11",
-    "hash": "sha256-9vla+fmeValSMtmZxlNv1IoOhOMCWJtvPREX4OXvPZA="
+    "version": "10.0.16",
+    "hash": "sha256-bGW2f2H3b+s7QVTfLfUdmt+ExQVIUI8X3YZ2Q+3+VFU="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
-    "version": "10.0.11",
-    "hash": "sha256-3/OjBiZUrSI7Bekj+MCUmeMseCJmwS3wL1kYeEoJtB4="
+    "version": "10.0.16",
+    "hash": "sha256-CO5QdwZ4H+0yu3UIbMOtp4v4YwNaxJb8tNaXpZvLzmU="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.FileExtensions",
-    "version": "10.0.11",
-    "hash": "sha256-U1Sfq/12RMtjKau0bwR8emdja0JfW+N+lgIi+du4yAo="
+    "version": "10.0.16",
+    "hash": "sha256-MoKMwUsxvbV2qKEK7KXh8xIbPFN5gxfHbJ5145gTkik="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "10.0.11",
-    "hash": "sha256-kd/4oufTKaitTqzHoZg8OQ0PZS9OOWI3tKFJiVW4KrY="
+    "version": "10.0.16",
+    "hash": "sha256-4p0vqM/zEPP7GaeA1zxjBT2StGj/nXH6v3h2/GptWTs="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.UserSecrets",
-    "version": "10.0.11",
-    "hash": "sha256-3SDfsz/hThd6HXjVp1htZR9wsLACCQPH/ynZ8Xx37bA="
+    "version": "10.0.16",
+    "hash": "sha256-Ncm7pjV6fqutlZ9nxnVbFvPks1ZitS4e26TKTv+PyPA="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.11",
-    "hash": "sha256-xuwGge8n7OjS+uS85QiR0LdDORIJ1gm6w3hMXtvuWj8="
+    "version": "10.0.16",
+    "hash": "sha256-aLt0OZm1GoEz40cd3Sa282IUewf1IxFKN+/157NImPc="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -581,8 +601,13 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-5PZeQgWmVo8K+7GgKEVAd6xcn+3XVNVzT4cg/DBtjqY="
+    "version": "10.0.13",
+    "hash": "sha256-Z2+btHojrzSfhbb0X3HXpjTbYKcbXJ83DQNyFajzrIw="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.16",
+    "hash": "sha256-IdrVCcOq3GhfvCWCwAJc1HuOiqw+IimMQntqiOhxO5o="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -626,8 +651,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.11",
-    "hash": "sha256-hWKqLT0Ix5FibpGrr4/crZpSfKHPCe+sfWzWWu3Ykgw="
+    "version": "10.0.16",
+    "hash": "sha256-dqzsslYPPEIyU9zfx24OiFvL1Y1Zukgjh+wuzIZqlpM="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
@@ -636,8 +661,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.11",
-    "hash": "sha256-cWitHAjZLDzvSzli/C9+BfD7PDSL4c2HzwVdvj/t6PU="
+    "version": "10.0.16",
+    "hash": "sha256-aZYZv7vIkpU4ri0rpfXGPdR2MA3D6kn8r6RfGHGrii8="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -646,8 +671,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-JSjnETAdUU/8ymeWP1OKoXu5sS5COEqwQR4OpiUnavI="
+    "version": "10.0.16",
+    "hash": "sha256-62XKCdjxzW17VFRRegelmdaoXWQN1B4WM95kR/m8wUI="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -661,8 +686,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-4NmJ1/Fgbn45wcD8iy0wV0aU//mCsrcwmLmzHpwJGqU="
+    "version": "10.0.16",
+    "hash": "sha256-Bvaizs8mMrS4SiVAHo7aGv09y6AHFbDosPQ2C6XsqnE="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
@@ -676,18 +701,18 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "10.0.11",
-    "hash": "sha256-XKXZuA0PDC+bNOKU9PJXs7uazkSaw0GrMShVbk6VdWA="
+    "version": "10.0.16",
+    "hash": "sha256-q4oav86+v5Vn6kNOs4ahB98xSEZ1+tU1ES7f8CJW2LM="
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "10.0.11",
-    "hash": "sha256-PhOghJRLqX//zef4FTRk4uKIq0v2Kx04J2FusJgOw0o="
+    "version": "10.0.16",
+    "hash": "sha256-vKdm30bXtpVKXvc8WqT5ttXVS1qFjVRMBHcQlT728uE="
   },
   {
     "pname": "Microsoft.Extensions.Hosting",
-    "version": "10.0.11",
-    "hash": "sha256-3XEafns0atVGeWWcJg0Y93tO78gIMtYXRfzU619OWzk="
+    "version": "10.0.16",
+    "hash": "sha256-hkYD9GgSaJ+E1WX/2JcsXgmwSnNCTZzDrTquYECXJCs="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
@@ -696,8 +721,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-8rr3hfiZ649GUTB0t4+R8Yjo+H3ch5yyl5DICPPNv8I="
+    "version": "10.0.16",
+    "hash": "sha256-+D1hAZA9dGkMvKAm4QgmB2wT9ldiPV4+tnm4ttv72+8="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
@@ -711,18 +736,18 @@
   },
   {
     "pname": "Microsoft.Extensions.Identity.Core",
-    "version": "10.0.11",
-    "hash": "sha256-SsmQUacaO6uo91S6KRrfxhTKdM3gvPRV/ZZ9v/gZR40="
+    "version": "10.0.16",
+    "hash": "sha256-NR14Yjfhn6pdjSURrVtAPp8ZCw+CCljRaoa7BsabFWc="
   },
   {
     "pname": "Microsoft.Extensions.Identity.Core",
-    "version": "2.3.11",
-    "hash": "sha256-bIRULpKXEieyr8mbpNuO9kRquDe6clewlZV/R7RhKQU="
+    "version": "2.3.14",
+    "hash": "sha256-tO3BUizub0k16ht0QhPvcyuZhx+LIgcnPqYiLklIzOc="
   },
   {
     "pname": "Microsoft.Extensions.Identity.Stores",
-    "version": "10.0.11",
-    "hash": "sha256-p6z0qrOh/VISAVUY2ZJY1qdAH7gE2+RYcLb53CKMasg="
+    "version": "10.0.16",
+    "hash": "sha256-gkZHKQ6buiaGEbwC5xKS4Kjs5o20G4ufezXkrdot26M="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -731,8 +756,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.11",
-    "hash": "sha256-K8MjBeYsxUdOyY5+QryOojGfc4AkE/FHqrx5MxSuZhU="
+    "version": "10.0.16",
+    "hash": "sha256-TLZD9AiFcgkVY/sxp474oxYIEtvuA9sjShztsp+BmU4="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -756,8 +781,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-HdUH2q55lbAwMswMdQjX01DrgaxegtbyMo4VYezhB1o="
+    "version": "10.0.13",
+    "hash": "sha256-jAn0MoqAFxa4mXcH+1ZwE9sZOTW0755piXyD3JxWyLE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.16",
+    "hash": "sha256-lyPsmBWMQr2t7QyEn9NUnoqtSDM+wAHEaw0TP4sG9OQ="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -791,28 +821,28 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Configuration",
-    "version": "10.0.11",
-    "hash": "sha256-UtMmi9ZlS4hUXQurxTJ3MAZLWcp5z1UyMxkK4ab8HYA="
+    "version": "10.0.16",
+    "hash": "sha256-XvSBgs/E1ylv28N+qPoKOvBjv1p2M2Tp5EYjixAKd6Q="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Console",
-    "version": "10.0.11",
-    "hash": "sha256-yC7fdI8lbD8FOjkHehbuPZkkkyoc4YuAhd9fnls3NDc="
+    "version": "10.0.16",
+    "hash": "sha256-iGUHnwJDiflZgog6lNHjFB6XPG2K6OwjPvmIn9jfk20="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Debug",
-    "version": "10.0.11",
-    "hash": "sha256-mqyhIr7FqqaHudtyPRNV5v+RTsh3aI1/AAqLtuG+OIE="
+    "version": "10.0.16",
+    "hash": "sha256-6WAzMPNAChTKj6x5FKP1MnhubDTyVLSlD5vkJaKv3ZU="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventLog",
-    "version": "10.0.11",
-    "hash": "sha256-z7oIQzJ90GemCfAptGxqiKNpyiAxGqdEExLMC4P6x/M="
+    "version": "10.0.16",
+    "hash": "sha256-bxOn67rXqgLsWYZzQfjqALN47p+VmOMJ7z6hmNkAOdA="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventSource",
-    "version": "10.0.11",
-    "hash": "sha256-osoraN03ksCKPYl5PBB/5snDb2s9nr3HMoP0rZHhfW4="
+    "version": "10.0.16",
+    "hash": "sha256-+H5dU0rFEGiMR+f2N7aSU7UFBlUfj2j/4QaXNhfrHM0="
   },
   {
     "pname": "Microsoft.Extensions.ObjectPool",
@@ -831,8 +861,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.11",
-    "hash": "sha256-djBqHYNsYC427UNbkyBo9x9lAtX2Ls460ixdRrSdMa8="
+    "version": "10.0.13",
+    "hash": "sha256-2IXVR6Nzd0E94EBm+/mE3kA1m4dwGPJMOukMCyLgPs4="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "10.0.16",
+    "hash": "sha256-T5DQhXncd5HaOVz6WUOCPU+PjgMRUCUODtWiqNGZhoA="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -861,8 +896,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.11",
-    "hash": "sha256-sx6aAZ3i7yZVIzqVcs+W8zT1V/nEua/ZwfnHRJX2Nxo="
+    "version": "10.0.16",
+    "hash": "sha256-F5zgjg4XSczmwgbFIg5mcqFcRPE/+DzogKFrfriFoIA="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
@@ -876,8 +911,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.11",
-    "hash": "sha256-4z+bHf8r4cFzX2VwW3HdZ44yBjZpfhYzlgzkdpbS7o0="
+    "version": "10.0.13",
+    "hash": "sha256-el8dy8xue5TLPnwY0irO9YI5Sf6UtAdq0g/wVzIsbm8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "10.0.16",
+    "hash": "sha256-lAwjv417J6mbvLKy3QfeT5ORTiTPoElMi/uSE1CRP/Q="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -916,18 +956,18 @@
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "8.22.0",
-    "hash": "sha256-7bBFHdYh/nftSX7dodUj17SB0jb2hmumyYihn53kZAw="
+    "version": "8.25.0",
+    "hash": "sha256-N+0/hasUF6fGSfxsy4PsWSoU91RFBrON9CqMVwgiA64="
   },
   {
     "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "8.22.0",
-    "hash": "sha256-8TW85/8cHUZaQrVb68YYzvF3m6l20acJ+JCOoAP0FRI="
+    "version": "8.25.0",
+    "hash": "sha256-MOj90SXhZEYOTAdPzySYr7rcamwe5pWH+1iXXXPQ/WA="
   },
   {
     "pname": "Microsoft.IdentityModel.Logging",
-    "version": "8.22.0",
-    "hash": "sha256-yUuLjrNf/kqVf1W2txx2GKc0tqM6IqOlcJkno8pVhP8="
+    "version": "8.25.0",
+    "hash": "sha256-ZqX/gDP6Lk2ARDxV5LkgqGfQBXecQtqhod88bctTyc4="
   },
   {
     "pname": "Microsoft.IdentityModel.Protocols",
@@ -946,29 +986,24 @@
   },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "8.22.0",
-    "hash": "sha256-cI3VoDGdlniZL4xsq03h599bDLu+8tlQE9PbbSzhq8k="
+    "version": "8.25.0",
+    "hash": "sha256-PiyWX/ox4jpK/dx3rRJc0PQWn9g/53cMLQJQfGBesuI="
   },
   {
     "pname": "Microsoft.IO.RecyclableMemoryStream",
-    "version": "3.0.1",
-    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
+    "version": "4.0.1",
+    "hash": "sha256-WKEsA5iw/rC5HVhykv/LIWbCQOPNiIjA3UO1BFGdJUA="
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
-    "version": "10.0.11",
-    "hash": "sha256-k6OG7wtLmNBSt0V8d++FvvBdf7b2IbyW5ebbwLYu2JY="
+    "version": "10.0.16",
+    "hash": "sha256-i/Ma+PHbxehxl15kBMdHaFB/E0A50rh0Kyc3BhtR/zg="
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
     "version": "2.2.0",
     "hash": "sha256-pb8AoacSvy8hGNGodU6Lhv1ooWtUSCZwjmwd89PM1HA="
   },
-  {
-    "pname": "Microsoft.Net.Http.Headers",
-    "version": "2.3.0",
-    "hash": "sha256-XY3OyhKTzUVbmMnegp0IxApg8cw97RD9eXC2XenrOqE="
-  },
   {
     "pname": "Microsoft.Net.Http.Headers",
     "version": "2.3.10",
@@ -976,13 +1011,13 @@
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
-    "version": "2.3.8",
-    "hash": "sha256-IgcqzFtv8NAmnb8uvr+lEKHWSehpK3eciCIZ/lcFyaI="
+    "version": "2.3.11",
+    "hash": "sha256-/6ttqU89/nmwSk6KmlbpoKsWqRyS9f0NhvxpnLF0s7E="
   },
   {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "1.1.0",
-    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+    "pname": "Microsoft.Net.Http.Headers",
+    "version": "2.3.13",
+    "hash": "sha256-0mq/K+DvkYZUrtDzgZ/vCyCXWkjFu+SxjPUk9aVAGAw="
   },
   {
     "pname": "Microsoft.OpenApi",
@@ -996,13 +1031,13 @@
   },
   {
     "pname": "Microsoft.Win32.SystemEvents",
-    "version": "10.0.11",
-    "hash": "sha256-6zse+EdDZcELO+eAlTgOJpZXEs2J3j6omHBVJfW0X1A="
+    "version": "10.0.16",
+    "hash": "sha256-K3vBQJd4DsWe5+I7EtJxN3qAgi71y2o+twGT+wq3qV0="
   },
   {
-    "pname": "MimeKit",
-    "version": "4.17.0",
-    "hash": "sha256-GpWv+8shoprshuPNB+H+C5saffiKQ6Pek3zhLUGklRo="
+    "pname": "MimeKit.Core",
+    "version": "5.1.0",
+    "hash": "sha256-GZDzg2f/NMJawYFiwWP2ismc+mqlNaWpDhEuk/GBsWo="
   },
   {
     "pname": "MimeTypeMapOfficial",
@@ -1029,11 +1064,6 @@
     "version": "9.0.3",
     "hash": "sha256-0CxeY/eiOib0BWznH2nQtA/5qK3Pl6C330lzSNrbCXc="
   },
-  {
-    "pname": "NETStandard.Library",
-    "version": "1.6.1",
-    "hash": "sha256-iNan1ix7RtncGWC9AjAZ2sk70DoxOsmEOgQ10fXm4Pw="
-  },
   {
     "pname": "NetVips",
     "version": "3.2.0",
@@ -1041,58 +1071,58 @@
   },
   {
     "pname": "NetVips.Native",
-    "version": "8.18.5",
-    "hash": "sha256-uPfjlt7/Tfl9JYmGcMucEY9I8obGPlnX+qE5XAaOA4Y="
+    "version": "8.18.8",
+    "hash": "sha256-tu0owA8oVi8cfGJokXnfvYSMkr5keu0rj1fsGCVU8g0="
   },
   {
     "pname": "NetVips.Native.linux-arm",
-    "version": "8.18.5",
-    "hash": "sha256-FaVvFzSIHxsM/pvpkvObRRCbNHVGXCBIxXyFdkOMjDQ="
+    "version": "8.18.8",
+    "hash": "sha256-UjlauGZKk8TvH/knReLnAPQSu0Lf+Dj0FgqZs/Fucd8="
   },
   {
     "pname": "NetVips.Native.linux-arm64",
-    "version": "8.18.5",
-    "hash": "sha256-mIwUA+AWf2rq5fTBsWC4H/5cosc0o4pWQvD9dPgyb8c="
+    "version": "8.18.8",
+    "hash": "sha256-mOBuw0XFoN97eUhhmGVUdfDIZxKyranmwEgJ0CWGkPw="
   },
   {
     "pname": "NetVips.Native.linux-musl-arm64",
-    "version": "8.18.5",
-    "hash": "sha256-zlVmca0zQG1l4ZJEKO9XCJniNDHJ2e1p1/EtuIyo0Qk="
+    "version": "8.18.8",
+    "hash": "sha256-OtKogGbF/rJv0M0JCkuOW/zrw9nfg7/PH61lO2AeCn8="
   },
   {
     "pname": "NetVips.Native.linux-musl-x64",
-    "version": "8.18.5",
-    "hash": "sha256-3TZHyGhxM9lDZZkEpv0OV223VstR3Bl1BJqeUfhH/DM="
+    "version": "8.18.8",
+    "hash": "sha256-kJmpQA1te1Lei7hkkDALTzUseNsMTl9KKs0k/oPyjaQ="
   },
   {
     "pname": "NetVips.Native.linux-x64",
-    "version": "8.18.5",
-    "hash": "sha256-GM3s3UIApkgQ5oTln+vZe11m8yaCqEl+fs/SGiDFavk="
+    "version": "8.18.8",
+    "hash": "sha256-5vgfPBAYmsaA38CvsCddNejyt5sOcA6i5BfLZ3hymbM="
   },
   {
     "pname": "NetVips.Native.osx-arm64",
-    "version": "8.18.5",
-    "hash": "sha256-KG3INM4TliZ0Lw8UGsGCLaCkwjw+Z/z0PDpd4Gda8j0="
+    "version": "8.18.8",
+    "hash": "sha256-JIKGSjCSRCLUyOwpOJG64H6INU9N/9tODjWj6VU9dcM="
   },
   {
     "pname": "NetVips.Native.osx-x64",
-    "version": "8.18.5",
-    "hash": "sha256-snJuf1o4NZMxUcaqY4QMwK0VzbJjaI9sVXyOcg7BldY="
+    "version": "8.18.8",
+    "hash": "sha256-y1Atl5dwRFw1++H8a03cgvM0cwD8RUO2S+wdn+Fgnog="
   },
   {
     "pname": "NetVips.Native.win-arm64",
-    "version": "8.18.5",
-    "hash": "sha256-MjQbMz2k/FIYOLCoQdUwZap6rufoiNxYCtoiiAereig="
+    "version": "8.18.8",
+    "hash": "sha256-qoV1td/bKpOJM3o0QmEH0+85u+tGMI9zUHqQbt+tGmk="
   },
   {
     "pname": "NetVips.Native.win-x64",
-    "version": "8.18.5",
-    "hash": "sha256-wETKatS3LoyibfQy3gA9hVjy1FvCLbq2ULnKLUYSfaU="
+    "version": "8.18.8",
+    "hash": "sha256-hQsQ6KTXhzwoUEbPjBtM/8/h2cVFSlgDTbVi+ruOtXQ="
   },
   {
     "pname": "NetVips.Native.win-x86",
-    "version": "8.18.5",
-    "hash": "sha256-RpBid9SbQ3pTcBHdC2Zk1S7980qNwiC57G9hfxkmI0c="
+    "version": "8.18.8",
+    "hash": "sha256-WehXC52TwRAQwsuwgKXj/TMbsLaYRkBwP8kXfBqUScw="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -1114,15 +1144,40 @@
     "version": "13.0.4",
     "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
+  {
+    "pname": "OfficeIMO.Core",
+    "version": "3.6.2",
+    "hash": "sha256-B2hkeg55Rw+QdT+iBtAIiL9g5HhxX1fejFi6VzuYbRI="
+  },
+  {
+    "pname": "OfficeIMO.Epub",
+    "version": "3.6.2",
+    "hash": "sha256-10/o3YVteHhYCIzpqEnO7i3ScuWZycsIH7Ut+fzjsLk="
+  },
+  {
+    "pname": "OfficeIMO.Html",
+    "version": "3.6.2",
+    "hash": "sha256-RvG7uCDi76z1gyUsRJ498I6CBG4KwClqjT61jVuR614="
+  },
+  {
+    "pname": "OfficeIMO.Html.AngleSharp",
+    "version": "3.6.2",
+    "hash": "sha256-dFLc+F+lR3CcBYqHLCTA/9UATBRtkQDaPy1D1W7Bo7I="
+  },
+  {
+    "pname": "OfficeIMO.Html.Core",
+    "version": "3.6.2",
+    "hash": "sha256-XYFcTWVzqhfM9gXJ30cuBr7aC7/VONKq8FWyKsJufG4="
+  },
   {
     "pname": "Polly",
-    "version": "8.7.0",
-    "hash": "sha256-iMNusWW+4nuIvkNLUaoru23Roe9vpC140TOIHbLvewE="
+    "version": "8.9.1",
+    "hash": "sha256-2UWNK8OSZGc5l4BoXQVi+hS4Slkbs6GUngFReUSj8l8="
   },
   {
     "pname": "Polly.Core",
-    "version": "8.7.0",
-    "hash": "sha256-1AT4Xym9hn2Awgul9WErwXk2bBPN58P9XfRExrIPItg="
+    "version": "8.9.1",
+    "hash": "sha256-tEgYGL/UEgsMV/0zUVnCblalMygVRdFX9cldMcboLy8="
   },
   {
     "pname": "Scrutor",
@@ -1151,8 +1206,8 @@
   },
   {
     "pname": "Serilog",
-    "version": "4.4.0",
-    "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
+    "version": "4.4.2",
+    "hash": "sha256-PRJF4Cs+BwjuNDGCATXFXcnFv5Dk2fBh8E+q2eQ/4l0="
   },
   {
     "pname": "Serilog.AspNetCore",
@@ -1204,6 +1259,11 @@
     "version": "6.1.1",
     "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
   },
+  {
+    "pname": "Serilog.Sinks.Console",
+    "version": "6.1.2",
+    "hash": "sha256-QtfqyMogfT8fF4qFNZk3BP8wTqps181WmRlz4G1joR4="
+  },
   {
     "pname": "Serilog.Sinks.Debug",
     "version": "3.0.0",
@@ -1214,6 +1274,11 @@
     "version": "7.0.0",
     "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
   },
+  {
+    "pname": "Serilog.Sinks.File",
+    "version": "8.0.0",
+    "hash": "sha256-5O5eKLCH3AUBK9B0C4fRBEgbUjFFKSKQw7mQbzQaETs="
+  },
   {
     "pname": "Serilog.Sinks.SignalR.Core",
     "version": "0.1.2",
@@ -1221,18 +1286,18 @@
   },
   {
     "pname": "SharpCompress",
-    "version": "0.50.4",
-    "hash": "sha256-BFrEiG6q1U/LDpeFzaMSF45xQFefpL69PlI4RWzilws="
+    "version": "0.50.12",
+    "hash": "sha256-08c8h2kA+WCyl/a/0kTlI5xfh2lGXT9vvekcdzmDn0M="
   },
   {
     "pname": "SonarAnalyzer.CSharp",
-    "version": "10.32.0.713",
-    "hash": "sha256-t35nnEZ9MGFFBAvN7uAJlIbCddh8C9Ia8XxkTBIXnBQ="
+    "version": "10.38.0.16364",
+    "hash": "sha256-XwAdCqnCzx6xWHonnnrQ126/6QnCFqQskedk5zFXEHc="
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.12",
-    "hash": "sha256-qaBua1oxP27zZ1+RmX0BKt7/6KqeH/1p7Uak5oWwVOE="
+    "version": "2.1.14",
+    "hash": "sha256-aLLoBio4O9zooLzKyH0ZST0nl/1fjSdFtGRkS7wHajs="
   },
   {
     "pname": "SQLitePCLRaw.bundle_green",
@@ -1246,8 +1311,8 @@
   },
   {
     "pname": "SQLitePCLRaw.core",
-    "version": "2.1.12",
-    "hash": "sha256-rwaQQTj/ptyVpZkTPWTSVHFtb6zHVDprO5EHk9rp3KU="
+    "version": "2.1.14",
+    "hash": "sha256-aZ2JmhKVH4p5DP+M/QO8S7TKW4sGn4+jyh6NalwZNgs="
   },
   {
     "pname": "SQLitePCLRaw.core",
@@ -1261,8 +1326,8 @@
   },
   {
     "pname": "SQLitePCLRaw.lib.e_sqlite3",
-    "version": "2.1.12",
-    "hash": "sha256-SiLAL/z0iXkpA88mPe+fzidzlxaIP5ZfC17v8WN0MKw="
+    "version": "2.1.14",
+    "hash": "sha256-t+nhjfcsgS3yxHabaraF3gRH+AgPOcWiirERRdeaNvA="
   },
   {
     "pname": "SQLitePCLRaw.lib.e_sqlite3",
@@ -1276,13 +1341,13 @@
   },
   {
     "pname": "SQLitePCLRaw.provider.e_sqlite3",
-    "version": "2.1.12",
-    "hash": "sha256-3ysycZkuXXGRhsRnHjz0+GWAl8FUy81BSUq1lMWZdZU="
+    "version": "2.1.14",
+    "hash": "sha256-2HDfVGaWo3IzDVkuRi+kjYHczSG6OCd0lREpBfIUeGk="
   },
   {
     "pname": "Swashbuckle.AspNetCore",
-    "version": "10.2.3",
-    "hash": "sha256-AztrzyU6LVUsEMaWegzdPksGisUh+wXsI02U1LOov9M="
+    "version": "10.3.1",
+    "hash": "sha256-10H8UjbTzZtxK+bRYvB2g0IjQ/Hq6ODvPFBeL5BYvDo="
   },
   {
     "pname": "Swashbuckle.AspNetCore.Filters",
@@ -1296,8 +1361,8 @@
   },
   {
     "pname": "Swashbuckle.AspNetCore.Swagger",
-    "version": "10.2.3",
-    "hash": "sha256-dTqnBh1DI/K3oSngYOMrXPmXDxMQPjCAMEQTOBcaKKs="
+    "version": "10.3.1",
+    "hash": "sha256-2p3rzjMGCeEuwenPCPQ1AeASHzN5PFNzSCZ5v0yWe/s="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerGen",
@@ -1306,13 +1371,13 @@
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerGen",
-    "version": "10.2.3",
-    "hash": "sha256-6qF5z995SAqq0AkwSI4mK70Boww08amhW/YTOmUuLh8="
+    "version": "10.3.1",
+    "hash": "sha256-nlpQEGWjp2RvIWop0mSMtEyaUiQcmzoGI+/bzbybkJ8="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerUI",
-    "version": "10.2.3",
-    "hash": "sha256-7LJcUhAdEGhZ6CXIfjA1kDj+pZs3U6dgDTvX5KoXdIY="
+    "version": "10.3.1",
+    "hash": "sha256-NS/0eWMidjGReI8pyGGSKqFp0jskUa/yZj3Kd7ulgdc="
   },
   {
     "pname": "System.CodeDom",
@@ -1356,13 +1421,13 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "10.0.11",
-    "hash": "sha256-w/JzFTvPJr6x9srFpmeB7xPh9fkH1X9vf8izdvmxgt0="
+    "version": "10.0.16",
+    "hash": "sha256-Me99QiKpK6wXWIvH+sR/nbMNMH+Caq4X5bBO6b8mamg="
   },
   {
     "pname": "System.Drawing.Common",
-    "version": "10.0.11",
-    "hash": "sha256-PvdmsppjVK3/OnG39T0ho5UIpNFNSPdJMhlrt4/g5SM="
+    "version": "10.0.16",
+    "hash": "sha256-pelGojOfez21reMy+9D6DMr1q3sVYcyKlVSZRTQDeJI="
   },
   {
     "pname": "System.IdentityModel.Tokens.Jwt",
@@ -1371,13 +1436,13 @@
   },
   {
     "pname": "System.IdentityModel.Tokens.Jwt",
-    "version": "8.22.0",
-    "hash": "sha256-f/ytqBQxSm3XxzYJTq4cLbmCBl9dffF8uonK7+k++vA="
+    "version": "8.25.0",
+    "hash": "sha256-1QjlNLZjA+2HuHKTSYBXbTS7QXo3jZBusMR6iVf9DzU="
   },
   {
     "pname": "System.IO.Abstractions",
-    "version": "22.2.0",
-    "hash": "sha256-vmH65j0eBwtGjTVJ2fqfg9vh1xLtR0eqIlv1F/JGOek="
+    "version": "23.1.1",
+    "hash": "sha256-KTWjpLqDr0T7rtU0B1Z++E/OPKB3ggemCDa54j3JJEI="
   },
   {
     "pname": "System.Net.WebSockets.WebSocketProtocol",
@@ -1386,53 +1451,48 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.0",
-    "hash": "sha256-d3sLG+LZ3+N/h/6gdJcVKOgbBO6wYb66NfXalAEDqnE="
+    "version": "10.0.16",
+    "hash": "sha256-FYReWMF2Zkjblj3RMLAjAmiH5bqiFLx731HSjjLzkwU="
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.11",
-    "hash": "sha256-+L6ZL7/9VeyMlOJDcNjV/Rb7FMxXctLekfWROU0tMIM="
-  },
-  {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "8.0.1",
-    "hash": "sha256-KMNIkJ3yQ/5O6WIhPjyAIarsvIMhkp26A6aby5KkneU="
+    "version": "8.0.2",
+    "hash": "sha256-NytlLOsMNKd+/2U4HvJDW5vJPoJhIWz13nEfx9nqcgA="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "10.0.11",
-    "hash": "sha256-oHuLaMtw4Pt0bwZ8hDmM0TpLpxcPoKD+gO4nFI3AmH0="
+    "version": "10.0.16",
+    "hash": "sha256-I6jQV++qgUUrI2SqIJ1yB8c/NobkA9c1jx8JTR7R33k="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "8.0.2",
-    "hash": "sha256-9TCmVyMB4+By/ipU8vdYDtSnw1tkkebnXXVRdT78+28="
+    "version": "8.0.4",
+    "hash": "sha256-lB/XDngiCMTFL6iy2BtoJgPN6FYI9iXXX4Qu57Yosb8="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "8.0.4",
-    "hash": "sha256-lB/XDngiCMTFL6iy2BtoJgPN6FYI9iXXX4Qu57Yosb8="
+    "version": "8.0.5",
+    "hash": "sha256-Xpy5iE7SaKHjar7MiGv1Z4JbyhjpHot49dAmaQOdxjM="
   },
   {
     "pname": "TestableIO.System.IO.Abstractions",
-    "version": "22.2.0",
-    "hash": "sha256-kyoEyF+j/vws2STfSMzHKrqzZJu284lszy0PufOdFBY="
+    "version": "23.1.1",
+    "hash": "sha256-PgWFu0pqD5mhObecRfTLZB5y+dl281SSMrvJUeYkXOc="
   },
   {
     "pname": "TestableIO.System.IO.Abstractions.Wrappers",
-    "version": "22.2.0",
-    "hash": "sha256-YUzACGTLDZ8R5S8JoXFYXRtmytFxXE2jFuDHJw5feXw="
+    "version": "23.1.1",
+    "hash": "sha256-2+mvexhrkT3/RYhchTup0gqILltC3FLarJy5ic+EFGw="
   },
   {
     "pname": "Testably.Abstractions.FileSystem.Interface",
-    "version": "10.3.0",
-    "hash": "sha256-uSzMsiXAKZK6NbwXa59zIbCkfI9qwuWsrm5yoLrheKU="
+    "version": "11.1.0",
+    "hash": "sha256-tpB+O7BiQEMXqkbsXt+dl4YSzXQgcwn4qfkGoukcX/E="
   },
   {
     "pname": "TimeZoneConverter",
-    "version": "7.2.0",
-    "hash": "sha256-M2ETmUMPB6VWFxYrmRPV506Kl4SeXHYRgiTqaqnNBDQ="
+    "version": "8.0.1",
+    "hash": "sha256-soL30bBoCvBz5gxqY7wnUzTV9957O9HRCDQupRNvhTs="
   },
   {
     "pname": "VersOne.Epub",
@@ -1446,7 +1506,7 @@
   },
   {
     "pname": "YamlDotNet",
-    "version": "18.1.0",
-    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
+    "version": "18.1.1",
+    "hash": "sha256-3FK+akojVJd2BmFX3X7ZJqmFp5MlcUtt/QVHRSZcROo="
   }
 ]
diff --git a/pkgs/by-name/ka/kavita/package.nix b/pkgs/by-name/ka/kavita/package.nix
index da32f4aea5af..91e4e3170fd4 100644
--- a/pkgs/by-name/ka/kavita/package.nix
+++ b/pkgs/by-name/ka/kavita/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kavita";
-  version = "0.9.1.4";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "kareadita";
     repo = "kavita";
-    rev = "d77d956b9551227d8be2ee488b08f14aa3a341e5"; # Upstream tagged the wrong commit for 0.9.1.4
-    hash = "sha256-f0qGURiegUypD0XKZi43vJbA4KQ8OjZ6kWYg8fh1rPU=";
+    tag = "v${finalAttrs.version}"; # Upstream often tags the wrong commit, check before updating
+    hash = "sha256-yW055isK2C0NtfFvQzvXWisZQjV83wI+cjGxcSsXyy0=";
   };
 
   backend = buildDotnetModule {
@@ -52,7 +52,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     npmBuildScript = "prod";
     npmFlags = [ "--legacy-peer-deps" ];
     npmRebuildFlags = [ "--ignore-scripts" ]; # Prevent playwright from trying to install browsers
-    npmDepsHash = "sha256-LO2LP70q18yHBfpfsMfG0QtyJIb275En25Df+fS5cr0=";
+    npmDepsHash = "sha256-51yh6zL64bdalBjyhmoSo/GQ41/vZIiccE3oNeCjEcY=";
   };
 
   dontBuild = true;
@@ -78,7 +78,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast, feature rich, cross platform reading server";
     homepage = "https://kavitareader.com";
-    changelog = "https://github.com/kareadita/kavita/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/kareadita/kavita/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
