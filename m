From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripasso-cursive: unstable-2019-08-27 -> 0.3.0
Date: Mon, 11 Nov 2019 07:13:07 +0000
Message-ID: <72188.c552321669@nixpkgs.nixlore.dev>
In-Reply-To: <72188@nixpkgs.nixlore.dev>
References: <72188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72188#issuecomment-552321669
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious, I'm getting the following build failure locally (NixOS x86_64):
```
running 2 tests
test pass::test::get_password_dir_no_env ... ok
test pass::test::get_password_dir ... FAILED

failures:

---- pass::test::get_password_dir stdout ----
thread 'pass::test::get_password_dir' panicked at 'called `Result::unwrap()` on an `Err` value: Generic("failed to locate password directory")', src/libcore/result.rs:1084:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.


failures:
    pass::test::get_password_dir

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--lib'
builder for '/nix/store/rgdqspr9wm7z537a4536jfz0vwr5q4sd-ripasso-cursive-0.2.1.drv' failed with exit code 101
error: build of '/nix/store/rgdqspr9wm7z537a4536jfz0vwr5q4sd-ripasso-cursive-0.2.1.drv' failed
```

But it seems to work on the build bot. The bot managed to build it on both aarch64 and x86_64 linux. So that's fine I guess?

We also have darwin as a new platform, where the build seems to fail. You have the full log here: https://logs.nix.ci/?key=nixos/nixpkgs.72188&attempt_id=abcfb437-2b42-4c2a-8f14-2a6465364206
