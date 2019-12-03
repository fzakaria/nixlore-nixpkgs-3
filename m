From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.python27Packages.Babel tests fail with unicode error
Date: Tue, 03 Dec 2019 10:31:17 +0000
Message-ID: <74904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74904
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building `pkgsMusl.python27Packages.Babel` on latest master fails for me with:

```
ERROR: test_abort_invalid_po_file (tests.messages.test_pofile.ReadPoTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/Babel-2.7.0/tests/messages/test_pofile.py", line 458, in test_abort_invalid_po_file
    output = pofile.read_po(buf, locale='fr', abort_invalid=False)
  File "/build/Babel-2.7.0/babel/messages/pofile.py", line 377, in read_po
    parser.parse(fileobj)
  File "/build/Babel-2.7.0/babel/messages/pofile.py", line 310, in parse
    self._process_message_line(lineno, line)
  File "/build/Babel-2.7.0/babel/messages/pofile.py", line 210, in _process_message_line
    self._process_keyword_line(lineno, line, obsolete)
  File "/build/Babel-2.7.0/babel/messages/pofile.py", line 222, in _process_keyword_line
    self._invalid_pofile(line, lineno, "Start of line didn't match any expected keyword.")
  File "/build/Babel-2.7.0/babel/messages/pofile.py", line 325, in _invalid_pofile
    print(u"WARNING: Problem on line {0}: {1}".format(lineno + 1, line))
UnicodeEncodeError: 'ascii' codec can't encode character u'\xe0' in position 84: ordinal not in range(128)

----------------------------------------------------------------------
Ran 253 tests in 0.432s

FAILED (errors=1)
```

Relevant code:

https://github.com/NixOS/nixpkgs/blob/e4d1d83f954b24358ee6088e2c2dc7a8b432483d/pkgs/development/python-modules/Babel/default.nix#L14-L20

I think `libcLocales` is not necessary for musl (see also https://github.com/NixOS/nixpkgs/pull/43666), but I haven't managed to make that test not fail.

Do locales with Python have to be handled differently with musl somehow?

CC @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74904
