From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatztv: 26.15.0 -> 26.17.0
Date: Wed, 30 Dec 2026 16:02:26 +0000
Message-ID: <609486.patch.9e2ae60afe62@nixpkgs.nixlore.dev>
In-Reply-To: <609486@nixpkgs.nixlore.dev>
References: <609486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609486/commits/9e2ae60afe62d1c2974c805736caf63792302e2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 307 ++++++++++++-----------
 pkgs/by-name/er/ersatztv/package.nix     |   4 +-
 2 files changed, 168 insertions(+), 143 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index 6606937f722d..4cc4a7354822 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -11,13 +11,18 @@
   },
   {
     "pname": "AngleSharp",
-    "version": "1.10.0",
-    "hash": "sha256-9A+nRHLy9SXgMJGCRovOnR9xD97FcRnyw/x5QSznD90="
+    "version": "1.11.0",
+    "hash": "sha256-SOFaHl4oxbP3AHE1xH4hgXvmHGbGoMKs7W8HRaFTMC0="
+  },
+  {
+    "pname": "AngleSharp",
+    "version": "1.11.3",
+    "hash": "sha256-d9sNDbT9cUezZWjhWROiITNsDGORG2FYSoUkGM42qBU="
   },
   {
     "pname": "AngleSharp.Css",
-    "version": "1.4.0",
-    "hash": "sha256-WXSmyv9S6PeSWCv7ZtjHVL51T13ScoOUde9l1RkuGvQ="
+    "version": "1.6.1",
+    "hash": "sha256-2PXQC4kqdlbXMv8Px1/as6Fi6qAhrP4+yh6WF0/fm+o="
   },
   {
     "pname": "Blazored.FluentValidation",
@@ -51,8 +56,8 @@
   },
   {
     "pname": "CliWrap",
-    "version": "3.10.5",
-    "hash": "sha256-KWHRr9d8Kga6YNDCiU6T71B9dSFIgbzS51huxprHUsY="
+    "version": "3.12.0",
+    "hash": "sha256-j9EtRhky0PYTLzlTIg98P7Fm5c71VdqpdKByFpJagPc="
   },
   {
     "pname": "Dapper",
@@ -81,8 +86,8 @@
   },
   {
     "pname": "Elastic.Clients.Elasticsearch",
-    "version": "9.5.3",
-    "hash": "sha256-O7j8WUF8atcU68qfN4hFu0febeJk/SeMcPQJrWxIeys="
+    "version": "9.6.2",
+    "hash": "sha256-UF4uSv/4vxtcgBN+EWuiD70ht0IVpzMCJ0s1Xf7jhtc="
   },
   {
     "pname": "Elastic.Esql",
@@ -91,8 +96,8 @@
   },
   {
     "pname": "Elastic.Transport",
-    "version": "1.1.0",
-    "hash": "sha256-2MqpHzRgFIrOUrhKRbhFGBXRcWZibWob5Gxmu1HZAA4="
+    "version": "2.0.1",
+    "hash": "sha256-lKYWw9J9fqVsZ6Q9d86dn6aSCf7TgCDqxGEYEkoPvxs="
   },
   {
     "pname": "FluentValidation",
@@ -146,13 +151,13 @@
   },
   {
     "pname": "Heron.MudCalendar",
-    "version": "4.1.0",
-    "hash": "sha256-IP+Z2RTBXTXR7jaXGyzF+rLwMkkwyZuhMc0bAoNyZSY="
+    "version": "4.1.1",
+    "hash": "sha256-wordeCG52SfFffBUNfPWCCu6dMCbpcZxAdKQjN5zx38="
   },
   {
     "pname": "HtmlSanitizer",
-    "version": "11.0.26",
-    "hash": "sha256-akPuA40pVHFeAFGUfsi36FZ6zhl8npvc3mxsycU1sUI="
+    "version": "11.0.103",
+    "hash": "sha256-RQkJjux4WZ3piQuzHkNq7AWkKO9HCCciELDEsyD0gDg="
   },
   {
     "pname": "Humanizer.Core",
@@ -171,23 +176,23 @@
   },
   {
     "pname": "Jint",
-    "version": "4.18.1",
-    "hash": "sha256-6SkOu0MTpOaaPBJvSZusngUceqdFPc9+s8RTiQluMPE="
+    "version": "4.18.2",
+    "hash": "sha256-GtaJDvLTJSdwBvvJDeBEjGqxP4Yy8g2t33DletXZdZo="
   },
   {
     "pname": "Json.More.Net",
-    "version": "3.1.0",
-    "hash": "sha256-W6X3+bWPk2YOwEMsQo17Hs8/WEiUaaOXveecHG4dX4I="
+    "version": "3.1.1",
+    "hash": "sha256-wrvApA80sAmUBkY5VhaHMmFEZVviyRp9hNvlIhUWmWc="
   },
   {
     "pname": "JsonPointer.Net",
-    "version": "7.1.0",
-    "hash": "sha256-IKD97jNB4X+UabHaVPnoX6Nj+in8j4ML9MTucSkxyVA="
+    "version": "7.1.1",
+    "hash": "sha256-NA34CtIJRuS0LMLd+pD4z7bKaDdDHagMBgKbjWaiIck="
   },
   {
     "pname": "JsonSchema.Net",
-    "version": "9.7.0",
-    "hash": "sha256-CSNr8sLXhhcuFD96izDpIQbUABknXWynEdk6cmhIY+M="
+    "version": "9.7.3",
+    "hash": "sha256-n993rwU+gLjdMSLal5RlZcGgKixwndN2NFtk8mH6pPw="
   },
   {
     "pname": "LanguageExt.Core",
@@ -236,8 +241,8 @@
   },
   {
     "pname": "Markdig",
-    "version": "1.6.0",
-    "hash": "sha256-WkFmiIGyhqpTGtN7XJ1MiL9o2l3xzsnxKPT84I5RC7I="
+    "version": "1.8.0",
+    "hash": "sha256-ZT8gR4mNn5VyUh5EY9orgiippdJy3ze1/mleYf1Kw4g="
   },
   {
     "pname": "MedallionTopologicalSort",
@@ -271,28 +276,28 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
-    "version": "10.0.15",
-    "hash": "sha256-+5SqGVwHl9fznbtL4axw17YskkEbEueSRtgzLepnD14="
+    "version": "10.0.16",
+    "hash": "sha256-Bkgt6fHDeMaviWYSPWybgrh2h0g2gokmuNi4g1i16FQ="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.15",
-    "hash": "sha256-gvhMmUQrOfxYH5mvHkd+hRX/rl2XazOt3Q4c1B5wvPA="
+    "version": "10.0.16",
+    "hash": "sha256-owlG/m90U0CYZpJdQbYc4nSKKGofYTWrbRDYz+msbuU="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.15",
-    "hash": "sha256-D8EjcmKLLfq+3R2m4bMeXuENr3WZbJQOlnYot5Q4b1c="
+    "version": "10.0.16",
+    "hash": "sha256-+lI1As74uTJwJuZmDLQeY0NWcOcPb0C0ChUPZwvizAw="
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.15",
-    "hash": "sha256-AhwLxQ8+h3z4/9XTu6BmaVBYRAb2kZDYc15DFpwh/Ok="
+    "version": "10.0.16",
+    "hash": "sha256-5b4xWGnACUNl2NRT3fjC4nXSPJHqbigX6giYERrpor8="
   },
   {
     "pname": "Microsoft.AspNetCore.SpaServices.Extensions",
-    "version": "10.0.15",
-    "hash": "sha256-S3ua2DKfdlXg2DFO92rOVWXde5je05Bhv6bS7r31308="
+    "version": "10.0.16",
+    "hash": "sha256-D7iANgg+XrgZah8+VsTzwRws5SE0DBRp68NVN5DHQj4="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
@@ -346,8 +351,8 @@
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "10.0.15",
-    "hash": "sha256-VkeQmBIbfQ/rL+0RvsR0a5rkrhQQYB7LSpVMC4n5N8M="
+    "version": "10.0.16",
+    "hash": "sha256-1BCt42OKRESc2Q7gHdHbXAfxzxsFRa2AEWgvf+FuHSY="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
@@ -359,30 +364,35 @@
     "version": "10.0.15",
     "hash": "sha256-uCkN9EleygFbz+2KXI/gUY3wSEzs6sTB6Kg5YoEe+K4="
   },
