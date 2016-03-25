From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go doesn't install on darwin (llvm related error about 'aranges')
Date: Fri, 25 Mar 2016 22:44:17 +0000
Message-ID: <14208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14208
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Kernel: Darwin cmmbp.local 15.4.0 Darwin Kernel Version 15.4.0: Fri Feb 26 22:08:05 PST 2016; root:xnu-3248.40.184~3/RELEASE_X86_64 x86_64
- System: OS X 10.11.4 (15E65)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre-git"

**Issue**: Go builds, but doesn't pass necessary tests.

Full log: https://gist.githubusercontent.com/anonymous/43ecd1df74291261fca5/raw/60950945f6d5a8dfde5121096da542577303eb1e/golog.txt

Relevant:

```
--- FAIL: TestDwarfAranges (0.59s)
    runtime-lldb_test.go:218: Missing aranges section
FAIL
FAIL    runtime 17.123s
```

Relevant: https://golang.org/src/runtime/runtime-lldb_test.go#L186

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14208
