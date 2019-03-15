From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsd: init at 0.13.0
Date: Fri, 15 Mar 2019 04:23:37 +0000
Message-ID: <57116.c473154102@nixpkgs.nixlore.dev>
In-Reply-To: <57116@nixpkgs.nixlore.dev>
References: <57116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57116#issuecomment-473154102
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just failed to build this on macOS.

```
> nix build -f . lsd
builder for '/nix/store/47k8sc0hlqgp7pj00rwwdcaxx8gj9qkb-lsd-0.13.0.drv' failed with exit code 101; last 10 log lines:
  thread 'meta::filetype::test::test_socket_type' panicked at 'failed to create the socket: Custom { kind: InvalidInput, error: StringError("path must be shorter than SUN_LEN") }', src/libcore/result.rs:1009:5
  note: Run with `RUST_BACKTRACE=1` for a backtrace.
  
  
  failures:
      meta::filetype::test::test_socket_type
  
  test result: FAILED. 50 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out
  
  error: test failed, to rerun pass '--bin lsd'
```