+  {
+    "pname": "Microsoft.EntityFrameworkCore",
+    "version": "10.0.16",
+    "hash": "sha256-oiTWRnXit+189aGVJH+EduxKz8QUsLwLfVFhCVrLeIQ="
+  },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-acApi+wqAxIjaWYw7yJEZNWHITACPyKb9X5159QiQoQ="
+    "version": "10.0.16",
+    "hash": "sha256-HoOARkr14wR9uaLvDM+FYd+LjCdj8bEF23xwOIEXxCA="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.15",
-    "hash": "sha256-wHUXVh6QaGQHME7IgUB6aoODVN65ykTYebUogDq96kc="
+    "version": "10.0.16",
+    "hash": "sha256-AUFjTaisGYDw1Ra4yBP4AgGj2oG4cL/mAC4MGPvMpvs="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "10.0.15",
-    "hash": "sha256-z619Q8nuCZ+OUZATaGdiKGsiSdRUPPyvUkzHROgH2VA="
+    "version": "10.0.16",
+    "hash": "sha256-6k2TY4EuKKIYsbXg5npGUddvUlwvKOi0qY5nb4OaXlY="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.14",
-    "hash": "sha256-Ra56SY6M7ANJtS07ND72T4rQRWgEEkIJdD9Oow4YY70="
+    "version": "10.0.15",
+    "hash": "sha256-BPJnyfoE/8lXaavf3JY8DeoGGp1H6H2EqKlvHwMB5CE="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.15",
-    "hash": "sha256-BPJnyfoE/8lXaavf3JY8DeoGGp1H6H2EqKlvHwMB5CE="
+    "version": "10.0.16",
+    "hash": "sha256-yu8tfqF+KFDRwXE12gJhee2W+MbWxAoz4JfzWtWVm+w="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
@@ -391,13 +401,13 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite",
-    "version": "10.0.15",
-    "hash": "sha256-xvqb98QTbi9Zze1x7aqPI0KOzzcDw/7lOHWHtbAc9z4="
+    "version": "10.0.16",
+    "hash": "sha256-n7Z5tscNP1+YFWtiL9dX7HMTvgRhsF0Wkv1z611zJMM="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "10.0.15",
-    "hash": "sha256-7HL4sYgqu4AXxzwz6ZvJfFjqujagsBwzrhJcKr9cQUY="
+    "version": "10.0.16",
+    "hash": "sha256-smUXT+FLXjXLPNNSIUf4DEiBPP5omxEXdLG2jVM1Fb0="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
@@ -406,18 +416,18 @@
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "10.0.15",
-    "hash": "sha256-CGCPBE9J7vMPr8ZLJYi62/klLPEbCVGuIoB5jBvmrLA="
+    "version": "10.0.16",
+    "hash": "sha256-BthgDXU3Q2jlvwnG+dO7WldtQAe68KhV+3FASEUqAVo="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-qENGEykyG7eP45gv2AI2heR+B7oj84uvdnOCPkvmmxY="
+    "version": "10.0.16",
+    "hash": "sha256-pIrCr77diWiG8w5oDbU5AcKq041zC6L58K1zgOeetD4="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.15",
-    "hash": "sha256-sD7sGBbMZN5g/1CLb6fDG7XZ2eA53JK9sO2ldtAjMd0="
+    "version": "10.0.16",
+    "hash": "sha256-KGhWigTBYjz8Y0zjL3sCE+pbMzvq6LTPpTY7jt7V4yM="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
@@ -426,8 +436,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.15",
-    "hash": "sha256-M2WUAYW8Zesq1CZvBGoeBZKQ9XtFB/oLVEQqzCa0kTY="
+    "version": "10.0.16",
+    "hash": "sha256-NT+hXOzF4BVvwBczUZSnR99NMPISOycLqCCbL18GvkE="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -436,8 +446,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-641Ah2yscfzSE+Um6rGbxPKuRq5rdVI7N3bns4c6Rq4="
+    "version": "10.0.16",
+    "hash": "sha256-X/6Gw3Ptors1yPczlzWQWPY4IA9vh03AgtNdysqpi10="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -456,8 +466,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.15",
-    "hash": "sha256-9AAXY881gvlRNGFBiddppVceQekY03k3hzZEgs/hXV4="
+    "version": "10.0.16",
+    "hash": "sha256-tDC4nKHIReIltQkKilGpHcl/9I9QpbaWXCR/6ebsBj8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -466,8 +476,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.15",
-    "hash": "sha256-2rEiL9H3hUhp7QxzAvhUVsMzNwEVIjq4IksvXSv7Yhg="
+    "version": "10.0.16",
+    "hash": "sha256-aLt0OZm1GoEz40cd3Sa282IUewf1IxFKN+/157NImPc="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -476,8 +486,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-AZITXEyM9A9ih8ZOSC4NDA5e4ok64WJOefkcA057BuI="
+    "version": "10.0.16",
+    "hash": "sha256-IdrVCcOq3GhfvCWCwAJc1HuOiqw+IimMQntqiOhxO5o="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -496,8 +506,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.15",
-    "hash": "sha256-LfBdgu4u7ipcqmrxrUxj5ucXIv0rNC6mmIeecf4xgFE="
+    "version": "10.0.16",
+    "hash": "sha256-dqzsslYPPEIyU9zfx24OiFvL1Y1Zukgjh+wuzIZqlpM="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
@@ -506,8 +516,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.15",
-    "hash": "sha256-TOTvZ8AxwC9JISgDqnDnl4dBZ7hiCSUR7pEAVFd5mxE="
+    "version": "10.0.16",
+    "hash": "sha256-aZYZv7vIkpU4ri0rpfXGPdR2MA3D6kn8r6RfGHGrii8="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -516,8 +526,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-vzVIGRfekcbSGX1+m+SlMb7QjjvcWiwYA9EDD5tetg4="
+    "version": "10.0.16",
+    "hash": "sha256-62XKCdjxzW17VFRRegelmdaoXWQN1B4WM95kR/m8wUI="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
@@ -526,8 +536,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-Vpe5Zqt2d1/+ipiIXxs43rTUYBpn3kItN4hatEG5jBo="
+    "version": "10.0.16",
+    "hash": "sha256-Bvaizs8mMrS4SiVAHo7aGv09y6AHFbDosPQ2C6XsqnE="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
@@ -536,13 +546,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-VNV2rFFa3ia0hm9tNf6P6RZ2X+L2/W5gfLJHuGW1Zbw="
+    "version": "10.0.16",
+    "hash": "sha256-+D1hAZA9dGkMvKAm4QgmB2wT9ldiPV4+tnm4ttv72+8="
   },
   {
     "pname": "Microsoft.Extensions.Http",
-    "version": "10.0.15",
-    "hash": "sha256-i3jog8PfrNM1CgSPh8GSSFv/LqZSgQX/VlB3PrMmqrY="
+    "version": "10.0.16",
+    "hash": "sha256-8N9V8cC2MQVhKMFmB22HbgaV7OM5y8LWjKxaRv3UmpI="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -551,8 +561,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.15",
-    "hash": "sha256-NSSLSqMBermOw7x+9jq0Apx+ogj9WDPcfW7AG3jwfwQ="
+    "version": "10.0.16",
+    "hash": "sha256-TLZD9AiFcgkVY/sxp474oxYIEtvuA9sjShztsp+BmU4="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -574,6 +584,11 @@
     "version": "10.0.15",
     "hash": "sha256-5PiX8pTq8xgnb25dFvvVufxUZdmwiAB0Fr7vlAYvCYs="
   },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.16",
