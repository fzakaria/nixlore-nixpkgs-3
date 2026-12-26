From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-du
Date: Sat, 26 Dec 2026 02:49:56 +0000
Message-ID: <607475.c8082837121@nixpkgs.nixlore.dev>
In-Reply-To: <607475@nixpkgs.nixlore.dev>
References: <607475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607475#issuecomment-8082837121
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from disabling tests, AI tested that this patch fixes it:

```diff
diff --git a/tests/common.rs b/tests/common.rs
index a868088..4e9ef9b 100644
--- a/tests/common.rs
+++ b/tests/common.rs
@@ -51,7 +51,8 @@ pub fn call(exe: &'static str, t: &TestDir) -> Command {
 }
 
 pub fn call_self(t: &TestDir) -> Command {
-    let mut c = setup_nix_env(t.cmd(), t);
+    // Not `t.cmd()` because of https://github.com/emk/subtitles-rs/issues/65
+    let mut c = setup_nix_env(Command::new(env!("CARGO_BIN_EXE_nix-du")), t);
     c.current_dir(t.path("."));
     c
 }
```

I'll let the maintainer decide whether to disable tests for now, or patch this in nixpkgs for now, or to patch this in nix-du immediately and update the version in nixpkgs.
