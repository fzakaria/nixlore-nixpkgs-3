From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Sat, 23 May 2020 19:41:36 +0000
Message-ID: <66366.c633125439@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-633125439
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me in all Python 3.x versions, but fails in Python 2.7:

```console
$ rm -rf ve
$ nix-shell -p 'python27.withPackages (ps: [ps.virtualenv])' --run 'virtualenv ve'
ValueError: source and destination is the same /nix/store/38kz3j1a87cq5y59k5w7k9yk4cqgc5b2-python-2.7.18/lib/python2.7/os.py
```