+    "hash": "sha256-lyPsmBWMQr2t7QyEn9NUnoqtSDM+wAHEaw0TP4sG9OQ="
+  },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "8.0.0",
@@ -596,8 +611,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.15",
-    "hash": "sha256-8Jh+A5CVAEALbpFtrv7Fse/pNKJuxr9fBgqRjVa0+mM="
+    "version": "10.0.16",
+    "hash": "sha256-T5DQhXncd5HaOVz6WUOCPU+PjgMRUCUODtWiqNGZhoA="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -606,8 +621,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.15",
-    "hash": "sha256-EZmK7c5qcqiW8t2zIi8XNFhXKq4ef+4UOoZ7k6q5L/A="
+    "version": "10.0.16",
+    "hash": "sha256-F5zgjg4XSczmwgbFIg5mcqFcRPE/+DzogKFrfriFoIA="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -616,8 +631,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.15",
-    "hash": "sha256-W+EzkWgBumLOA93pNnt6iOC+v5n4RLWY/SK09vNg9sU="
+    "version": "10.0.16",
+    "hash": "sha256-lAwjv417J6mbvLKy3QfeT5ORTiTPoElMi/uSE1CRP/Q="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -684,6 +699,11 @@
     "version": "10.0.14",
     "hash": "sha256-MWhJe9gq1vkxcN4+Of3/kSyYkIlGnJfmUcIw2EStkA4="
   },
