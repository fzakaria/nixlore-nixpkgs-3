From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Sun, 12 Apr 2020 18:19:20 +0000
Message-ID: <84973.c612656049@nixpkgs.nixlore.dev>
In-Reply-To: <84973@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#issuecomment-612656049
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error when building with `nixpkgs-review pr 84973`:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/val/.cache/nixpkgs-review/pr-84973-2/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/5myfvvn8896z5qqlspxjhkskw9yw3kgp-python3.8-pxml-0.2.13.drv' failed with exit code 1; last 10 log lines:
    File "/build/pxml-0.2.13/pxml/test.py", line 89, in test_canonicalAttributeOrder
      self.assertEqual(out.getvalue(), chk)
  AssertionError: b'<?x[28 chars]TF-8"?>\n<root>\n  <zig a="1" c="2" b="3">foo</zig>\n</root>\n' != b'<?x[28 chars]TF-8"?>\n<root>\n  <zig a="1" b="3" c="2">foo</zig>\n</root>\n'
  
  ----------------------------------------------------------------------
  Ran 1 test in 0.012s
  
  FAILED (failures=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=0 failures=1>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=0 failures=1>
cannot build derivation '/nix/store/a87fbh6nfm25ksayjbfvvwrpmg4zfp3l-env.drv': 1 dependencies couldn't be built
```
