From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Tue, 17 Dec 2019 00:27:24 +0000
Message-ID: <75676.r332954961@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#pullrequestreview-332954961
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like `export LC_ALL="en_US.UTF-8"` is still needed for python27:

```
======================================================================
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
Ran 253 tests in 0.457s
```