+  {
+    "pname": "Microting.EntityFrameworkCore.MySql",
+    "version": "10.0.16",
+    "hash": "sha256-KT4ywm3Lc/G4mxmNb7ZGc0WGyfqrnocq16++DvjO5pc="
+  },
   {
     "pname": "Mono.TextTemplating",
     "version": "3.0.0",
@@ -691,8 +711,8 @@
   },
   {
     "pname": "MudBlazor",
-    "version": "9.14.0",
-    "hash": "sha256-MON+mJwZJf2MK60lCf8GEIrfIVneeljTmyXPWWXiCjY="
+    "version": "9.17.0",
+    "hash": "sha256-cJFpNXwdUfAb4uNWYXkIJeFZAmQfdraoJeNPXi6hpgA="
   },
   {
     "pname": "MySqlConnector",
@@ -706,23 +726,23 @@
   },
   {
     "pname": "NCalc.Core",
-    "version": "7.5.0",
-    "hash": "sha256-3aZ0pP4CqyAR1Gl8oDiKSzWMAs1ppWx/Pm4L/y57XTE="
+    "version": "7.7.0",
+    "hash": "sha256-oK7JyjIdzUj0KZL7/p1bD2AOj5N24lmuouPOFz/FIpU="
   },
   {
     "pname": "NCalc.Domain",
-    "version": "7.5.0",
-    "hash": "sha256-SJx9PFpnWPZ3HeLSqxlo78Z1GAXWjlI1YZ/wa9y1tIM="
+    "version": "7.7.0",
+    "hash": "sha256-tkIk2sIHe9M14g9ekp6ILjwSCqfGTkLcTGI9zOcUFB4="
   },
   {
     "pname": "NCalc.Parser",
-    "version": "7.5.0",
-    "hash": "sha256-AQVh2Qf7qivD02Gr1ZLX9BKSjOoXOujPQmWhAMg8mL4="
+    "version": "7.7.0",
+    "hash": "sha256-blpnQq0ooRImLERhtLXoW6uAW5EX6wj2BU0FnMuiCuU="
   },
   {
     "pname": "NCalcSync",
-    "version": "7.5.0",
-    "hash": "sha256-92+kJSkT8iA5ny0FigSBSeloJ2j17U+MvcD3/JySqzU="
+    "version": "7.7.0",
+    "hash": "sha256-4eOkn4V0X9AN7Z4/VrM/VQ7Xy26jJjblbYJi0hTBB6E="
   },
   {
     "pname": "NETStandard.Library",
@@ -771,38 +791,38 @@
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "10.0.0",
-    "hash": "sha256-4iITJ7GWgvvPtQEqA7YvX4y8HA7dU4ghRUUt2YUMOsY="
+    "version": "10.4.0",
+    "hash": "sha256-AXKp+iTXTN6uL2OfmVQfbSphldg0/E+mP2hHEq9n6D0="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "10.0.0",
-    "hash": "sha256-mB2giMLnLjro7VEPe8VN3ByyI/C53dzyb9t2Ggat6Rk="
+    "version": "10.4.0",
+    "hash": "sha256-PHASFUpcX+qVkcSOOKXPZujkukI9hmSbRaOepINlIJM="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "10.0.0",
-    "hash": "sha256-PwBaXmHUuDm3O+KqL59rZWPYZRuipYslB04YFK6t6xg="
+    "version": "10.4.0",
+    "hash": "sha256-BQHHGM0ajtw2SEsai7a3M2WNk7qP4+mpO817CtLmLYs="
   },
   {
     "pname": "Refit",
-    "version": "17.0.0",
-    "hash": "sha256-QMjET5/rt1Qos7zT0/K3eSHxHBKaaakuphAvP4kaCg8="
+    "version": "17.1.0",
+    "hash": "sha256-IVeRFkXBRLSrzCXvwVID2dEb/f2diiLvF6WHbPSYvYE="
   },
   {
     "pname": "Refit.HttpClientFactory",
-    "version": "17.0.0",
-    "hash": "sha256-fP0foX6u9WVD0Tob4blnSNerXzlLlVAQBa/0LaWhBYY="
+    "version": "17.1.0",
+    "hash": "sha256-rWKfni6V2n0BuZc6LwIdE71QSgFqxsR1X39tXsAsiqk="
   },
   {
     "pname": "Refit.Newtonsoft.Json",
-    "version": "17.0.0",
-    "hash": "sha256-Zlme9y/4iY81pNTzTu+QR3EmrkXrCnhRBzeAEbFJ1p8="
+    "version": "17.1.0",
+    "hash": "sha256-SiJRjrf7ye/5W48rRSsXJeJGmja1yuAuJGrjjZ98Awo="
   },
   {
     "pname": "Refit.Xml",
-    "version": "17.0.0",
-    "hash": "sha256-urHhdoCR3zy0tXMALDvoyAs3hJeo0AxyP0Ljn7uBN/k="
+    "version": "17.1.0",
+    "hash": "sha256-SgsrDPdxDbyQfwcbm7cTIo3ghZzIlznj/fgPbhuVCNQ="
   },
   {
     "pname": "RichTextKit.Stbear",
@@ -811,18 +831,13 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "3.2.1",
-    "hash": "sha256-nAfXgJJA5XictVd1ZoVEaS+p7vBFpvUJfQakdNlGCrU="
+    "version": "3.6.0",
+    "hash": "sha256-Zg2u1Ves966wzyMDg1gyO0kwodo6TOJbKLVJtYAvEJ4="
   },
   {
     "pname": "Scriban.Signed",
-    "version": "7.6.1",
-    "hash": "sha256-d9GFCGeuZvi1/zGjY8UZv/lwXTX4syYYEzs5AZi1T0I="
-  },
-  {
-    "pname": "Serilog",
-    "version": "4.0.0",
-    "hash": "sha256-j8hQ5TdL1TjfdGiBO9PyHJFMMPvATHWN1dtrrUZZlNw="
+    "version": "7.7.0",
+    "hash": "sha256-/pzcFRciBjJD3C+jtj+S8Cgjdq67+Kssrvsv6EbcyDs="
   },
   {
     "pname": "Serilog",
@@ -831,8 +846,8 @@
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
@@ -854,10 +869,15 @@
     "version": "3.0.0",
     "hash": "sha256-nejEYqJEMG9P2iFZvbsCUPr5LZRtxbdUTLCI9N71jHY="
   },
