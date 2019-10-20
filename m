From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.4.0 -> 1.4.1
Date: Sun, 20 Oct 2019 17:46:15 +0000
Message-ID: <71360.c544274554@nixpkgs.nixlore.dev>
In-Reply-To: <71360@nixpkgs.nixlore.dev>
References: <71360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71360#issuecomment-544274554
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm failure on macos 10.13:

```
tests.test_visibility.FilterEventsForServerTestCase.test_large_room
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/private/tmp/nix-build-matrix-synapse-1.4.1.drv-0/matrix-synapse-1.4.1/tests/rest/media/v1/test_url_preview.py", line 247, in test_non_ascii_preview_content_type
    self.assertEqual(channel.code, 200)
  File "/nix/store/k66dzav0xyij9wjw01f2996dyhrp5kkn-python3.7-Twisted-18.9.0/lib/python3.7/site-packages/twisted/trial/_synctest.py", line 432, in assertEqual
    super(_Assertions, self).assertEqual(first, second, msg)
  File "/nix/store/gaascisqfmxckzhvs5q1wbx6ycsbk4fi-python3-3.7.4/lib/python3.7/unittest/case.py", line 852, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/gaascisqfmxckzhvs5q1wbx6ycsbk4fi-python3-3.7.4/lib/python3.7/unittest/case.py", line 845, in _baseAssertEqual
    raise self.failureException(msg)
twisted.trial.unittest.FailTest: 500 != 200

tests.rest.media.v1.test_url_preview.URLPreviewTests.test_non_ascii_preview_content_type
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/private/tmp/nix-build-matrix-synapse-1.4.1.drv-0/matrix-synapse-1.4.1/tests/rest/media/v1/test_url_preview.py", line 214, in test_non_ascii_preview_httpequiv
    self.assertEqual(channel.code, 200)
  File "/nix/store/k66dzav0xyij9wjw01f2996dyhrp5kkn-python3.7-Twisted-18.9.0/lib/python3.7/site-packages/twisted/trial/_synctest.py", line 432, in assertEqual
    super(_Assertions, self).assertEqual(first, second, msg)
  File "/nix/store/gaascisqfmxckzhvs5q1wbx6ycsbk4fi-python3-3.7.4/lib/python3.7/unittest/case.py", line 852, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/gaascisqfmxckzhvs5q1wbx6ycsbk4fi-python3-3.7.4/lib/python3.7/unittest/case.py", line 845, in _baseAssertEqual
    raise self.failureException(msg)
twisted.trial.unittest.FailTest: 500 != 200

tests.rest.media.v1.test_url_preview.URLPreviewTests.test_non_ascii_preview_httpequiv
-------------------------------------------------------------------------------
```
