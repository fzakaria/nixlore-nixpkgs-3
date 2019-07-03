From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-music-scripts: fix build
Date: Wed, 03 Jul 2019 05:01:41 +0000
Message-ID: <64221.c507938910@nixpkgs.nixlore.dev>
In-Reply-To: <64221@nixpkgs.nixlore.dev>
References: <64221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64221#issuecomment-507938910
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing an issue with the tests passing for `python37Packages.loguru` locally.

Test failures
```
=================================== FAILURES ===================================
__________________ test_time_rotation_reopening_native[False] __________________

tmpdir_local = PosixPath('tmpxkipvoap'), delay = False

    @pytest.mark.parametrize("delay", [False, True])
    def test_time_rotation_reopening_native(tmpdir_local, delay):
        filepath = str(tmpdir_local / "test.log")
        i = logger.add(filepath, format="{message}", delay=delay, rotation="1 s")
        logger.info("1")
        time.sleep(0.75)
        logger.info("2")
        logger.remove(i)
        i = logger.add(filepath, format="{message}", delay=delay, rotation="1 s")
        logger.info("3")

        assert len(list(tmpdir_local.iterdir())) == 1
        assert (tmpdir_local / "test.log").read_text() == "1\n2\n3\n"

        time.sleep(0.5)
        logger.info("4")

>       assert len(list(tmpdir_local.iterdir())) == 2
E       AssertionError: assert 1 == 2
E        +  where 1 = len([PosixPath('tmpxkipvoap/test.log')])
E        +    where [PosixPath('tmpxkipvoap/test.log')] = list(<generator object Path.iterdir at 0x7ffff520e318>)
E        +      where <generator object Path.iterdir at 0x7ffff520e318> = <bound method Path.iterdir of PosixPath('tmpxkipvoap')>()
E        +        where <bound method Path.iterdir of PosixPath('tmpxkipvoap')> = PosixPath('tmpxkipvoap').iterdir

tests/test_filesink_rotation.py:281: AssertionError
__________________ test_time_rotation_reopening_native[True] ___________________

tmpdir_local = PosixPath('tmpc0qhz2we'), delay = True

    @pytest.mark.parametrize("delay", [False, True])
    def test_time_rotation_reopening_native(tmpdir_local, delay):
        filepath = str(tmpdir_local / "test.log")
        i = logger.add(filepath, format="{message}", delay=delay, rotation="1 s")
        logger.info("1")
        time.sleep(0.75)
        logger.info("2")
        logger.remove(i)
        i = logger.add(filepath, format="{message}", delay=delay, rotation="1 s")
        logger.info("3")

        assert len(list(tmpdir_local.iterdir())) == 1
        assert (tmpdir_local / "test.log").read_text() == "1\n2\n3\n"

        time.sleep(0.5)
        logger.info("4")

>       assert len(list(tmpdir_local.iterdir())) == 2
E       AssertionError: assert 1 == 2
E        +  where 1 = len([PosixPath('tmpc0qhz2we/test.log')])
E        +    where [PosixPath('tmpc0qhz2we/test.log')] = list(<generator object Path.iterdir at 0x7ffff5ceab10>)
E        +      where <generator object Path.iterdir at 0x7ffff5ceab10> = <bound method Path.iterdir of PosixPath('tmpc0qhz2we')>()
E        +        where <bound method Path.iterdir of PosixPath('tmpc0qhz2we')> = PosixPath('tmpc0qhz2we').iterdir

tests/test_filesink_rotation.py:281: AssertionError
```
