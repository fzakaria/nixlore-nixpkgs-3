From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing python2.7-pandas-0.16.2 package
Date: Mon, 26 Oct 2015 20:57:04 +0000
Message-ID: <9207.c151282749@nixpkgs.nixlore.dev>
In-Reply-To: <9207@nixpkgs.nixlore.dev>
References: <9207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9207#issuecomment-151282749
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

```
test_read_clipboard_infer_excel (pandas.io.tests.test_clipboard.TestClipboard) ... sh: pbcopy: command not found
sh: pbpaste: command not found
ERROR
======================================================================
ERROR: test_read_clipboard_infer_excel (pandas.io.tests.test_clipboard.TestClipboard)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.0.drv-0/pandas-0.17.0/pandas/io/tests/test_clipbo
ard.py", line 87, in test_read_clipboard_infer_excel
    df = pd.read_clipboard()
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.0.drv-0/pandas-0.17.0/pandas/io/clipboard.py", li
ne 51, in read_clipboard
    return read_table(StringIO(text), **kwargs)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.0.drv-0/pandas-0.17.0/pandas/io/parsers.py", line
 491, in parser_f
    return _read(filepath_or_buffer, kwds)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.0.drv-0/pandas-0.17.0/pandas/io/parsers.py", line
 268, in _read
    parser = TextFileReader(filepath_or_buffer, **kwds)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.0.drv-0/pandas-0.17.0/pandas/io/parsers.py", line
 583, in __init__
    self._make_engine(self.engine)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.0.drv-0/pandas-0.17.0/pandas/io/parsers.py", line
 724, in _make_engine
    self._engine = CParserWrapper(self.f, **self.options)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.0.drv-0/pandas-0.17.0/pandas/io/parsers.py", line
 1093, in __init__
    self._reader = _parser.TextReader(src, **kwds)
  File "pandas/parser.pyx", line 515, in pandas.parser.TextReader.__cinit__ (pandas/parser.c:5031)
    heuristic = 2**20 // self.table_width
ValueError: No columns to parse from file
``
```