+  {
+    "pname": "Serilog.Formatting.Compact",
+    "version": "3.1.0",
+    "hash": "sha256-CtgWnyQuZBMrWobZjs4a+YXM+Wk883Ex0df+x1U8ZfU="
+  },
   {
     "pname": "Serilog.Formatting.Compact.Reader",
-    "version": "4.0.0",
-    "hash": "sha256-89+SaaXp9Pt8YTkTwVuMV3PzlPMg9mOHiFBKs3oHOUs="
+    "version": "4.1.0",
+    "hash": "sha256-xt6dlVopnyGufIag+0h2W99eLd2vY6Kb2E7ib+cAt+s="
   },
   {
     "pname": "Serilog.Settings.Configuration",
@@ -874,6 +894,11 @@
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
@@ -896,8 +921,8 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "4.157.0",
-    "hash": "sha256-79FtP4/5ZfbN0fZvvUIrmYW3iyLaOrXRDF6rO0DPMyc="
+    "version": "4.159.0",
+    "hash": "sha256-vtC9Dc9Wc0GboLeHd7GogqBno6eurQ7ZxjlLZj+edwo="
   },
   {
     "pname": "SkiaSharp.HarfBuzz",
@@ -911,18 +936,18 @@
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "4.157.0",
-    "hash": "sha256-mzHCNQr95zVS3TkIkaILt5D5WAuYkO9Arq8n7ljobC8="
+    "version": "4.159.0",
+    "hash": "sha256-rdlfR2Hnj3Wm8dVt5IJBgYQpcN0aetrowGDXyJqmo8U="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "4.157.0",
-    "hash": "sha256-3nguQMsn0RgF2aTEYe5UCr3knFXdZ1OZgVrhcjPROLk="
+    "version": "4.159.0",
+    "hash": "sha256-LXJs07d0Xw1TrHq9XJATusQyktf94ms2gxArCMIAbo8="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "4.157.0",
-    "hash": "sha256-8LX0jWOxVN3dBtSrjrVVL5t5IhTMFpGsU0RfLTJPGg0="
+    "version": "4.159.0",
+    "hash": "sha256-oM3zIwr8ysUgDrSpgsnfsgO1mWBuB6MH9VVPmMyHa3Q="
   },
   {
     "pname": "SQLite",
@@ -931,8 +956,8 @@
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.13",
-    "hash": "sha256-iaIW+AWdCcq8tFq3WsLxgLczMjwn1Bz5qYHcX1tcbA8="
+    "version": "2.1.14",
+    "hash": "sha256-aLLoBio4O9zooLzKyH0ZST0nl/1fjSdFtGRkS7wHajs="
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
@@ -951,8 +976,8 @@
   },
   {
     "pname": "SQLitePCLRaw.core",
-    "version": "2.1.13",
-    "hash": "sha256-2T1ferP4ZMR3IqLZAEjDGhqsdD4VPYe59KB1ie4vna8="
+    "version": "2.1.14",
+    "hash": "sha256-aZ2JmhKVH4p5DP+M/QO8S7TKW4sGn4+jyh6NalwZNgs="
   },
   {
     "pname": "SQLitePCLRaw.core",
@@ -976,8 +1001,8 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "3.0.0",
-    "hash": "sha256-IUyPqqs9vmAJ1g00zXoJP3WM8qFiKOALwp/u7dEI/UE="
+    "version": "3.0.1",
+    "hash": "sha256-O/DNl5gkACrwPJuBeGy2fxyw0mNgmU4NsVWRD9lDj2I="
   },
   {
     "pname": "System.Composition",
@@ -1076,8 +1101,8 @@
   },
   {
     "pname": "WebMarkupMin.Core",
-    "version": "2.24.2",
-    "hash": "sha256-o0aMf9dLSIlUj4raqz6e+kz0p5x4LvbnK8+alo0tA3Y="
+    "version": "2.25.0",
+    "hash": "sha256-bDpSFyYMzLWKtmRsNZ5kPKlqx2jGaRFXuXqGEh+hSZE="
   },
   {
     "pname": "Winista.MimeDetect",
@@ -1086,7 +1111,7 @@
   },
   {
     "pname": "YamlDotNet",
-    "version": "18.1.0",
-    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
+    "version": "18.1.2",
+    "hash": "sha256-lurr95Z1uKE+bErdheH6HjJ62ulQrO7cwAj9RtcNM88="
   }
 ]
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index bc3d9982ec56..cef87f705bd3 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule rec {
   pname = "ersatztv";
-  version = "26.15.0";
+  version = "26.17.0";
 
   src = fetchFromGitHub {
     owner = "ErsatzTV";
     repo = "legacy";
     rev = "v${version}";
-    sha256 = "sha256-BPa0nh6g9B3xPBrKqH9vPWyuXy/4x140TITVyF4DzCw=";
+    sha256 = "sha256-er+9fs7oUXYFhzmRqNxpvFvMp6GwLmSUE1s5BuQ4ad8=";
   };
   postPatch = ''
     # Remove config of development tools that don't end up in
