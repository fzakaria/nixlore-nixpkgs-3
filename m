From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl test multi_memory_mgmt_test.py fails on 19.09 upgrade
Date: Sun, 27 Oct 2019 15:36:55 +0000
Message-ID: <71975.c546705858@nixpkgs.nixlore.dev>
In-Reply-To: <71975@nixpkgs.nixlore.dev>
References: <71975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71975#issuecomment-546705858
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a similar issue on one of my machines, with multiple tests failing, blocking the upgrade from 19.03 to 19.09.
```
=================================== FAILURES ===================================
_________________ MemoryMgmtTest.test_ioctlfunction_collection _________________

self = <tests.memory_mgmt_test.MemoryMgmtTest testMethod=test_ioctlfunction_collection>

    def test_ioctlfunction_collection(self):
>       self.check_callback(pycurl.IOCTLFUNCTION)

tests/memory_mgmt_test.py:259:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/util.py:192: in decorated
    return fn(*args, **kwargs)
tests/memory_mgmt_test.py:285: in check_callback
    self.assertTrue(new_object_count in (object_count, object_count-1))
E   AssertionError: False is not true
______________ MemoryMgmtTest.test_opensocketfunction_collection _______________

self = <tests.memory_mgmt_test.MemoryMgmtTest testMethod=test_opensocketfunction_collection>

    def test_opensocketfunction_collection(self):
>       self.check_callback(pycurl.OPENSOCKETFUNCTION)

tests/memory_mgmt_test.py:262:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/util.py:192: in decorated
    return fn(*args, **kwargs)
tests/memory_mgmt_test.py:285: in check_callback
    self.assertTrue(new_object_count in (object_count, object_count-1))
E   AssertionError: False is not true
_______________ MemoryMgmtTest.test_progressfunction_collection ________________

self = <tests.memory_mgmt_test.MemoryMgmtTest testMethod=test_progressfunction_collection>

    def test_progressfunction_collection(self):
>       self.check_callback(pycurl.PROGRESSFUNCTION)

tests/memory_mgmt_test.py:249:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/util.py:192: in decorated
    return fn(*args, **kwargs)
tests/memory_mgmt_test.py:285: in check_callback
    self.assertTrue(new_object_count in (object_count, object_count-1))
E   AssertionError: False is not true
```
