From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging]freeglut: 3.0.0 -> 3.2.1
Date: Wed, 02 Oct 2019 17:14:51 +0000
Message-ID: <70235.c537592272@nixpkgs.nixlore.dev>
In-Reply-To: <70235@nixpkgs.nixlore.dev>
References: <70235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70235#issuecomment-537592272
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your example I don't see `include/GL/glut.h`, but when running it myself I do see it:

```
$ tree ./result-dev/include/
./result-dev/include/
└── GL
    ├── freeglut_ext.h
    ├── freeglut.h
    ├── freeglut_std.h
    ├── freeglut_ucall.h
    └── glut.h

1 directory, 5 files
```

Perhaps you did the same mistake as I (initially): one must run `nix-build -A freeglut.all` to get all outputs.
