From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockseek: 3.1.0 -> 4.1.0
Date: Tue, 29 Dec 2026 18:44:51 +0000
Message-ID: <609058.patch.f56416a5cc07@nixpkgs.nixlore.dev>
In-Reply-To: <609058@nixpkgs.nixlore.dev>
References: <609058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609058/commits/f56416a5cc0716840c4de2e7d43be03c7009c96d
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode/DeepSeek V4.1 Flash 1214
---
 pkgs/by-name/so/sockseek/deps.json   | 409 +++++++++++++++++++++++----
 pkgs/by-name/so/sockseek/package.nix |  26 +-
 2 files changed, 373 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/so/sockseek/deps.json b/pkgs/by-name/so/sockseek/deps.json
index 036e8dddb752..1e10bb480573 100644
--- a/pkgs/by-name/so/sockseek/deps.json
+++ b/pkgs/by-name/so/sockseek/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.8.5",
-    "hash": "sha256-9SZVPXmaiFwuA5ln/NWF2OcxhubhYZMbJfRO+x9u2vs="
+    "version": "1.11.3",
+    "hash": "sha256-d9sNDbT9cUezZWjhWROiITNsDGORG2FYSoUkGM42qBU="
   },
   {
     "pname": "EmbedIO",
@@ -11,118 +11,333 @@
   },
   {
     "pname": "Google.Apis",
-    "version": "1.77.0",
-    "hash": "sha256-M14OLFc8sOaTBKyb04uhduqpDg+W7hfYlj+fpME0xos="
+    "version": "1.79.0",
+    "hash": "sha256-M+EFjLZ50utO/TEXV8TXpHN/nRxOrz7M3rfG5Uz0zcA="
   },
   {
     "pname": "Google.Apis.Auth",
-    "version": "1.77.0",
-    "hash": "sha256-kcGYc4Heb+jZm28MUmc92lKuPTjaZx3F8rUz4mV0sEU="
+    "version": "1.79.0",
+    "hash": "sha256-NMmjYYOGpkTgLB8zZPvHF60HEjsubRG/TopoDa78aT8="
   },
   {
     "pname": "Google.Apis.Core",
-    "version": "1.77.0",
-    "hash": "sha256-9WDQf7jTbO0rDYx3P/rvhi4FxN7z7LbxnjNd3QYgfik="
+    "version": "1.79.0",
+    "hash": "sha256-BMdTpbAgUs4ZzTQUPkyR82s4NxBFjzUOKJUhYKIfm58="
   },
   {
     "pname": "Google.Apis.YouTube.v3",
-    "version": "1.77.0.4302",
-    "hash": "sha256-HVwatSNd9v/5GOa98P1y6gWR7lHRFAr9r3v/x/LJeIg="
+    "version": "1.79.0.4355",
+    "hash": "sha256-Hy/segbv0Buivwi2P3W2RSOmSBTod/SDisa5wQqRUhk="
   },
   {
     "pname": "HtmlAgilityPack",
     "version": "1.13.1",
     "hash": "sha256-/D9UnhyG7/HubnrYcqfA9awhzuCT0PYG+CcLPpN6/M4="
   },
