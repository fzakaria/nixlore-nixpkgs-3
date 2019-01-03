From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 11:51:58 +0000
Message-ID: <53261.rc244977247@nixpkgs.nixlore.dev>
In-Reply-To: <53261.rc244908357@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.rc244908357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r244977247
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "603d768c2b56c0238ee0abc9fb54ffb7cfac7573ffc484db3d94e211e9cf5453";
> +  };
> +  name = "ledger-autosync";
> +  propagatedBuildInputs = with python3Packages ;
> +   [ asn1crypto beautifulsoup4 cffi cryptography entrypoints fuzzywuzzy idna jeepney
> +     keyring lxml mock nose ofxclient ofxhome ofxparse pbr pycparser secretstorage six ];
> +
> +  doCheck = false; # Checks require ledger as a python package

>Also do you mean it needs ledger as an importable python module?

Yes. 

> Can you paste the errors from the output?

One of several test cases that try to import ledger as a python module (this error is thrown with `ledger` in the `checkInputs` list:
```
======================================================================
ERROR: test_one_settleDate (tests.test_weird_ofx.TestWeirdOfxLedgerPython)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/ledger-autosync-1.0.0/ledgerautosync/ledgerwrap.py", line 203, in __init__
    import ledger
ModuleNotFoundError: No module named 'ledger'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/ledger-autosync-1.0.0/tests/test_weird_ofx.py", line 90, in setUp
    self.lgr = LedgerPython(os.path.join('fixtures', 'empty.lgr'))
  File "/build/ledger-autosync-1.0.0/ledgerautosync/ledgerwrap.py", line 205, in __init__
    raise Exception("Ledger python interface not found!")
Exception: Ledger python interface not found!
```
