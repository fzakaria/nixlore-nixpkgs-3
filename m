From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripasso-cursive: init unstable at 2019-08-27
Date: Sat, 24 Aug 2019 17:33:58 +0000
Message-ID: <67402.c524568068@nixpkgs.nixlore.dev>
In-Reply-To: <67402@nixpkgs.nixlore.dev>
References: <67402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67402#issuecomment-524568068
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have unit tests failing as well:
```
running 2 tests
test pass::test::get_password_dir ... ok
test pass::test::get_password_dir_no_env ... FAILED

failures:

---- pass::test::get_password_dir_no_env stdout ----
thread 'pass::test::get_password_dir_no_env' panicked at 'called `Result::unwrap_err()` on an `Ok` value: "/build/.tmplCgR7Z"', src/libcore/result.rs:999:5
note: Run with `RUST_BACKTRACE=1` environment variable to display a backtrace.


failures:
    pass::test::get_password_dir_no_env

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--lib'
```