+  {
+    "pname": "Humanizer.Core",
+    "version": "2.14.1",
+    "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "3.0.10",
+    "hash": "sha256-mflSENjDof1Av9M9RLGEQcl4V4keVfH3qIxy/uxJ6FE="
+  },
+  {
+    "pname": "KGySoft.CoreLibraries",
+    "version": "10.5.0",
+    "hash": "sha256-Z3I0r9xTnX9nGpOdtspLvbI+PkdKR8YCy5T0aCUn0Rs="
+  },
+  {
+    "pname": "KGySoft.Drawing.Core",
+    "version": "10.0.2",
+    "hash": "sha256-urLaFN89ObFKJwechYuNPBIIp9vVOgK0CrAORFjLkrE="
+  },
   {
     "pname": "Markdig",
-    "version": "1.4.0",
-    "hash": "sha256-vdhDU6P0mfmJ8xEbM6zuvZQ0+KBpyos9oqBl8iMOe68="
+    "version": "1.8.0",
+    "hash": "sha256-ZT8gR4mNn5VyUh5EY9orgiippdJy3ze1/mleYf1Kw4g="
   },
   {
     "pname": "Microsoft.AspNetCore.Connections.Abstractions",
-    "version": "10.0.13",
-    "hash": "sha256-vKTgFWsav/5jScnDTB+J8YCYQXECA1pFoYvPaeP5NGI="
+    "version": "11.0.1",
+    "hash": "sha256-rOb6963Hu3Rg2vs0OQbHllWowU96jll6byzcNJX/mEg="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Connections.Client",
-    "version": "10.0.13",
-    "hash": "sha256-Qcp0r0rqHlxeUDc8Weafyr8LJNG5i6RI4ShaTJIrxqY="
+    "version": "11.0.1",
+    "hash": "sha256-ON142FuBsLvbpE0+A6W0N4wi1wsBl5xE18e2m1gWfxc="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Connections.Common",
-    "version": "10.0.13",
-    "hash": "sha256-qaVCnuSzm+1mQvkcQfchKkC4SQuZBcxMMmBaU9Zx518="
+    "version": "11.0.1",
+    "hash": "sha256-tNOzUlBwffvV79qu+5bH8QuDu/qg/a+W4Lg1BBUmPCM="
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.13",
-    "hash": "sha256-NV0Sl/TvAg8WqRpEgiEw0PsU1znOU6vUToH5h49Dj9M="
+    "version": "11.0.1",
+    "hash": "sha256-crrcWKjJZJPLWPFuIgLIUghRETAKK3FH4ToVEVSGQek="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Client",
-    "version": "10.0.13",
-    "hash": "sha256-z6cvyvDfYCne4/LHadurxIpU8DNsg7blsTHOudFfaf8="
+    "version": "11.0.1",
+    "hash": "sha256-qSyP2knpDtt2rUJH0iIotJN7Px9XnxhZ0kYgTuWlJAo="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Client.Core",
-    "version": "10.0.13",
-    "hash": "sha256-pMRFe+sH5P6Y7TR23OzPgD/Dmk4vXh2oJ99r+7M8AM4="
+    "version": "11.0.1",
+    "hash": "sha256-GcPMt81P5H4xOio6o8c0TlFYpEZXrnJNVWHVZCZgLxA="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Common",
-    "version": "10.0.13",
-    "hash": "sha256-X2Fh6+C3cdxMdw4f8G1LzBNSpFRbwGHg2wJIjIbwP+g="
+    "version": "11.0.1",
+    "hash": "sha256-MF71LQG63aZtip5T74blXUt4y0MbhOWg83+JL+faH28="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Protocols.Json",
-    "version": "10.0.13",
-    "hash": "sha256-I6n1/s/xmiKzBDwgwA1j81z9/UJnsWKkCV84lZ/avlg="
+    "version": "11.0.1",
+    "hash": "sha256-Y9L3ISLUwGk2fKcDHcTeCxuv31qfghLjFuZig2fCxms="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.WebUtilities",
+    "version": "11.0.1",
+    "hash": "sha256-WkQaX7+rXwB2/tpV4Y7s5awCsyyOUpFgKsvNbA2IQKw="
+  },
+  {
+    "pname": "Microsoft.Build.Framework",
+    "version": "17.11.48",
+    "hash": "sha256-aGt5pBTpQxxPT+UYlone+8jQJQIEVAAtgy0ygifwFaw="
+  },
+  {
+    "pname": "Microsoft.Build.Framework",
+    "version": "18.9.6",
+    "hash": "sha256-SfI7oblzSF+GgTbto5QGG7idQnwa+RKg//oMlgcuYJ0="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "5.9.0-1.26328.17",
+    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.9.0",
+    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.9.0",
+    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
+    "version": "5.9.0",
+    "hash": "sha256-9WizfN0kN3GU/yDlF5aNrof5rcAwj1kkpjvFmi/Iba8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
+    "version": "5.9.0",
+    "hash": "sha256-+H8ST1fRd7NMoxaOEr8XgQUASM/ehOoOnjIH38HVkh4="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.MSBuild",
+    "version": "5.9.0",
+    "hash": "sha256-L4y0KCb0jjPcDhjBrqTM1+8MmiCES/3aNmWnYsRJ7xE="
+  },
+  {
+    "pname": "Microsoft.Data.Sqlite.Core",
+    "version": "11.0.1",
+    "hash": "sha256-S/73Um6d+9btynp2LhHehQEnrr/uO6OUZWlIhTKHZ8I="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore",
+    "version": "11.0.1",
+    "hash": "sha256-K2KGDGwOt+Zq67L2LC1tn2c61wBpRpHLf9uUkoJrE2E="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
+    "version": "11.0.1",
+    "hash": "sha256-HwcnRTMDni4WkSrQVP1LwXtC19AvC3gbPJOHZWqVQGs="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
+    "version": "11.0.1",
+    "hash": "sha256-ZClbB2R2Z1v0FM5vG0cq3N0cuWesTD0dC2nTLRFNhvA="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Design",
+    "version": "11.0.1",
+    "hash": "sha256-/dvs5lMiAiaEdUVeLC5JnYe+XMvRDp7bx/N6Qr6XsaU="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "11.0.1",
+    "hash": "sha256-QhMJn8DU1TQunUwC8ncBGiFxPANEdB1WZ2JMrHlLaQQ="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Sqlite",
+    "version": "11.0.1",
+    "hash": "sha256-6KLo4bOti1cdhab6Nbu0GB5RASbm0k1vzbHryS1+CJg="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
+    "version": "11.0.1",
+    "hash": "sha256-ZOtJsYrJzp9NYMcSIsjdt1xqk8DdUjCk7ucPzpvhN0I="
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "10.0.13",
-    "hash": "sha256-j99VW8Kv9WDBTaXsfpoL5n6yRJuKZiiQ7IqSAKJVJjY="
+    "version": "11.0.1",
+    "hash": "sha256-EEgdFulok0rufBLbOcfFwsIwaBFf1LPbiT1Gs/Xv/4Q="
+  },
+  {
+    "pname": "Microsoft.Extensions.Caching.Memory",
+    "version": "11.0.1",
+    "hash": "sha256-Hehwww+G5wGWTq37nfeuuEiyQWYveB2yD5anZJ3v95Y="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "11.0.1",
+    "hash": "sha256-xr3LHVxMCaOTxrn4R951GAuDbl/vgVo4CdB4fNXBVxk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Binder",
+    "version": "11.0.1",
+    "hash": "sha256-uar9anjbQmV6MCCJMkBCkIZw13yLN1YDAVon7jYwzDk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.CommandLine",
+    "version": "11.0.1",
+    "hash": "sha256-WuebytsQIUKrOADpq2eT4pTPUyhgm40nYrpgbN8l+FM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
+    "version": "11.0.1",
+    "hash": "sha256-EQlOy79wkVFeI9jE+0A549zJZevrVtEvSsfPcpU+Rdk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
+    "version": "11.0.1",
+    "hash": "sha256-y2yeZlERBOewFFpyXmdFXqSCsgEq/DhFGyWJby08OWI="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Json",
+    "version": "11.0.1",
+    "hash": "sha256-nySJniBb/uol8p1/2U6ydN3HM5tEhC9MBAqqjZhmWHI="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.UserSecrets",
+    "version": "11.0.1",
+    "hash": "sha256-281Ez2g2K+a9jtqBr7T65eBCZJaCNlR6yo1ttsx3R8Q="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "10.0.1",
+    "hash": "sha256-RKOB+zPrtQNUbJY/1jR54rKOM8KHPgynPExxugku3I8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.13",
-    "hash": "sha256-iQsWb83BNHtt652J0ljhJvn4X0/QV9A4zzYf9gSmwzg="
+    "version": "11.0.1",
+    "hash": "sha256-4HZbSrFdwkcVsAnoKHtzu/lfrquEm5QB7/R1lNiA7uk="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "11.0.1",
+    "hash": "sha256-HUbCNlyrGyZHHgs2D1T9qyIW6btyUA8nda4Y+yx7Mao="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.13",
-    "hash": "sha256-Z2+btHojrzSfhbb0X3HXpjTbYKcbXJ83DQNyFajzrIw="
+    "pname": "Microsoft.Extensions.Diagnostics",
+    "version": "11.0.1",
+    "hash": "sha256-vAdN9QU9I+SF3c8muAE5KP0l/gerOr6f+JCVuBzcUyg="
   },
   {
     "pname": "Microsoft.Extensions.Features",
-    "version": "10.0.13",
-    "hash": "sha256-k2N24isy6Ypoqa4TZXfM0r+8TzcsCQvZN7pyfv+cl84="
+    "version": "11.0.1",
+    "hash": "sha256-2vpMXhoyhVVtm+DTZ1wkMclHyP7OWux5ey2sz7a8lTU="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileProviders.Physical",
+    "version": "11.0.1",
+    "hash": "sha256-XgfuG/AKZugYLt2tMNw1nuskLAUUpW80czJEXg++zvE="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileSystemGlobbing",
+    "version": "11.0.1",
+    "hash": "sha256-9jb1nV78nmttLeaR4Fd5OZvMC47ZdvxsaoAV0K9FcV8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting",
+    "version": "11.0.1",
+    "hash": "sha256-gT/KkhmC8PAhrtnqxzlsveQafFVlXzSlF1ecaGRyV0M="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "10.0.1",
+    "hash": "sha256-zuLP3SIpCToMOlIPOEv3Kq8y/minecd8k8GSkxFo13E="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.13",
-    "hash": "sha256-q8IVivjMCdtveXC/p+NIoAHLIGktkH2sYtcseF0rz10="
+    "version": "11.0.1",
+    "hash": "sha256-5zBb2etiXydryfgelMZgtD5UvjRR3UtgAsvZFpvX/+c="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Configuration",
+    "version": "11.0.1",
+    "hash": "sha256-yE9pzE3YiyLHlqB/QW+y3g15TInWUAGcbIqI4IraS28="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Console",
+    "version": "11.0.1",
+    "hash": "sha256-ow47QUOeeQsqdJd1tVi83VPkUwPnc5YcRBJUM7pKQb0="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Debug",
+    "version": "11.0.1",
+    "hash": "sha256-FkxNvUo6wTUhTRimHGSjsQpGGJ/o7NqL4uDvZZlTzmE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.EventLog",
+    "version": "11.0.1",
+    "hash": "sha256-Q9J+ujRIcCcsTi5+DL83Q6238HSWuV7TiPiZEcyJKl8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.EventSource",
+    "version": "11.0.1",
+    "hash": "sha256-Y54Oa5lL9QGUKyrwUnJrKMRBODea7PgDRQ8dLgY4Hac="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
+    "version": "11.0.1",
+    "hash": "sha256-VpA9jGr2g09qKGxeq/DTl2/bDrC1BhwqJoGQTRPY6SU="
   },
   {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.13",
-    "hash": "sha256-jAn0MoqAFxa4mXcH+1ZwE9sZOTW0755piXyD3JxWyLE="
+    "pname": "Microsoft.Net.Http.Headers",
+    "version": "11.0.1",
+    "hash": "sha256-X/2bsVRjpGtyWgVcJHNr6Gmk+yooJ+jXfANdQS1DZ40="
   },
   {
-    "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.13",
-    "hash": "sha256-2IXVR6Nzd0E94EBm+/mE3kA1m4dwGPJMOukMCyLgPs4="
+    "pname": "Microsoft.NET.StringTools",
+    "version": "18.9.6",
+    "hash": "sha256-R/dIYS0jMyMLJDNnhvbKz3KnmFaNmsDiEw/MIUlTef4="
   },
   {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.13",
-    "hash": "sha256-el8dy8xue5TLPnwY0irO9YI5Sf6UtAdq0g/wVzIsbm8="
+    "pname": "Microsoft.OpenApi",
+    "version": "3.11.0",
+    "hash": "sha256-lbn3Vk2/hYpo70I3ygNO3NCdhlHeqJuU//h6dPaRxBk="
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.12.2",
-    "hash": "sha256-OjW4VjHhx7h3thJEypPgQvaiScouBV/Vw9krVPGyR6k="
+    "version": "3.11.1",
+    "hash": "sha256-i6FjZszBqkzsKmOLO0KzIlMC8UXN4T/57S8zLKiw5b0="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.SolutionPersistence",
+    "version": "1.0.52",
+    "hash": "sha256-KZGPtOXe6Hv8RrkcsgoLKTRyaCScIpQEa2NhNB3iOXw="
+  },
+  {
+    "pname": "Mono.TextTemplating",
+    "version": "3.0.0",
+    "hash": "sha256-VlgGDvgNZb7MeBbIZ4DE2Nn/j2aD9k6XqNHnASUSDr0="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -134,6 +349,26 @@
     "version": "13.0.4",
     "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
+  {
+    "pname": "SkiaSharp",
+    "version": "4.159.0",
+    "hash": "sha256-vtC9Dc9Wc0GboLeHd7GogqBno6eurQ7ZxjlLZj+edwo="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
+    "version": "4.159.0",
+    "hash": "sha256-rdlfR2Hnj3Wm8dVt5IJBgYQpcN0aetrowGDXyJqmo8U="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "4.159.0",
+    "hash": "sha256-LXJs07d0Xw1TrHq9XJATusQyktf94ms2gxArCMIAbo8="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "4.159.0",
+    "hash": "sha256-oM3zIwr8ysUgDrSpgsnfsgO1mWBuB6MH9VVPmMyHa3Q="
+  },
   {
     "pname": "SmallestCSVParser",
     "version": "1.2.0",
@@ -164,11 +399,81 @@
     "version": "7.4.2",
     "hash": "sha256-u6mZOplpNpSKRjlHD00+dAupwjwXef9NQcSTp+fkrlQ="
   },
+  {
+    "pname": "SQLite",
+    "version": "3.53.4",
+    "hash": "sha256-VkHrWOiEKf1z0J/ClL2qYQpumQmfQUHekSpeSqbXc8o="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-4yXOYahryjgfvTVIcmRIHhxqOWY1Rv7IIDX6ZhGYwqE="
+  },
+  {
+    "pname": "SQLitePCLRaw.config.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-HDkIERpKFOiYg5g2vqnE2jkO3GabKXxATekkIqvuOrE="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "3.0.5",
+    "hash": "sha256-dHa0uOBn2IxMtZijGJO1EQN7iOBcKNUk9LRDP+n2kEg="
+  },
+  {
+    "pname": "SQLitePCLRaw.lib.e_sqlite3",
+    "version": "3.53.3",
+    "hash": "sha256-cstyR3khjgJIM6IeKQPHlanpDAv6AVIPJ5kMNkE/MtQ="
+  },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-EMbT2qxDK7OC3aBsNeX3/8zjYYeSFBvZFlZSfwbvWyU="
+  },
+  {
+    "pname": "System.CodeDom",
+    "version": "6.0.0",
+    "hash": "sha256-uPetUFZyHfxjScu5x4agjk9pIhbCkt5rG4Axj25npcQ="
+  },
   {
     "pname": "System.CodeDom",
     "version": "7.0.0",
     "hash": "sha256-7IPt39cY+0j0ZcRr/J45xPtEjnSXdUJ/5ai3ebaYQiE="
   },
