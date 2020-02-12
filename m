From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] subunit: 1.1.0 -> 1.3.0
Date: Wed, 12 Feb 2020 06:33:01 +0000
Message-ID: <78876.r357214890@nixpkgs.nixlore.dev>
In-Reply-To: <78876@nixpkgs.nixlore.dev>
References: <78876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78876#pullrequestreview-357214890
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

the python package needs some love:
```
builder for '/nix/store/gzn71xb2k3iqs8mv6b4i4a0i3a7iy22l-python3.7-subunit-1.3.0.drv' failed with exit code 1; last 10 log lines:
  WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
  WARNING: The directory '/homeless-shelter/.cache/pip/http' or its parent directory is not owned by the current user and the cache has been disabled. Please check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.
  WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff72c6490>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/hypothesis/
  WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff5e9bad0>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/hypothesis/
  WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff5e9bcd0>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/hypothesis/
  WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff5e9be90>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/hypothesis/
  WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff5eab090>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/hypothesis/
  ERROR: Could not find a version that satisfies the requirement hypothesis (from versions: none)
  ERROR: No matching distribution found for hypothesis
```
