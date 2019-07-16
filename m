From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Tue, 16 Jul 2019 13:16:27 +0000
Message-ID: <64716.rc303902140@nixpkgs.nixlore.dev>
In-Reply-To: <64716.rc303890341@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev> <64716.rc303890341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#discussion_r303902140
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/python-stub-path-fix.patch b/pkgs/development/tools/build-managers/bazel/python-stub-path-fix.patch
> @@ -1,13 +0,0 @@
> [...]
> ---- a/src/main/java/com/google/devtools/build/lib/bazel/rules/python/python_stub_template.txt
> -+++ b/src/main/java/com/google/devtools/build/lib/bazel/rules/python/python_stub_template.txt
> -@@ -67,7 +67,7 @@ def FindPythonBinary(module_space):
> -     return os.path.join(module_space, PYTHON_BINARY)
> -   else:
> -     # Case 4: Path has to be looked up in the search path.
> --    return SearchPath(PYTHON_BINARY)
> -+    return "NIX_STORE_PYTHON_PATH"

I see, so it's less about the nix version or the system version, and more about 2 vs 3. Ok, I have no issues with it then!
