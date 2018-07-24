From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel with rules_typescript does not work
Date: Tue, 24 Jul 2018 21:06:58 +0000
Message-ID: <43955.c407552382@nixpkgs.nixlore.dev>
In-Reply-To: <43955@nixpkgs.nixlore.dev>
References: <43955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43955#issuecomment-407552382
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mboes the following patch to `rules_typescript` worked, I will submit the patch upstream but I'm unsure if they will merge it.

```diff
diff --git a/internal/build_defs.bzl b/internal/build_defs.bzl
index ee3b32d..f3a01c2 100644
--- a/internal/build_defs.bzl
+++ b/internal/build_defs.bzl
@@ -74,6 +74,7 @@ def _compile_action(ctx, inputs, outputs, tsconfig_file, node_opts, description
         execution_requirements = {
             "supports-workers": str(int(ctx.attr.supports_workers)),
         },
+        use_default_shell_env = True,
     )

     # Enable the replay_params in case an aspect needs to re-build this library.
```
