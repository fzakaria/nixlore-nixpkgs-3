From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mypy update broke the python test infrastructure
Date: Fri, 27 Mar 2020 00:45:39 +0000
Message-ID: <83458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83458
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in #83074, the goal post got moved, we have new errors to deal with.

```
/nix/store/zdqc0fsmcx3ihgjmykf2pdd98wmn79np-test-driver.py:118: error:(B Item (B"None"(B of (B"Optional[IO[bytes]]"(B has no attribute (B"readline"(B(B
/nix/store/zdqc0fsmcx3ihgjmykf2pdd98wmn79np-test-driver.py:143: error:(B Argument 1 to (B"XMLGenerator"(B has incompatible type (B"BinaryIO"(B; expected (B"Union[TextIOBase, RawIOBase, StreamWriter, StreamReaderWriter, _Writable, None]"(B(B
/nix/store/zdqc0fsmcx3ihgjmykf2pdd98wmn79np-test-driver.py:742: error:(B Item (B"None"(B of (B"Optional[IO[bytes]]"(B has no attribute (B"__iter__"(B (not iterable)(B
Found 3 errors in 1 file (checked 1 source file)(B
```

I am not working on fixing this, I am not a python developer.

cc @flokli @tfc who recently worked on the testing infra. Don't hesitate to ping other likely saviors.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83458
