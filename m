From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flexget: 2.17.20 -> 2.20.17
Date: Mon, 01 Apr 2019 15:33:23 +0000
Message-ID: <58690.c478628958@nixpkgs.nixlore.dev>
In-Reply-To: <58690@nixpkgs.nixlore.dev>
References: <58690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58690#issuecomment-478628958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks a test of `python2.pkgs.cherrypy`. I have no idea why.
```
=================================== FAILURES ===================================
__________________________ BusMethodTests.test_block ___________________________

self = <cherrypy.test.test_bus.BusMethodTests testMethod=test_block>

    def test_block(self):
        b = wspbus.Bus()
        self.log(b)

        def f():
            time.sleep(0.2)
            b.exit()

        def g():
            time.sleep(0.4)
        threading.Thread(target=f).start()
        threading.Thread(target=g).start()
        threads = [t for t in threading.enumerate() if not t.daemon]
        self.assertEqual(len(threads), 3)

        b.block()

        # The block method MUST wait for the EXITING state.
        self.assertEqual(b.state, b.states.EXITING)
        # The block method MUST wait for ALL non-main, non-daemon threads to
        # finish.
        threads = [t for t in threading.enumerate() if not t.daemon]
        self.assertEqual(len(threads), 1)
        # The last message will mention an indeterminable thread name; ignore
        # it
        self.assertEqual(self._log_entries[:-1],
                         ['Bus STOPPING', 'Bus STOPPED',
                          'Bus EXITING', 'Bus EXITED',
>                         'Waiting for child threads to terminate...'])
E       AssertionError: Lists differ: ['Bus STOPPING', 'Bus STOPPED'... != ['Bus STOPPING', 'Bus STOPPED'...
E
E       First differing element 3:
E       'Waiting for child threads to terminate...'
E       'Bus EXITED'
E
E       First list contains 1 additional elements.
E       First extra element 5:
E       'Bus EXITED'
E
E         ['Bus STOPPING',
E          'Bus STOPPED',
E          'Bus EXITING',
E       +  'Bus EXITED',
E       -  'Waiting for child threads to terminate...',
E       ?                                             ^
E
E       +  'Waiting for child threads to terminate...']
E       ?                                             ^
E
E       -  'Waiting for thread Thread-23.',
E       -  'Bus EXITED']

cherrypy/test/test_bus.py:223: AssertionError
```
