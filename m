From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/45] roslyn-ls: 5.15.0-1.26609.1 -> 5.15.0-1.26615.14
Date: Sat, 08 Aug 2026 19:58:33 +0000
Message-ID: <550583.patch.0aef2e9c33f9@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/0aef2e9c33f940f8d3e6aaf0ef9fa46d7d92319c
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roslyn-ls/deps.json   | 204 ++++++++++++++++----------
 pkgs/by-name/ro/roslyn-ls/package.nix |   6 +-
 2 files changed, 129 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
index c09d3e8ca24b..c4cc11994cc2 100644
--- a/pkgs/by-name/ro/roslyn-ls/deps.json
+++ b/pkgs/by-name/ro/roslyn-ls/deps.json
@@ -13,9 +13,9 @@
   },
   {
     "pname": "MessagePack",
-    "version": "2.5.303",
-    "hash": "sha256-GayjEcVaaipB9aFOx+GDT9IHui0bIs9/dhHThkU+Cc0=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack/2.5.303/messagepack.2.5.303.nupkg"
+    "version": "2.5.307",
+    "hash": "sha256-W/MlivSOR1+UDfWlP9xzXUCg5FUw/1RrGyyOoXzSCQk=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack/2.5.307/messagepack.2.5.307.nupkg"
   },
   {
     "pname": "MessagePack.Annotations",
@@ -25,9 +25,9 @@
   },
   {
     "pname": "MessagePack.Annotations",
-    "version": "2.5.303",
-    "hash": "sha256-yjdhUaF6Rn/DjFACdXt5SxLrmUKnUK4DcnUNZLQqYh0=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack.annotations/2.5.303/messagepack.annotations.2.5.303.nupkg"
+    "version": "2.5.307",
+    "hash": "sha256-OVN3SBUtP/RAyzl5wNolZea6cwSRWtGnrk3KZ48xKNw=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack.annotations/2.5.307/messagepack.annotations.2.5.307.nupkg"
   },
   {
     "pname": "MessagePackAnalyzer",
@@ -37,9 +37,9 @@
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "10.0.10",
-    "hash": "sha256-5r0eu7pUUm+BaxoDeJ3FnL/J/z3WzoNKRbSATY8QOUI=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.bcl.asyncinterfaces/10.0.10/microsoft.bcl.asyncinterfaces.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-+5NS5iEd+FCQlIYSgeYnVHlW46gfu6QbavHYKbrlyAs=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.bcl.asyncinterfaces/10.0.14/microsoft.bcl.asyncinterfaces.10.0.14.nupkg"
   },
   {
     "pname": "Microsoft.Bcl.HashCode",
@@ -91,9 +91,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
-    "version": "5.14.0-1.26565.1",
-    "hash": "sha256-xj8Ax8H915VYW7J/226MEer33T/ISAqWt7gthewhA/0=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.14.0-1.26565.1/microsoft.codeanalysis.bannedapianalyzers.5.14.0-1.26565.1.nupkg"
+    "version": "5.15.0-1.26613.2",
+    "hash": "sha256-FGH0ercSXyFKFWn03mLJcrrs8i4MGfzCo7nDjuFtCfo=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.15.0-1.26613.2/microsoft.codeanalysis.bannedapianalyzers.5.15.0-1.26613.2.nupkg"
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
@@ -115,9 +115,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.PublicApiAnalyzers",
-    "version": "5.14.0-1.26565.1",
-    "hash": "sha256-7OpfM6NlZzCymiGQB/UAo7LfOzmcM5KYLNFXZjeMr/U=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.14.0-1.26565.1/microsoft.codeanalysis.publicapianalyzers.5.14.0-1.26565.1.nupkg"
+    "version": "5.15.0-1.26613.2",
+    "hash": "sha256-XtAyjm6PNUo3QxStRNg4nek7bbhgyf73HlnOasFmY8M=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.15.0-1.26613.2/microsoft.codeanalysis.publicapianalyzers.5.15.0-1.26613.2.nupkg"
   },
   {
     "pname": "Microsoft.CSharp",
@@ -133,21 +133,21 @@
   },
   {
     "pname": "Microsoft.DotNet.Arcade.Sdk",
-    "version": "11.0.0-beta.26607.5",
-    "hash": "sha256-7vbjspuYdaTVDslrpJSGQczzGinqjOc//ceZpMIkFTs=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/11.0.0-beta.26607.5/microsoft.dotnet.arcade.sdk.11.0.0-beta.26607.5.nupkg"
+    "version": "11.0.0-beta.26614.3",
+    "hash": "sha256-xHs1pTpjzt56oo7JygF9+XVdwWP7MxvTYrar0dmxZKg=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/11.0.0-beta.26614.3/microsoft.dotnet.arcade.sdk.11.0.0-beta.26614.3.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.Helix.JobMonitor",
-    "version": "11.0.0-beta.26607.5",
-    "hash": "sha256-UnF2LIYAmoMbNUIl6KDSVcWvbja6YUcjebz24+DIDhs=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/11.0.0-beta.26607.5/microsoft.dotnet.helix.jobmonitor.11.0.0-beta.26607.5.nupkg"
+    "version": "11.0.0-beta.26614.3",
+    "hash": "sha256-XLCSOK8p1kQSG2BybZdDIkwI77poGRBSW1U6XX+3+LA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/11.0.0-beta.26614.3/microsoft.dotnet.helix.jobmonitor.11.0.0-beta.26614.3.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.XliffTasks",
-    "version": "11.0.0-beta.26607.5",
-    "hash": "sha256-n3YV2OwL30iUP9Jbus2OePoyrV9SmpbWGjZV+V+hWYM=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/11.0.0-beta.26607.5/microsoft.dotnet.xlifftasks.11.0.0-beta.26607.5.nupkg"
+    "version": "11.0.0-beta.26614.3",
+    "hash": "sha256-HQR1hHFVNkascdEleROS3XcabcPRYFPRNFgYgME3E8I=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/11.0.0-beta.26614.3/microsoft.dotnet.xlifftasks.11.0.0-beta.26614.3.nupkg"
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -269,6 +269,12 @@
     "hash": "sha256-2GGRgH8bQJMPVIxIT03vFmKw4GfPJ2k2b/7IoOWB2yc=",
     "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.analyzers/4.11.156/microsoft.servicehub.analyzers.4.11.156.nupkg"
   },
