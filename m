From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Thu, 29 Nov 2018 11:03:58 +0000
Message-ID: <51221.c442794096@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-442794096
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed with a simple repro:

```python
>>> import os
>>> os.utime('test.a', None)
>>> def test():
...   os.utime('test.a', None)
...   t1 = os.stat('test.a').st_mtime
...   os.system('ranlib test.a')
...   t2 = os.stat('test.a').st_mtime
...   return t2 - t1
... 
>>> [test() for i in range(10)]
[-0.8948380947113037, -0.9246668815612793, -0.9467489719390869, -0.959259033203125, -0.9685111045837402, -0.9778580665588379, -0.9862489700317383, 0.0052928924560546875, -0.003030061721801758, -0.011502981185913086]
```

This is pretty ridiculous...
