From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.7 pycurl build failing in latest unstable
Date: Mon, 15 Jun 2020 13:12:10 +0000
Message-ID: <77304.c644126116@nixpkgs.nixlore.dev>
In-Reply-To: <77304@nixpkgs.nixlore.dev>
References: <77304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77304#issuecomment-644126116
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And another one `multi_timer_test.py`:
```
=================================== FAILURES ===================================
_______________________ MultiSocketTest.test_multi_timer _______________________

self = <tests.multi_timer_test.MultiSocketTest testMethod=test_multi_timer>

    def test_multi_timer(self):
        urls = [
            'http://%s:8380/success' % localhost,
            'http://%s:8381/success' % localhost,
            'http://%s:8382/success' % localhost,
        ]
    
        timers = []
    
        # timer callback
        def timer(msecs):
            #print('Timer callback msecs:', msecs)
            timers.append(msecs)
    
        # init
        m = pycurl.CurlMulti()
        m.setopt(pycurl.M_TIMERFUNCTION, timer)
        m.handles = []
        for url in urls:
            c = util.DefaultCurl()
            # save info in standard Python attributes
            c.url = url
            c.body = util.BytesIO()
            c.http_code = -1
            m.handles.append(c)
            # pycurl API calls
            c.setopt(c.URL, c.url)
            c.setopt(c.WRITEFUNCTION, c.body.write)
            m.add_handle(c)
    
        # get data
        num_handles = len(m.handles)
        while num_handles:
            while 1:
                ret, num_handles = m.perform()
                if ret != pycurl.E_CALL_MULTI_PERFORM:
                    break
                # currently no more I/O is pending, could do something in the meantime
                # (display a progress bar, etc.)
                m.select(1.0)
    
        for c in m.handles:
            # save info in standard Python attributes
            c.http_code = c.getinfo(c.HTTP_CODE)
    
        # print result
        for c in m.handles:
            self.assertEqual('success', c.body.getvalue().decode())
            self.assertEqual(200, c.http_code)
    
        assert len(timers) > 0
        # libcurl 7.23.0 produces a 0 timer
>       assert timers[0] >= 0
E       AssertionError: assert -1 >= 0

tests/multi_timer_test.py:79: AssertionError
```
PR: #90481
