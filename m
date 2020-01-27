From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Mon, 27 Jan 2020 23:39:36 +0000
Message-ID: <75676.c579008837@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-579008837
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH I think the bug is squarely in Babel's side: builds shouldn't depend upon a build-time PTY and it is useful for builds to continue working in older versions of Nix.

I have figured out what the precise difference is.

From https://stackoverflow.com/questions/17430168/python-encoding-issue-when-using-linux/17430280#17430280:

> When redirecting the output, `sys.stdout` is not connected to a terminal and Python cannot determine the output encoding. When _not_ directing the output, Python can detect that sys.stdout is a TTY and will use the codec configured for that TTY when printing unicode.

To verify it, I printed In the Babel test suite ([here](https://github.com/python-babel/babel/blob/4fa749b918810b52a63b312d82e4003e24db0406/tests/messages/test_pofile.py#L456)):

```python
        import sys, locale, os
        print(('sys.stdout.encoding', sys.stdout.encoding))
        print(('sys.stdout.isatty()', sys.stdout.isatty()))
        print(('locale.getpreferredencoding()', locale.getpreferredencoding()))
        print(('sys.getfilesystemencoding()', sys.getfilesystemencoding()))
        print(('os.environ["PYTHONIOENCODING"]', os.environ.get("PYTHONIOENCODING")))
```

and got:

```python
# nix 2.2.2 with Python 2.7

('sys.stdout.encoding', None)
('sys.stdout.isatty()', False)
('locale.getpreferredencoding()', 'UTF-8')
('sys.getfilesystemencoding()', 'UTF-8')
('os.environ["PYTHONIOENCODING"]', None)

# nix 2.3.2 with Python 2.7

('sys.stdout.encoding', 'UTF-8')
('sys.stdout.isatty()', True)
('locale.getpreferredencoding()', 'UTF-8')
('sys.getfilesystemencoding()', 'UTF-8')
('os.environ["PYTHONIOENCODING"]', None)

# nix 2.2.2 with Python 3.7

('sys.stdout.encoding', 'UTF-8')
('sys.stdout.isatty()', False)
('locale.getpreferredencoding()', 'UTF-8')
('sys.getfilesystemencoding()', 'utf-8')
('os.environ["PYTHONIOENCODING"]', None)

# nix 2.3.2 with Python 3.7

('sys.stdout.encoding', 'UTF-8')
('sys.stdout.isatty()', True)
('locale.getpreferredencoding()', 'UTF-8')
('sys.getfilesystemencoding()', 'utf-8')
('os.environ["PYTHONIOENCODING"]', None)
```

As you can see:

* The nix 2.2 -> 2.3 output, as expected, switches `isatty()` to `True`.
* Python 3 defaults `sys.stdout.encoding` to `'UTF-8'` if it's not a TTY, and Python 2 defaults it to `None`.

When on Python 2.7 with Nix 2.2 [this line](https://github.com/python-babel/babel/blob/4fa749b918810b52a63b312d82e4003e24db0406/tests/messages/test_pofile.py#L441) from the tests containing the `str` type contents

```
            Pour toute question, veuillez communiquer avec Fulano  à nadie@blah.com
```

is run through `pofile.read_po()`, the `à` in the line becomes (`repr(invalid_po)` reveals it`):

```
Pour toute question, veuillez communiquer avec Fulano  \\xc3\\xa0 nadie@blah.com\\n
```

and that cannot be `print()`ed when `sys.stdout.encoding` is `None`.

---

The issue can be reproduced on Ubuntu 18.04 by running `python setup.py test | cat`, where the `cat` makes sure that there is no TTY.

(I used Babel commit `4fa749b91`.)

So it's a Babel ~test runner~ `pofile.py` bug.
