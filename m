From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python dask and distributed has an import error on 18.09-small
Date: Wed, 30 Jan 2019 02:28:56 +0000
Message-ID: <54875.c458787619@nixpkgs.nixlore.dev>
In-Reply-To: <54875@nixpkgs.nixlore.dev>
References: <54875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54875#issuecomment-458787619
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually get an error trying to use that commit.
```
=================================== FAILURES ===================================
________________________________ test_disk_used ________________________________

tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_disk_used0')

    def test_disk_used(tmpdir):
        cachedir = tmpdir.strpath
        # Not write a file that is 1M big in this directory, and check the
        # size. The reason we use such a big file is that it makes us robust
        # to errors due to block allocation.
        a = array.array('i')
        sizeof_i = a.itemsize
        target_size = 1024
        n = int(target_size * 1024 / sizeof_i)
        a = array.array('i', n * (1,))
        with open(os.path.join(cachedir, 'test'), 'wb') as output:
            a.tofile(output)
>       assert disk_used(cachedir) >= target_size
E       AssertionError: assert 1 >= 1024
E        +  where 1 = disk_used('/build/pytest-of-nixbld/pytest-0/test_disk_used0')

joblib/test/test_disk.py:32: AssertionError
============== 1 failed, 1012 passed, 67 skipped in 68.94 seconds ==============
[INFO:MainProcess:MainThread] process shutting down
[DEBUG:MainProcess:MainThread] running all "atexit" finalizers with priority >= 0
[DEBUG:MainProcess:MainThread] Interpreter shutting down. Waking up queue_manager_threads [(<Thread(QueueManagerThread, started daemon 140733570860800)>, <joblib.externals.loky.process_executor._ThreadWakeup object at 0x7fffee44f2b0>)]
[DEBUG:MainProcess:QueueManagerThread] queue management thread shutting down
[DEBUG:MainProcess:QueueManagerThread] closing call_queue
[DEBUG:MainProcess:QueueManagerThread] telling queue thread to quit
[DEBUG:MainProcess:QueueManagerThread] joining processes
[DEBUG:MainProcess:QueueFeederThread] feeder thread got sentinel -- exiting
[DEBUG:MainProcess:QueueManagerThread] queue management thread clean shutdown of worker processes: []
[DEBUG:MainProcess:MainThread] running the remaining "atexit" finalizers
builder for '/nix/store/a39ypwmxhgylxran24zc2an8qmcl003z-python3.6-joblib-0.12.4.drv' failed with exit code 1
cannot build derivation '/nix/store/j8q9p15fl1kf1558mznbypvm0z7r7inr-python3.6-distributed-1.22.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j8q9p15fl1kf1558mznbypvm0z7r7inr-python3.6-distributed-1.22.1.drv' failed
```
@dotlambda