+  {
+    "pname": "Microsoft.ServiceHub.Analyzers",
+    "version": "4.11.240",
+    "hash": "sha256-WC6WGljYHqfN6bjmnhw13rYYw6R/rlZpFp/3EDTfZLQ=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.analyzers/4.11.240/microsoft.servicehub.analyzers.4.11.240.nupkg"
+  },
   {
     "pname": "Microsoft.ServiceHub.Client",
     "version": "4.6.3200",
@@ -277,9 +283,9 @@
   },
   {
     "pname": "Microsoft.ServiceHub.Framework",
-    "version": "4.11.156",
-    "hash": "sha256-wxxkDhIXYny19ClsbeoZcITv6dNF+4IouMerHiVYJIE=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.framework/4.11.156/microsoft.servicehub.framework.4.11.156.nupkg"
+    "version": "4.11.240",
+    "hash": "sha256-K977/u2yoKWfGqB8cTtu6hpgFtUa1+GZUV/PWYwygTc=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.framework/4.11.240/microsoft.servicehub.framework.4.11.240.nupkg"
   },
   {
     "pname": "Microsoft.Testing.Platform.ServerMode.Client.Sources",
@@ -301,15 +307,15 @@
   },
   {
     "pname": "Microsoft.VisualStudio.Composition",
-    "version": "18.9.89",
-    "hash": "sha256-ZyEBGx9z+NpwMEbOzkA2vlJ1ATDlcDgOAOI2p/f3YCE=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.composition/18.9.89/microsoft.visualstudio.composition.18.9.89.nupkg"
+    "version": "18.9.108",
+    "hash": "sha256-qjBQdvKJcBKKyvObBK0lxsZufyVArectO+J65+3aets=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition/18.9.108/microsoft.visualstudio.composition.18.9.108.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Composition.Analyzers",
-    "version": "18.9.89",
-    "hash": "sha256-xWV8Ow0H1/4b3iNnXNJzomB3373fjVq4AEDvjgGxUSw=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.composition.analyzers/18.9.89/microsoft.visualstudio.composition.analyzers.18.9.89.nupkg"
+    "version": "18.9.108",
+    "hash": "sha256-Wq43TqP7VbnZukSw2/TjN9jVzVINwf366CGY5tINeEo=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition.analyzers/18.9.108/microsoft.visualstudio.composition.analyzers.18.9.108.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Debugger.Contracts",
@@ -343,15 +349,15 @@
   },
   {
     "pname": "Microsoft.VisualStudio.Threading",
-    "version": "18.7.131",
-    "hash": "sha256-fRteORe/HlJXP058uTMR2I7pQvvIOXSth9msehBe3Bc=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.threading/18.7.131/microsoft.visualstudio.threading.18.7.131.nupkg"
+    "version": "18.13.4",
+    "hash": "sha256-lXTYRT7UI0JgQI/ShsjL+sRj30wjrBPHRSi/d7Oh9fE=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading/18.13.4/microsoft.visualstudio.threading.18.13.4.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Analyzers",
-    "version": "18.7.131",
-    "hash": "sha256-AA4vZO7DyWqnYpSW8lPznjzu/3NYdfPajeL3cInGD6w=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.threading.analyzers/18.7.131/microsoft.visualstudio.threading.analyzers.18.7.131.nupkg"
+    "version": "18.13.4",
+    "hash": "sha256-bGWxo6j0OICZAXJfMqfOvepyLAyVFwljinXMGbuN1mA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading.analyzers/18.13.4/microsoft.visualstudio.threading.analyzers.18.13.4.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Only",
@@ -361,15 +367,21 @@
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Only",
-    "version": "18.7.131",
-    "hash": "sha256-Me/uKbj8qOBVF4YakHj+XRny/8U0MHjWbsiRXBYjMww=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.threading.only/18.7.131/microsoft.visualstudio.threading.only.18.7.131.nupkg"
+    "version": "18.12.1",
+    "hash": "sha256-rIkmgZC8KcLcVEXLNOuuRv/QicX5Ay2fU6t9/Pf3zmA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading.only/18.12.1/microsoft.visualstudio.threading.only.18.12.1.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Only",
-    "version": "18.7.23",
-    "hash": "sha256-xkDoDPbBiZQIemCJ6pYuP7tt6hpS6DujYVuxDR0TE3Y=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading.only/18.7.23/microsoft.visualstudio.threading.only.18.7.23.nupkg"
+    "version": "18.13.4",
+    "hash": "sha256-pm7bnfiFlwiYGiTA9+geXHBbbwF0WSoMPJJZGPBC4v8=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading.only/18.13.4/microsoft.visualstudio.threading.only.18.13.4.nupkg"
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "18.7.131",
+    "hash": "sha256-Me/uKbj8qOBVF4YakHj+XRny/8U0MHjWbsiRXBYjMww=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.threading.only/18.7.131/microsoft.visualstudio.threading.only.18.7.131.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Utilities.Internal",
@@ -391,9 +403,9 @@
   },
   {
     "pname": "Nerdbank.MessagePack",
-    "version": "1.2.34",
-    "hash": "sha256-rUCJNLVojA5XkNaa0Xx5gC+G1iH9nOncaUngk+/I1e4=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/nerdbank.messagepack/1.2.34/nerdbank.messagepack.1.2.34.nupkg"
+    "version": "1.4.95",
+    "hash": "sha256-bXOZ8PT08ilHjIeJNiBPj2PSPe/sJcBIDG1UjbHgdzA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/nerdbank.messagepack/1.4.95/nerdbank.messagepack.1.4.95.nupkg"
   },
   {
     "pname": "Nerdbank.Streams",
@@ -469,9 +481,9 @@
   },
   {
     "pname": "NuGet.Versioning",
-    "version": "8.3.0-rc.10413",
-    "hash": "sha256-wQjtX5suI661tHPffjUoVQ6vy00ZMQwdLx+LqVj+WWc=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.3.0-rc.10413/nuget.versioning.8.3.0-rc.10413.nupkg"
+    "version": "8.3.0-rc.11530",
+    "hash": "sha256-PNn/OQH7sVZchwg+ootdmft4EN+UrP21He37urIxckk=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.3.0-rc.11530/nuget.versioning.8.3.0-rc.11530.nupkg"
   },
   {
     "pname": "PolyType",
@@ -479,6 +491,12 @@
     "hash": "sha256-J/7MGrY/O0MW429HtRFHPbOD21XLa0c1XSg+wJFky4w=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/polytype/1.3.1/polytype.1.3.1.nupkg"
   },
