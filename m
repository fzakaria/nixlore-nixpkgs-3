From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandas: Update to 0.16.1
Date: Thu, 11 Jun 2015 16:08:53 +0000
Message-ID: <8288.c111187521@nixpkgs.nixlore.dev>
In-Reply-To: <8288@nixpkgs.nixlore.dev>
References: <8288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8288#issuecomment-111187521
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is 

```
test_file_like (pandas.io.tests.test_html.TestReadHtml) ... ERROR

======================================================================
ERROR: test_file_like (pandas.io.tests.test_html.TestReadHtml)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.3-pandas-0.16.1.drv-0/pandas-0.16.1/pandas/io/tests/test_html.py", line 284, in test_file_like
    df1 = self.read_html(f, '.*Water.*')
  File "/tmp/nix-build-python3.3-pandas-0.16.1.drv-0/pandas-0.16.1/pandas/io/tests/test_html.py", line 92, in read_html
    return read_html(*args, **kwargs)
  File "/tmp/nix-build-python3.3-pandas-0.16.1.drv-0/pandas-0.16.1/pandas/io/html.py", line 865, in read_html
    parse_dates, tupleize_cols, thousands, attrs, encoding)
  File "/tmp/nix-build-python3.3-pandas-0.16.1.drv-0/pandas-0.16.1/pandas/io/html.py", line 728, in _parse
    raise_with_traceback(retained)
  File "/tmp/nix-build-python3.3-pandas-0.16.1.drv-0/pandas-0.16.1/pandas/compat/__init__.py", line 707, in raise_with_traceback
    raise exc.with_traceback(traceback)
UnicodeDecodeError: 'ascii' codec can't decode byte 0xc2 in position 21552: ordinal not in range(128)
```
