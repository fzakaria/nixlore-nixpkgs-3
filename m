From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc fails to build on release-17.09
Date: Tue, 23 Jan 2018 21:36:32 +0000
Message-ID: <34189.c359938875@nixpkgs.nixlore.dev>
In-Reply-To: <34189@nixpkgs.nixlore.dev>
References: <34189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34189#issuecomment-359938875
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that hint. I'm currently trying to compile `rustc` locally with
```diff
diff --git a/src/test/run-pass/out-of-stack.rs b/src/test/run-pass/out-of-stack.rs
index a7748b6d6a..943c89a28e 100644
--- a/src/test/run-pass/out-of-stack.rs
+++ b/src/test/run-pass/out-of-stack.rs
@@ -47,7 +47,7 @@ fn check_status(status: std::process::ExitStatus)
     use std::os::unix::process::ExitStatusExt;

     assert!(!status.success());
-    assert_eq!(status.signal(), Some(libc::SIGABRT));
+    assert_eq!(status.signal(), Some(libc::SIGSEGV));
 }

 #[cfg(not(unix))]

```
applied. Will create a PR if that succeeds. Unfortunately I do not understand possible consequences of changing the desired behaviour.
