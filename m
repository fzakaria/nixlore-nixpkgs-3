From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Fri, 02 Aug 2019 18:33:31 +0000
Message-ID: <65802.c517802731@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517802731
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that was unexpected. I didn't expect anyone to review this, much less discover a failure. Thanks a lot for testing!

I'm close to 100% sure that the issue isn't caused by this PR. I didn't run the whole test suite, but this only touches one doctest and I ran the doctests for the relevant file.

If you have some spare compute capacity, it would help me a lot if you could run further tests. Its most likely that this is either an impurity issue that manifests itself on your machine or a transient error.

- Can you reproduce this when you run the relevant doctests in isolation? This should take a couple of minutes at most to check. You can run the tests in isolation with this command (executed in a checkout of this commit):
```
nix-build -E 'with (import ./. {}); sage.tests.override { files = [ "src/sage/manifolds/point.py" "src/sage/plot/plot3d/implicit_plot3d.py" "src/sage/plot/plot3d/shapes2.py" ];}'
```

- If you cannot reproduce it in isolation, can you reproduce it at all (just rerun the `sage` build one time)

- If you can reproduce it either in isolation or with a full build, does the same issue occur on current master?
