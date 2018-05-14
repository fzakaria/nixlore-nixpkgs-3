From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.12.0 -> 0.13.0
Date: Mon, 14 May 2018 06:17:52 +0000
Message-ID: <40424.c388708408@nixpkgs.nixlore.dev>
In-Reply-To: <40424@nixpkgs.nixlore.dev>
References: <40424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40424#issuecomment-388708408
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't work when building 0.13.0 on NixOS

here's a simple fix for that:

```
@@ -37,9 +37,11 @@ stdenv.mkDerivation rec {
   postPatch = ''
     find src/main/java/com/google/devtools -type f -print0 | while IFS="" read -r -d "" path; do
       substituteInPlace "$path" \
-        --replace /bin/bash ${customBash}/bin/bash \
-        --replace /usr/bin/env ${coreutils}/bin/env
+        --replace /bin/bash ${customBash}/bin/bash
     done
+    # Fixup scripts that generate scripts. Not fixed up by patchShebangs below.
+    substituteInPlace scripts/bootstrap/compile.sh \
+        --replace /bin/sh ${customBash}/bin/bash
     patchShebangs .
```

> unrelated to the customBash see how the build is now forced to use the correct versions of grep, sed, etc, and the compiled binary references the correct paths for the tools it uses

I'm not sure I understand this one. Even in a pure shell, Bazel uses the grep, sed etc provided by `customBash`. Do you have an example where this is not the case?

> Note this also means the projects being built with Bazel after the hack is removed will have to configure the build correctly using --action_env and use_default_shell_env=True, as is being done for Bazel in the patch.

This is a big breaking change (all rules everywhere would have to be updated) that could make builds non-reproducible depending on whether the user uses Bazel through Nixpkgs or not. Why do you think this would be the "correct" thing to do? In https://github.com/tweag/rules_haskell, we try to avoid `use_default_shell_env=True` like the plague.

> needed a non-customBash approach anyway to make it work on darwin: Bazel uses sandbox-exec to execute actions on darwin, which disallows non-binaries used as interpreters in shebangs.

This is a problem, though unrelated to the upgrade to 0.13 I guess, which can make do with the smaller change I outlined above. And there are other ways to work around this problem that potentially need less patching. Like creating a binary wrapper instead of script one.
