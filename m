From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update LLVM default 4 -> 5
Date: Sun, 14 Jan 2018 22:22:52 +0000
Message-ID: <33374.c357547624@nixpkgs.nixlore.dev>
In-Reply-To: <33374@nixpkgs.nixlore.dev>
References: <33374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33374#issuecomment-357547624
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python is the key:

```
$ nix why-depends /nix/store/j3r092ykx9ywnjd8x4m2zkiz014zb2fp-llvm-5.0.1 /nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14 --all
/nix/store/j3r092ykx9ywnjd8x4m2zkiz014zb2fp-llvm-5.0.1
╚═══share/opt-viewer/opt-diff.py: …#!/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin/python2.7..fr…
    share/opt-viewer/opt-stats.py: …#!/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin/python2.7..fr…
    share/opt-viewer/opt-viewer.py: …#!/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin/python2.7..fr…
    share/opt-viewer/optrecord.py: …#!/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin/python2.7..fr…
    => /nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14
```

I'll submit a PR fixing this once I finish compiling and testing it :).
