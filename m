From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Wed, 30 Dec 2026 12:21:51 +0000
Message-ID: <580618.c8220695541@nixpkgs.nixlore.dev>
In-Reply-To: <580618@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#issuecomment-8220695541
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230122151.t_UIcVDqEJbdIubLA833jFbxuZDytRwn-YhU4cnTRSY@z>

I had to add this patch to make this build on the current master:
```diff
diff --git i/pkgs/development/python-modules/pyroscope-io/default.nix w/pkgs/development/python-modules/pyroscope-io/default.nix
index dfa7d2ff3214..bff516a50630 100644
--- i/pkgs/development/python-modules/pyroscope-io/default.nix
+++ w/pkgs/development/python-modules/pyroscope-io/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {

   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'setuptools (>=84.0.0,<84.1.0)' 'setuptools (>=83.0.0,<84.1.0)'
+      --replace-fail 'setuptools (>=84.0.0,<84.1.0)' 'setuptools (>=83.0.0)'
     substituteInPlace dd-trace-py/CMakeLists.txt \
       --replace-fail 'FetchContent_MakeAvailable(absl)' "find_package(absl CONFIG REQUIRED)"
   '';
 ```
 But then I was able to rebase #456491 onto this and the VM test passes
