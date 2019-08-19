From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Mon, 19 Aug 2019 04:21:18 +0000
Message-ID: <66730.c522405995@nixpkgs.nixlore.dev>
In-Reply-To: <66730@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#issuecomment-522405995
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build this on darwin and got a test failure:

```
builder for '/nix/store/paw7d7vrpxxh5riwpznp2488vk4al75p-starship-0.10.1.drv' failed with exit code 101; last 10 log lines:
   right: `None`', src/modules/python.rs:118:9
  note: Run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
  
  
  failures:
      modules::python::tests::test_no_virtual_env
  
  test result: FAILED. 25 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out
  
  error: test failed, to rerun pass '--bin starship'
[0 built (1 failed), 114 copied (1724.7 MiB), 372.1 MiB DL]
error: build of '/nix/store/paw7d7vrpxxh5riwpznp2488vk4al75p-starship-0.10.1.drv' failed
```
