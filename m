From: "InnocentZero" <InnocentZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra build failure: fclones
Date: Sun, 27 Dec 2026 14:33:08 +0000
Message-ID: <608075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608075
X-GitHub-Login: InnocentZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Hydra build job that failed](https://hydra.nixos.org/build/358556002)

[Logs](https://hydra.nixos.org/build/358556002/log/tail)

Not sure where the problem is really, in upstream fclones or in hydra. This failure is causing me to have a cache miss when I update my flake (I'm on unstable), and forces an fclones build locally.

Inlining the relevant logs here:

```
failures:

---- reflink::test::test_reflink_command_fills_file_with_content_not_ioctl_linux stdout ----

thread 'reflink::test::test_reflink_command_fills_file_with_content_not_ioctl_linux' (8564) panicked at fclones/src/reflink.rs:524:37:
called `Result::unwrap()` on an `Err` value: Custom { kind: Unsupported, error: "Failed to deduplicate /build/source/fclones/target/test/dedupe/reflink_test/file_2 -> /build/source/fclones/target/test/dedupe/reflink_test/file_1: Failed to list extended attributes of /build/source/fclones/target/test/dedupe/reflink_test/file_2: Operation not supported (os error 95)" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- reflink::test::test_reflink_command_works_with_files_too_large_anyos stdout ----

thread 'reflink::test::test_reflink_command_works_with_files_too_large_anyos' (8565) panicked at fclones/src/reflink.rs:364:67:
called `Result::unwrap()` on an `Err` value: PoisonError { .. }


failures:
    reflink::test::test_reflink_command_fills_file_with_content_not_ioctl_linux
    reflink::test::test_reflink_command_works_with_files_too_large_anyos

test result: FAILED. 167 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.84s
```

The 2nd failure happens due to the mutex poisoning of the first one.


CC: @cyounkins @JarvisCraft

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608075
