From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Mezzanine, a Django CMS
Date: Tue, 16 Dec 2014 12:19:27 +0000
Message-ID: <5341.c67151283@nixpkgs.nixlore.dev>
In-Reply-To: <5341@nixpkgs.nixlore.dev>
References: <5341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5341#issuecomment-67151283
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prikhi Oh, sorry for the lack of details.

The full error message is:

```
======================================================================
ERROR: testCanPostBinaryData (tests.test_core.OAuth1Test)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/h3nxnyrxhqq6crkwxw6p61xbyc6nriz3-python2.7-mock-1.0.1/lib/python2.7/site-packages/mock.py", line 1201, in patched
    return func(*args, **keywargs)
  File "/tmp/nix-build-python2.7-requests-oauthlib-v0.4.1.drv-0/requests-oauthlib-0.4.1/tests/test_core.py", line 99, in testCanPostBinaryData
    auth=oauth)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/api.py", line 94, in post
    return request('post', url, data=data, json=json, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/api.py", line 49, in request
    return session.request(method=method, url=url, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/sessions.py", line 457, in request
    resp = self.send(prep, **send_kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/sessions.py", line 569, in send
    r = adapter.send(request, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/adapters.py", line 407, in send
    raise ConnectionError(err, request=request)
ConnectionError: ('Connection aborted.', gaierror(-2, 'Name or service not known'))

======================================================================
ERROR: test_content_type_override (tests.test_core.OAuth1Test)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/h3nxnyrxhqq6crkwxw6p61xbyc6nriz3-python2.7-mock-1.0.1/lib/python2.7/site-packages/mock.py", line 1201, in patched
    return func(*args, **keywargs)
  File "/tmp/nix-build-python2.7-requests-oauthlib-v0.4.1.drv-0/requests-oauthlib-0.4.1/tests/test_core.py", line 121, in test_content_type_override
    r = requests.post('http://httpbin.org/get', data=data, auth=oauth)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/api.py", line 94, in post
    return request('post', url, data=data, json=json, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/api.py", line 49, in request
    return session.request(method=method, url=url, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/sessions.py", line 457, in request
    resp = self.send(prep, **send_kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/sessions.py", line 569, in send
    r = adapter.send(request, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/adapters.py", line 407, in send
    raise ConnectionError(err, request=request)
ConnectionError: ('Connection aborted.', gaierror(-2, 'Name or service not known'))

======================================================================
ERROR: test_url_is_native_str (tests.test_core.OAuth1Test)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/h3nxnyrxhqq6crkwxw6p61xbyc6nriz3-python2.7-mock-1.0.1/lib/python2.7/site-packages/mock.py", line 1201, in patched
    return func(*args, **keywargs)
  File "/tmp/nix-build-python2.7-requests-oauthlib-v0.4.1.drv-0/requests-oauthlib-0.4.1/tests/test_core.py", line 110, in test_url_is_native_str
    r = requests.get('http://httpbin.org/get', auth=oauth)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/api.py", line 60, in get
    return request('get', url, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/api.py", line 49, in request
    return session.request(method=method, url=url, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/sessions.py", line 457, in request
    resp = self.send(prep, **send_kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/sessions.py", line 569, in send
    r = adapter.send(request, **kwargs)
  File "/nix/store/wvb29209dcqp6s2ccphwssb612a0s130-python2.7-requests-2.4.3/lib/python2.7/site-packages/requests/adapters.py", line 407, in send
    raise ConnectionError(err, request=request)
ConnectionError: ('Connection aborted.', gaierror(-2, 'Name or service not known'))

----------------------------------------------------------------------
Ran 30 tests in 0.063s

FAILED (errors=3)
```

I guess this is linked with me using `build-use-chroot = true` in my nix config. If that's actually the case, we can either patch out those tests or alltogether disable them for this package.
