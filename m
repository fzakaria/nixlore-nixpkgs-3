From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reportpython3.7-cherrypy-18.3.0 build failure
Date: Sat, 11 Apr 2020 10:00:27 +0000
Message-ID: <84897.c612383018@nixpkgs.nixlore.dev>
In-Reply-To: <84897@nixpkgs.nixlore.dev>
References: <84897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84897#issuecomment-612383018
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this too. One of the tests (`ToolTests::testCombinedTools`) is failing. I found [a mention](https://github.com/cherrypy/cherrypy/pull/1668#issuecomment-397970893) of the test being flaky upstream. Didn't manage to identify the cause yet.

I don't quite understand the nature of the failing test so I'll ask upstream.
For now we could try disabling the failing test.

Also a slightly more helpful error log below:
```
(... extra lines omitted ...)
cherrypy/test/test_tools.py::ToolTests::testCombinedTools FAILED         [ 86%]
(... extra lines omitted ...)
_________________________ ToolTests.testCombinedTools __________________________

self = <cherrypy.test.test_tools.ToolTests testMethod=testCombinedTools>

    def testCombinedTools(self):
        expectedResult = (ntou('Hello,world') +
                          europoundUnicode).encode('utf-8')
        zbuf = io.BytesIO()
        zfile = gzip.GzipFile(mode='wb', fileobj=zbuf, compresslevel=9)
        zfile.write(expectedResult)
        zfile.close()
    
        self.getPage('/euro',
                     headers=[
                         ('Accept-Encoding', 'gzip'),
                         ('Accept-Charset', 'ISO-8859-1,utf-8;q=0.7,*;q=0.7')])
        self.assertInBody(zbuf.getvalue()[:3])
    
        zbuf = io.BytesIO()
        zfile = gzip.GzipFile(mode='wb', fileobj=zbuf, compresslevel=6)
        zfile.write(expectedResult)
        zfile.close()
    
        self.getPage('/decorated_euro', headers=[('Accept-Encoding', 'gzip')])
        self.assertInBody(zbuf.getvalue()[:3])
    
        # This returns a different value because gzip's priority was
        # lowered in conf, allowing the rotator to run after gzip.
        # Of course, we don't want breakage in production apps,
        # but it proves the priority was changed.
        self.getPage('/decorated_euro/subpath',
                     headers=[('Accept-Encoding', 'gzip')])
>       self.assertInBody(bytes([(x + 3) % 256 for x in zbuf.getvalue()]))

expectedResult = b'Hello,world\xc2\x80\xc2\xa3'
self       = <cherrypy.test.test_tools.ToolTests testMethod=testCombinedTools>
zbuf       = <_io.BytesIO object at 0x7ffff48ce830>
zfile      = <gzip on 0x7ffff49cc390>

cherrypy/test/test_tools.py:374:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/73vm9wzl2779zggh5yp4yp3pi2bby7fn-python3.7-cheroot-8.2.1/lib/python3.7/site-packages/cheroot/test/webtest.py:401: in assertInBody
    self._handlewebError(msg)
/nix/store/73vm9wzl2779zggh5yp4yp3pi2bby7fn-python3.7-cheroot-8.2.1/lib/python3.7/site-packages/cheroot/test/webtest.py:254: in _handlewebError
    if not self.interactive:
/nix/store/73vm9wzl2779zggh5yp4yp3pi2bby7fn-python3.7-cheroot-8.2.1/lib/python3.7/site-packages/cheroot/test/webtest.py:98: in __get__
    return self.fget(obj)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <cherrypy.test.test_tools.ToolTests testMethod=testCombinedTools>

    @NonDataProperty
    def interactive(self):
        """Determine whether tests are run in interactive mode.
    
        Load interactivity setting from environment, where
        the value can be numeric or a string like true or
        False or 1 or 0.
        """
        env_str = os.environ.get('WEBTEST_INTERACTIVE', 'True')
        is_interactive = bool(json.loads(env_str.lower()))
        if is_interactive:
            warnings.warn(
                'Interactive test failure interceptor support via '
                'WEBTEST_INTERACTIVE environment variable is deprecated.',
>               DeprecationWarning,
            )
E           DeprecationWarning: Interactive test failure interceptor support via WEBTEST_INTERACTIVE environment variable is deprecated.

env_str    = 'True'
is_interactive = True
self       = <cherrypy.test.test_tools.ToolTests testMethod=testCombinedTools>

/nix/store/73vm9wzl2779zggh5yp4yp3pi2bby7fn-python3.7-cheroot-8.2.1/lib/python3.7/site-packages/cheroot/test/webtest.py:244: DeprecationWarning
----------------------------- Captured stdout call -----------------------------

    ERROR: b'"\x8e\x0b\x03~\x97\x94a\x03\x02\xf6K\xd0\xcc\xcc\xda,\xd22\xcdL<\xd7sk4\x03\xe62\x9e\x8e\x12\x03\x03\x03' not in body: b'"\x8e\x0b\x03~\x97\x94a\x05\x02\xf6K\xd0\xcc\xcc\xda,\xd22\xcdL<\xd7sk4\x03\xe62\x9e\x8e\x12\x03\x03\x03'
------------------------------ Captured log call -------------------------------
INFO     cherrypy.access.140737297570000:_cplogging.py:284 127.0.0.1 - - [11/Apr/2020:09:57:15] "GET /euro HTTP/1.1" 200 33 "" ""
INFO     cherrypy.access.140737297570000:_cplogging.py:284 127.0.0.1 - - [11/Apr/2020:09:57:15] "GET /decorated_euro HTTP/1.1" 200 35 "" ""
INFO     cherrypy.access.140737297570000:_cplogging.py:284 127.0.0.1 - - [11/Apr/2020:09:57:15] "GET /decorated_euro/subpath HTTP/1.1" 200 35 "" ""
```
