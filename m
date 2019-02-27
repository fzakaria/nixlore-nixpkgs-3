From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ulauncher
Date: Wed, 27 Feb 2019 07:36:12 +0000
Message-ID: <51049.c467755864@nixpkgs.nixlore.dev>
In-Reply-To: <51049@nixpkgs.nixlore.dev>
References: <51049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51049#issuecomment-467755864
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to implement this in Nix, but we can get past the `No module named ulauncher.main` error by setting the `PYTHONPATH` environment variable to the generated site-packages folder ([as done in bin/ulauncher](https://github.com/Ulauncher/Ulauncher/blob/a9c5e53f041eee40dc924bc2ebe500189c54f0ee/bin/ulauncher#L20-L25)).

In other words:
```
$ export out=/nix/store/16k13ils9hd2z10q98vz1jzirhqs7pyy-ulauncher-4.3.1.r4
$ PYTHONPATH=$out/lib/python2.7/site-packages/ $out/bin/ulauncher
Traceback (most recent call last):
  File "/nix/store/16k13ils9hd2z10q98vz1jzirhqs7pyy-ulauncher-4.3.1.r4/bin/ulauncher", line 27, in <module>
    from ulauncher.main import main
  File "/nix/store/16k13ils9hd2z10q98vz1jzirhqs7pyy-ulauncher-4.3.1.r4/lib/python2.7/site-packages/ulauncher/main.py", line 9, in <module>
    import gi
ImportError: No module named gi
```
We still get an error but I think this is a step forward?
