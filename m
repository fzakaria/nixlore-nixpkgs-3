From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sh: disable two more tests
Date: Thu, 31 Dec 2026 00:03:34 +0000
Message-ID: <609597.c8238778718@nixpkgs.nixlore.dev>
In-Reply-To: <609597@nixpkgs.nixlore.dev>
References: <609597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609597#issuecomment-8238778718
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how these tests are intended to work.

Logs for `-j1` builds on rather powerful (LibreOffice rebuild within 1.5h) idle systems with different CPU vendors, just in case:

https://michaelraskin.top/~raskin//tmp/upload//20261231-005127/DTBCXLWHMQVYDI6/py3.14-sh-amd64.log.txt
https://michaelraskin.top/~raskin//tmp/upload//20261231-005132/9OY5EZ20LJJ0S9S/py3.14-sh-intel64.log.txt

Post-`ansifilter`:

https://michaelraskin.top/~raskin//tmp/upload//20261231-005347/FEXYOXINLD0BEFL/py3.14-sh-amd64.log.clean.txt
https://michaelraskin.top/~raskin//tmp/upload//20261231-005353/AOX9ODZ7ZZKJWLX/py3.14-sh-intel64.log.clean.txt

Just the warnings about the relevant tests, as far as I can tell:

https://michaelraskin.top/~raskin//tmp/upload//20261231-005938/J14ILOY2GB8UHIH/py3.14-sh-warnings.txt

Error summary with locations in the end of the run (sorry, `` kills code-formatting, GitHub is GitHub):
```
=================================== FAILURES ===================================
_________________ FunctionalTests.test_bad_sig_raise_exception _________________

self = <tests.sh_test.FunctionalTests testMethod=test_bad_sig_raise_exception>

        def test_bad_sig_raise_exception(self):
            # test all bad signal are correctly raised
            py = create_tmp_test(
                """
    import time
    import sys
    
    time.sleep(2)
    sys.exit(1)
    """
            )
            for sig in SIGNALS_THAT_SHOULD_THROW_EXCEPTION:
                if sig == signal.SIGPIPE:
                    continue
                sig_exception_name = f"SignalException_{sig}"
                sig_exception = getattr(sh, sig_exception_name)
                try:
                    p = python_bg(py.name)
                    time.sleep(0.5)
                    p.signal(sig)
>                   p.wait()

tests/sh_test.py:3371: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/pvgrgnwrr31dwfmvbfxwx7qw265r3rf9-python3.14-sh-2.4.0/lib/python3.14/site-packages/sh/__init__.py:793: in wait
    self.handle_command_exit_code(exit_code)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = , code = 1

    def handle_command_exit_code(self, code):
        """here we determine if we had an exception, or an error code that we
        weren't expecting to see.  if we did, we create and raise an exception
        """
        ca = self.call_args
        exc_class = get_exc_exit_code_would_raise(code, ca["ok_code"], ca["piped"])
        if exc_class:
            exc = exc_class(
                self.ran, self.process.stdout, self.process.stderr, ca["truncate_exc"]
            )
>           raise exc
E           sh.ErrorReturnCode_1: 
E           
E             RAN: /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 /build/tmp31o8ehxg
E           
E             STDOUT:
E           
E           
E             STDERR:

/nix/store/pvgrgnwrr31dwfmvbfxwx7qw265r3rf9-python3.14-sh-2.4.0/lib/python3.14/site-packages/sh/__init__.py:820: ErrorReturnCode_1
____________ FunctionalTests.test_ok_code_ignores_bad_sig_exception ____________

self = <tests.sh_test.FunctionalTests testMethod=test_ok_code_ignores_bad_sig_exception>

        def test_ok_code_ignores_bad_sig_exception(self):
            # Test if I have [-sig] in _ok_code, the exception won't be raised
            py = create_tmp_test(
                """
    import time
    import sys
    
    time.sleep(2)
    sys.exit(1)
    """
            )
            for sig in SIGNALS_THAT_SHOULD_THROW_EXCEPTION:
                if sig == signal.SIGPIPE:
                    continue
                sig_exception_name = f"SignalException_{sig}"
                sig_exception = getattr(sh, sig_exception_name)
                python_bg_no_sig_exception = python_bg.bake(_ok_code=[-sig])
                try:
                    p = python_bg_no_sig_exception(py.name)
                    time.sleep(0.5)
                    p.signal(sig)
>                   p.wait()

tests/sh_test.py:3398: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/pvgrgnwrr31dwfmvbfxwx7qw265r3rf9-python3.14-sh-2.4.0/lib/python3.14/site-packages/sh/__init__.py:793: in wait
    self.handle_command_exit_code(exit_code)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = , code = 1

    def handle_command_exit_code(self, code):
        """here we determine if we had an exception, or an error code that we
        weren't expecting to see.  if we did, we create and raise an exception
        """
        ca = self.call_args
        exc_class = get_exc_exit_code_would_raise(code, ca["ok_code"], ca["piped"])
        if exc_class:
            exc = exc_class(
                self.ran, self.process.stdout, self.process.stderr, ca["truncate_exc"]
            )
>           raise exc
E           sh.ErrorReturnCode_1: 
E           
E             RAN: /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 /build/tmp99_sv5so
E           
E             STDOUT:
E           
E           
E             STDERR:

/nix/store/pvgrgnwrr31dwfmvbfxwx7qw265r3rf9-python3.14-sh-2.4.0/lib/python3.14/site-packages/sh/__init__.py:820: ErrorReturnCode_1
```
