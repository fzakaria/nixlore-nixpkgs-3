From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package updates for maestral
Date: Thu, 14 May 2020 18:22:14 +0000
Message-ID: <87796.c628808450@nixpkgs.nixlore.dev>
In-Reply-To: <87796@nixpkgs.nixlore.dev>
References: <87796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87796#issuecomment-628808450
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was shuffling things around a bit, but I ran into a problem which already exists using your patch only:
```
$ nix-build /home/frijters/repos/nixpkgs/ -A maestral
/nix/store/fpn6bahmcyzdajyx12isxcb3scya32aj-maestral-1.0.2
$ /home/frijters/repos/nixpkgs/result/bin/maestral start
Starting Maestral...Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'maestral'
```
Have you seen this before? The current 0.6.4 version doesn't give this error for me (although the daemon doesn't work anyway - this is the reason why I wanted to try and upgrade).

It looks like the spawned daemon doesn't have the correct module paths set? If I run it with `--foreground` it works. And if I manually try
```
$ PYTHONPATH=/nix/store/fpn6bahmcyzdajyx12isxcb3scya32aj-maestral-1.0.2/lib/python3.7/site-packages/ /nix/store/fpn6bahmcyzdajyx12isxcb3scya32aj-maestral-1.0.2/bin/maestral start
Starting Maestral...Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/fpn6bahmcyzdajyx12isxcb3scya32aj-maestral-1.0.2/lib/python3.7/site-packages/maestral/daemon.py", line 21, in <module>
    import Pyro5.errors
ModuleNotFoundError: No module named 'Pyro5'
```
it complains about the next missing library.