+  {
+    "pname": "PolyType",
+    "version": "1.4.1",
+    "hash": "sha256-BmsjcBp1QeYSfj48Nz0T4FigslsHyj76SWXNgxeL9GQ=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/polytype/1.4.1/polytype.1.4.1.nupkg"
+  },
   {
     "pname": "PowerShell",
     "version": "7.6.0",
@@ -487,9 +505,9 @@
   },
   {
     "pname": "Roslyn.Diagnostics.Analyzers",
-    "version": "5.14.0-1.26565.1",
-    "hash": "sha256-lIvaA4ZcrmlXUg8qHgM1wJNH8yuUUo3PPpA+eWNMGnQ=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.14.0-1.26565.1/roslyn.diagnostics.analyzers.5.14.0-1.26565.1.nupkg"
+    "version": "5.15.0-1.26613.2",
+    "hash": "sha256-DsnyPgxJrN0+UutQMxCx+XhzCaXXIgklyPnEGc0hUTM=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.15.0-1.26613.2/roslyn.diagnostics.analyzers.5.15.0-1.26613.2.nupkg"
   },
   {
     "pname": "SQLitePCLRaw.bundle_green",
@@ -523,9 +541,9 @@
   },
   {
     "pname": "StreamJsonRpc",
-    "version": "2.26.114",
-    "hash": "sha256-ahibaPiGsPM0yQyIwjkE+fWQ5VcRMw991Hc5eJniFEg=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/streamjsonrpc/2.26.114/streamjsonrpc.2.26.114.nupkg"
+    "version": "2.26.164",
+    "hash": "sha256-9yl4H+lPfXQ3cmuDBCD6nJi/02mFd04tRbEPtf7k/fI=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/streamjsonrpc/2.26.164/streamjsonrpc.2.26.164.nupkg"
   },
   {
     "pname": "System.Buffers",
@@ -541,9 +559,9 @@
   },
   {
     "pname": "System.Collections.Immutable",
-    "version": "10.0.10",
-    "hash": "sha256-+5SwzGC24UHQaOmkineGMshS3HEY+/GjgtaE0ywggj8=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.collections.immutable/10.0.10/system.collections.immutable.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-rildr6lXKOygQRDtfUPtk5rkdpO9CaqFo2cbXqtJkgc=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.collections.immutable/10.0.14/system.collections.immutable.10.0.14.nupkg"
   },
   {
     "pname": "System.Collections.Immutable",
@@ -559,15 +577,15 @@
   },
   {
     "pname": "System.ComponentModel.Composition",
-    "version": "10.0.10",
-    "hash": "sha256-EBmfqd9YK1zk8TsudUUROvIjI+YfgBVktUgUC70omsE=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.componentmodel.composition/10.0.10/system.componentmodel.composition.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-YmX9QdXMWp3E8575XX+EJ6me7MnEqc1vUbYIc3Gkhdc=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.componentmodel.composition/10.0.14/system.componentmodel.composition.10.0.14.nupkg"
   },
   {
     "pname": "System.Composition",
-    "version": "10.0.10",
-    "hash": "sha256-u3CKzFRnQ10eMC67s610GQj5/CaEGxxpDtQB028NbzA=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition/10.0.10/system.composition.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-N4JZwvz7m+unY2qemfddO58Xp0q9j0G/k3nl8JNio54=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition/10.0.14/system.composition.10.0.14.nupkg"
   },
   {
     "pname": "System.Composition.AttributedModel",
@@ -575,30 +593,60 @@
     "hash": "sha256-aGKpD94yaSuK0vmdV8tSPZ4BtHaFZ90H2XxbePvmaMs=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.attributedmodel/10.0.10/system.composition.attributedmodel.10.0.10.nupkg"
   },
