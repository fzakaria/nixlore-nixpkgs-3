From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave cannot read image (imread)
Date: Sat, 12 Sep 2020 15:24:40 +0000
Message-ID: <54929.c691505682@nixpkgs.nixlore.dev>
In-Reply-To: <54929@nixpkgs.nixlore.dev>
References: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929#issuecomment-691505682
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So @pca006132 did you test overriding `graphicsmagick` for `octave`?

```nix
    (octaveFull.override {
      graphicsmagick = (graphicsmagick.override {
        quantumdepth = 32;
      });
    })
```
I did this in my package list and fixed the problem.
