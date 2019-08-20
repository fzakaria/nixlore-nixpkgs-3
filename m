From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.loguru: 0.3.1 -> 0.3.2
Date: Tue, 20 Aug 2019 18:43:44 +0000
Message-ID: <67066.c523145247@nixpkgs.nixlore.dev>
In-Reply-To: <67066@nixpkgs.nixlore.dev>
References: <67066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67066#issuecomment-523145247
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin.

```
=================================== FAILURES ===================================
_________________________ test_rotation_and_retention __________________________
tmpdir = local('/private/tmp/nix-build-python3.7-loguru-0.3.2.drv-0/pytest-of-nixbld1/pytest-0/test_rotation_and_retention0')
    def test_rotation_and_retention(tmpdir):
        filepath = str(tmpdir.join("file.log"))
        logger.add(filepath, rotation=30, retention=2, delay=True, format="{message}")
        for i in range(1, 10):
            time.sleep(0.02)
            logger.info(str(i) * 20)
        files = sorted(tmpdir.listdir())
>       assert len(files) == 3
E       AssertionError: assert 2 == 3
E        +  where 2 = len([local('/private/tmp/nix-build-python3.7-loguru-0.3.2.drv-0/pytest-of-nixbld1/pytest-0/test_rotation_and_retention0/fi.../private/tmp/nix-build-python3.7-loguru-0.3.2.drv-0/pytest-of-nixbld1/pytest-0/test_rotation_and_retention0/file.log')])
tests/test_filesink_delay.py:89: AssertionError
____________________ test_rotation_and_retention_timed_file ____________________
tmpdir = local('/private/tmp/nix-build-python3.7-loguru-0.3.2.drv-0/pytest-of-nixbld1/pytest-0/test_rotation_and_retention_ti0')
    def test_rotation_and_retention_timed_file(tmpdir):
        filepath = str(tmpdir.join("file.{time}.log"))
        logger.add(filepath, rotation=30, retention=2, delay=True, format="{message}")
        for i in range(1, 10):
            time.sleep(0.02)
            logger.info(str(i) * 20)
        files = sorted(tmpdir.listdir())
        assert len(files) == 3
        assert all(re.match(r"file\.[0-9-_]+\.log", f.basename) for f in files)
>       assert files[0].read() == "7" * 20 + "\n"
E       AssertionError: assert '11111111111111111111\n' == '77777777777777777777\n'
E         - 11111111111111111111
E         + 77777777777777777777
tests/test_filesink_delay.py:108: AssertionError
============= 2 failed, 941 passed, 10 deselected in 23.41 seconds =============```