+  {
+    "pname": "System.Composition.AttributedModel",
+    "version": "10.0.14",
+    "hash": "sha256-LGZkKxNd8DturhR9Fq0I2hM4MrkWzGbRQ1e1IEIp3lA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.attributedmodel/10.0.14/system.composition.attributedmodel.10.0.14.nupkg"
+  },
   {
     "pname": "System.Composition.Convention",
     "version": "10.0.10",
     "hash": "sha256-o+ptLKlKBZAYri+QVDCeP4ljfXDCQ176fUaI0FeHL2o=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.convention/10.0.10/system.composition.convention.10.0.10.nupkg"
   },
+  {
+    "pname": "System.Composition.Convention",
+    "version": "10.0.14",
+    "hash": "sha256-znzjQiWdeKBgWpYAWF1jNVTKBnVRADw6R1mb1cIUsSA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.convention/10.0.14/system.composition.convention.10.0.14.nupkg"
+  },
   {
     "pname": "System.Composition.Hosting",
     "version": "10.0.10",
     "hash": "sha256-VMZs+YqwwIJsCpUiC+kdbDjG7l+qnjk7Nq4Tnbtg058=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.hosting/10.0.10/system.composition.hosting.10.0.10.nupkg"
   },
+  {
+    "pname": "System.Composition.Hosting",
+    "version": "10.0.14",
+    "hash": "sha256-5FRDWU6KbIuQPjBX3fq5/h9JI8bgl9jofGobj5VZfvI=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.hosting/10.0.14/system.composition.hosting.10.0.14.nupkg"
+  },
   {
     "pname": "System.Composition.Runtime",
     "version": "10.0.10",
     "hash": "sha256-HTIvnvhcTdMdEv7Y20vK+VuQy9reqOfMQRKWjzeEr+I=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.runtime/10.0.10/system.composition.runtime.10.0.10.nupkg"
   },
