From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-redis-lock: init at 3.3.1
Date: Sun, 09 Jun 2019 20:39:13 +0000
Message-ID: <62668.c500243323@nixpkgs.nixlore.dev>
In-Reply-To: <62668@nixpkgs.nixlore.dev>
References: <62668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62668#issuecomment-500243323
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was quick... in fact too quick. I had only clicked the relevant buttons by @worldofpeace in preparation of doing some tests on my local machine, but I hadn't gotten the tests to run for the `withDjango = true` case yet.

In particular, I figured out the test-phase needs to be further adapted to read `DJANGO_SETTINGS_MODULE=test_project.settings pytest tests/`

However, that leaves one more broken test (which I haven't managed to debug yet)

```
/nix/store/qd45rwhc9nvqa5q3kkzhrf0v75j2yz9z-python3.7-django-redis-4.10.0/lib/python3.7/site-packages/django_redis/cache.py:32: in _decorator
    return method(self, *args, **kwargs)
/nix/store/qd45rwhc9nvqa5q3kkzhrf0v75j2yz9z-python3.7-django-redis-4.10.0/lib/python3.7/site-packages/django_redis/cache.py:81: in get
    client=client)
/nix/store/qd45rwhc9nvqa5q3kkzhrf0v75j2yz9z-python3.7-django-redis-4.10.0/lib/python3.7/site-packages/django_redis/client/default.py:205: in get
    raise ConnectionInterrupted(connection=client, parent=e)
E   django_redis.exceptions.ConnectionInterrupted: Redis ConnectionError: Error 32 while writing to socket. Broken pipe.

During handling of the above exception, another exception occurred:
tests/test_django_integration.py:28: in test_django_add_or_set_locked
    assert cache.locked_get_or_set("foobar-aosl", creator_42) == 42
/nix/store/cz2sgkfaxqgmv6xz7wq2yk7qyhw88lpm-python3.7-python-redis-lock-3.3.1/lib/python3.7/site-packages/redis_lock/django_cache.py:34: in locked_get_or_set
    val = self.get(key, version=version)
/nix/store/qd45rwhc9nvqa5q3kkzhrf0v75j2yz9z-python3.7-django-redis-4.10.0/lib/python3.7/site-packages/django_redis/cache.py:39: in _decorator
    raise e.parent
/nix/store/qd45rwhc9nvqa5q3kkzhrf0v75j2yz9z-python3.7-django-redis-4.10.0/lib/python3.7/site-packages/django_redis/client/default.py:203: in get
    value = client.get(key)
/nix/store/q922mzmsh9ldgsbp70kfn78wwcxskw1b-python3.7-redis-3.1.0/lib/python3.7/site-packages/redis/client.py:1264: in get
    return self.execute_command('GET', name)
/nix/store/q922mzmsh9ldgsbp70kfn78wwcxskw1b-python3.7-redis-3.1.0/lib/python3.7/site-packages/redis/client.py:774: in execute_command
    connection.send_command(*args)
/nix/store/q922mzmsh9ldgsbp70kfn78wwcxskw1b-python3.7-redis-3.1.0/lib/python3.7/site-packages/redis/connection.py:619: in send_command
    self.send_packed_command(self.pack_command(*args))
/nix/store/q922mzmsh9ldgsbp70kfn78wwcxskw1b-python3.7-redis-3.1.0/lib/python3.7/site-packages/redis/connection.py:612: in send_packed_command
```
