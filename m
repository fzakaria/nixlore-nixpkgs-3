From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Sat, 07 Sep 2019 11:18:17 +0000
Message-ID: <67788.c529098980@nixpkgs.nixlore.dev>
In-Reply-To: <67788@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#issuecomment-529098980
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the problem seems to be a fairly standard matplotlib/macos one that can be solved with a modification to the `checkPhase`:

```
   checkPhase = ''
     export HOME=$TMPDIR
     mv sfepy sfepy.hidden
     mkdir -p $HOME/.matplotlib
     echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
     ${python.interpreter} run_tests.py -o $TMPDIR/test_outputs --raise
   '';
```

I've added the `-o` option and kept `--raise` to help the next person who breaks these tests - otherwise the exact reason for failure requires a bit of digging.