+  {
+    "pname": "System.Composition.Runtime",
+    "version": "10.0.14",
+    "hash": "sha256-KyHgijo/zOnI18OFk5AJv3uXMU0Uj9kCoTzYVuZeasA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.runtime/10.0.14/system.composition.runtime.10.0.14.nupkg"
+  },
   {
     "pname": "System.Composition.TypedParts",
     "version": "10.0.10",
     "hash": "sha256-Qx3V/LSM5jHwnHVl77w3G7jK3EhnFWgmWxCAJ1Fyres=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.typedparts/10.0.10/system.composition.typedparts.10.0.10.nupkg"
   },
+  {
+    "pname": "System.Composition.TypedParts",
+    "version": "10.0.14",
+    "hash": "sha256-rlE75yeXq1/MeoujfGc1uri3VilrVXKy9r9a3z+lZj4=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.typedparts/10.0.14/system.composition.typedparts.10.0.14.nupkg"
+  },
   {
     "pname": "System.Configuration.ConfigurationManager",
     "version": "10.0.10",
@@ -613,9 +661,9 @@
   },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "10.0.10",
-    "hash": "sha256-/zO7Khr+1M20OAod7s72Ferz7mQYJm0DxCuj8xq1FzM=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.diagnostics.diagnosticsource/10.0.10/system.diagnostics.diagnosticsource.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-aQ/VEzmdVb8sFkTvEStKJLUaVRBOTUD4k0sNRqJN98Q=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.diagnostics.diagnosticsource/10.0.14/system.diagnostics.diagnosticsource.10.0.14.nupkg"
   },
   {
     "pname": "System.Diagnostics.EventLog",
@@ -643,9 +691,9 @@
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "10.0.10",
-    "hash": "sha256-5zgRyEXDa3tdoLJfT9tXMwDGkf2fRdVpj4QD3hNs+I4=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.io.pipelines/10.0.10/system.io.pipelines.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-zBU6rg25TndemF+QfCvtiLrT0+jBZgWXQSyjeQVWADc=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.io.pipelines/10.0.14/system.io.pipelines.10.0.14.nupkg"
   },
   {
     "pname": "System.IO.Pipes.AccessControl",
@@ -757,15 +805,15 @@
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "10.0.10",
-    "hash": "sha256-9pXOjNDFcHTbyGHL6Rro/saYm7jxSgOjlUJ+aLBQegM=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.text.encodings.web/10.0.10/system.text.encodings.web.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-PbOTT1lcMGGOdRwAOFLcm2QGeBZT+aGTbI3wID43kmE=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.text.encodings.web/10.0.14/system.text.encodings.web.10.0.14.nupkg"
   },
   {
     "pname": "System.Text.Json",
-    "version": "10.0.10",
-    "hash": "sha256-vlC76Dp0+NY2DC6O5vFm6b9loGJfg/tghOJfKS6i778=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.text.json/10.0.10/system.text.json.10.0.10.nupkg"
+    "version": "10.0.14",
+    "hash": "sha256-77QRbvx4hgLRZ9qbwIbGXZfLMv1GJBEOsA4/+I5XyMg=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.text.json/10.0.14/system.text.json.10.0.14.nupkg"
   },
   {
     "pname": "System.Threading.Channels",
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index 24c26090e5a7..70f54b9226e8 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -41,18 +41,18 @@ in
 buildDotnetModule (finalAttrs: {
   inherit pname dotnet-sdk dotnet-runtime;
 
-  vsVersion = "11.15.9-prerelease";
+  vsVersion = "11.17.17-prerelease";
   src = fetchFromGitHub {
     owner = "dotnet";
     repo = "roslyn";
     rev = "VSCode-CSharp-${finalAttrs.vsVersion}";
-    hash = "sha256-/4vJBIP8UMvvytKDb6s7ZKc3wGFfXY+MZMzwbxuSdOk=";
+    hash = "sha256-9DBBnGi+tWA1sl50nn3/19cdr3j/e4sWtE/hJDUeTIY=";
   };
 
   # versioned independently from vscode-csharp
   # "roslyn" in here:
   # https://github.com/dotnet/vscode-csharp/blob/main/package.json
-  version = "5.15.0-1.26609.1";
+  version = "5.15.0-1.26615.14";
   projectFile = map (project: "src/LanguageServer/${project}/${project}.csproj") projects;
   useDotnetFromEnv = true;
   nugetDeps = ./deps.json;
