From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Tue, 15 Dec 2026 14:33:02 +0000
Message-ID: <498033.c7738438424@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-7738438424
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to resolve that CI issue locally with this patch:

```diff
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..71233b660425 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3565,6 +3565,9 @@
   "dotnet-sdk-vs-dotnetcorepackages.sdk": [
     "index.html#dotnet-sdk-vs-dotnetcorepackages.sdk"
   ],
+  "dotnet-sdk-workloads": [
+    "index.html#dotnet-sdk-workloads"
+  ],
   "dotnetcorepackages.sdk-vs-dotnetcorepackages.runtime-vs-dotnetcorepackages.aspnetcore": [
     "index.html#dotnetcorepackages.sdk-vs-dotnetcorepackages.runtime-vs-dotnetcorepackages.aspnetcore"
   ],
```