+  {
+    "pname": "System.Composition",
+    "version": "10.0.1",
+    "hash": "sha256-t6hzhdjJl8XBIAry9auOZEy8jkKy1qDRmrZxO+IsmXQ="
+  },
+  {
+    "pname": "System.Composition.AttributedModel",
+    "version": "10.0.1",
+    "hash": "sha256-7jwCCz7Ajmpj26JPlMxU7YbwgxuIHuPvhhwWF2Nyhdw="
+  },
+  {
+    "pname": "System.Composition.Convention",
+    "version": "10.0.1",
+    "hash": "sha256-eWrZ0FvOnhhayxT193qjUy2f0cwhf01jJazpgfVb3Fk="
+  },
+  {
+    "pname": "System.Composition.Hosting",
+    "version": "10.0.1",
+    "hash": "sha256-plHdjDS7vCYaP7Uasnx1J9arP9dzDFUl9EPelYj0f0Q="
+  },
+  {
+    "pname": "System.Composition.Runtime",
+    "version": "10.0.1",
+    "hash": "sha256-mOQdwuSR9Akrbvgq0Ujr+uDN+vFjNbOi1ucOUspvEhU="
+  },
+  {
+    "pname": "System.Composition.TypedParts",
+    "version": "10.0.1",
+    "hash": "sha256-5jBc/52m2MQxR5+AkauTEGhza4sNXr9An1IPQNkvffA="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "11.0.1",
+    "hash": "sha256-Jjae0vsSbBY87OyFdcziRDpfwdUJmkowmq/RtBKSumo="
+  },
   {
     "pname": "System.Management",
     "version": "7.0.2",
@@ -186,7 +491,7 @@
   },
   {
     "pname": "YoutubeExplode",
-    "version": "6.6.2",
-    "hash": "sha256-NlFkK9hOuq6okF8kVTywXw9jW4emLXbi+T9u42vKQ/c="
+    "version": "6.6.4",
+    "hash": "sha256-7zLf4KK5npj7lA1vHIcC6avl+MYZkmKFBiiNPJ+ejUY="
   }
 ]
diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
index 71020b851377..e6ae4ce755da 100644
--- a/pkgs/by-name/so/sockseek/package.nix
+++ b/pkgs/by-name/so/sockseek/package.nix
@@ -11,7 +11,7 @@
   nix-update-script,
 }:
 let
-  version = "3.1.0";
+  version = "4.1.0";
 in
 buildDotnetModule {
   pname = "sockseek";
@@ -21,16 +21,19 @@ buildDotnetModule {
     owner = "fiso64";
     repo = "sockseek";
     rev = "v${version}";
-    hash = "sha256-zNT0jQOvSgTTUB651MA+MOHMy3AP0+07v/qkvk5IMyk=";
+    hash = "sha256-x21A5aIqIaoqkNe/39OE3B4kwh7tTqNXjkEN2CnOQq0=";
   };
+  postPatch = ''
+    substituteInPlace Directory.Build.props \
+      --replace-fail \
+        '<VersionPrefix>' \
+        '<RestoreForceEvaluate>true</RestoreForceEvaluate><VersionPrefix>'
+  '';
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  projectFile = [
-    "Sockseek.HelpGenerator/Sockseek.HelpGenerator.csproj"
-    "Sockseek.Cli/Sockseek.Cli.csproj"
-  ];
+  projectFile = "Sockseek.Cli/Sockseek.Cli.csproj";
   nugetDeps = ./deps.json;
   runtimeDeps = [
     icu
@@ -40,10 +43,13 @@ buildDotnetModule {
     zlib
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
-  dotnetBuildFlags = [
-    "--property:OpenApiGenerateDocuments=false"
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_11_0;
+  dotnetFlags = [
+    "-p:OpenApiGenerateDocuments=false"
+    "-p:SkipNixSettingsGeneration=true"
+    "-p:DeterministicSourcePaths=false"
+    "-p:SkipWebUiBuild=true"
   ];
   executables = [ "sockseek" ];
 
