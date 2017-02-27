From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Align attrname with pkgname of some packages
Date: Mon, 27 Feb 2017 07:32:36 +0000
Message-ID: <23232.c282647459@nixpkgs.nixlore.dev>
In-Reply-To: <23232@nixpkgs.nixlore.dev>
References: <23232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23232#issuecomment-282647459
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, something's up with nox-review:

```
$ time nox-review wip --against origin/master && nix-check-before-push.sh
==> We're in a git repo, trying to fetch it
fatal: reference is not a tree: 1ba97d6ee9795b8c9c6ff25b0baaf988be561781 
Traceback (most recent call last):
...
  File "/nix/store/ma8wg1h8wd4z7aszq9vral9gvfc2y70a-python3-3.5.3/lib/python3.5/subprocess.py", line 271, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['git', 'checkout', '--quiet', '1ba97d6ee9795b8c9c6ff25b0baaf988be561781']' returned non-zero exit status 128
```
