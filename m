From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] thunderbird: pass less non-standard flags
Date: Tue, 14 Aug 2018 17:02:08 +0000
Message-ID: <38943.c412944000@nixpkgs.nixlore.dev>
In-Reply-To: <38943@nixpkgs.nixlore.dev>
References: <38943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38943#issuecomment-412944000
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, also: the test failure looks like this:
```
    make[3]: Entering directory '/build/objdir/comm/mail/test/mozmill'
    rm -rf ../../../../_tests/mozmill/../mozmill-virtualenv && \
    mkdir ../../../../_tests/mozmill/../mozmill-virtualenv && \
    unset MACOSX_DEPLOYMENT_TARGET && \
    /build/objdir/_virtualenv/bin/python ../../../../_tests/mozmill/resources/installmozmill.py ../../../../_tests/mozmill/../mozmill-virtualenv
    Using real prefix '/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15'
    New python executable in /build/objdir/_tests/mozmill-virtualenv/bin/python
    Installing setuptools, pip, wheel...done.
    The directory '/homeless-shelter/.cache/pip/http' or its parent directory is not owned by the current user and the cache has been disabled. Please check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.
    The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned by the current user and caching wheels has been disabled. check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.
    Processing /build/thunderbird-60.0/testing/mozbase/manifestparser
    Processing /build/thunderbird-60.0/testing/mozbase/mozfile
    Processing /build/thunderbird-60.0/testing/mozbase/mozinfo
    Processing /build/thunderbird-60.0/testing/mozbase/mozlog
    Processing /build/thunderbird-60.0/testing/mozbase/mozprofile
    Processing /build/thunderbird-60.0/testing/mozbase/mozcrash
    Processing /build/thunderbird-60.0/testing/mozbase/moznetwork
    Processing /build/thunderbird-60.0/testing/mozbase/mozprocess
    Processing /build/thunderbird-60.0/testing/mozbase/mozdevice
    Processing /build/thunderbird-60.0/testing/mozbase/mozrunner
    Processing /build/thunderbird-60.0/python/mozterm
    Processing ./jsbridge
    Processing ./mozmill
    Collecting six>=1.10.0 (from manifestparser==1.2)
      Retrying (Retry(total=4, connect=None, read=None, redirect=None)) after connection broken by 'NewConnectionError('<pip._vendor.requests.packages.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff14a0950>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
      Retrying (Retry(total=3, connect=None, read=None, redirect=None)) after connection broken by 'NewConnectionError('<pip._vendor.requests.packages.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff14a0ad0>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
      Retrying (Retry(total=2, connect=None, read=None, redirect=None)) after connection broken by 'NewConnectionError('<pip._vendor.requests.packages.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff14a0c50>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
      Retrying (Retry(total=1, connect=None, read=None, redirect=None)) after connection broken by 'NewConnectionError('<pip._vendor.requests.packages.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff14a0dd0>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
      Retrying (Retry(total=0, connect=None, read=None, redirect=None)) after connection broken by 'NewConnectionError('<pip._vendor.requests.packages.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff14a0f50>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
      Could not find a version that satisfies the requirement six>=1.10.0 (from manifestparser==1.2) (from versions: )
    No matching distribution found for six>=1.10.0 (from manifestparser==1.2)
    Python: 2.7.15 (default, Apr 29 2018, 23:18:59)
    [GCC 7.3.0]
    Failure to install packages
    make[3]: *** [Makefile:28: mozmill-virtualenv] Error 1
    make[3]: Leaving directory '/build/objdir/comm/mail/test/mozmill'
```
