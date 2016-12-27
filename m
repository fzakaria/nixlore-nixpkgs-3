From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: skip failing test on darwin
Date: Tue, 27 Dec 2016 15:51:02 +0000
Message-ID: <21437.c269343410@nixpkgs.nixlore.dev>
In-Reply-To: <21437@nixpkgs.nixlore.dev>
References: <21437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21437#issuecomment-269343410
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with environment variable, don't know why it doesn't work.

Still fails with the same errors:

    ======================================================================
    ERROR: joblib.test.test_parallel.test_dispatch_multiprocessing('multiprocessing',)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/nix/store/0s9anzgiazs1m96jkb057ryd0908plnv-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/case.py", line 197, in runTest
        self.test(*self.arg)
      File "/private/var/folders/9q/drgd_pwx24j9f_nwvj9qmg7c0000gq/T/nix-build-python2.7-joblib-0.10.3.drv-0/joblib-0.10.3/joblib/test/test_parallel.py", line 413, in check_dispatch_multiprocessing
        manager = mp.Manager()
      File "/nix/store/dwvc34ipg2jq2rpmhmdx7ch0xcgp7ad5-python-2.7.13/lib/python2.7/multiprocessing/__init__.py", line 99, in Manager
        m.start()
      File "/nix/store/dwvc34ipg2jq2rpmhmdx7ch0xcgp7ad5-python-2.7.13/lib/python2.7/multiprocessing/managers.py", line 528, in start
        self._address = reader.recv()
    EOFError
