From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging]freeglut: 3.0.0 -> 3.2.1
Date: Wed, 02 Oct 2019 17:25:53 +0000
Message-ID: <70235.c537596701@nixpkgs.nixlore.dev>
In-Reply-To: <70235@nixpkgs.nixlore.dev>
References: <70235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70235#issuecomment-537596701
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I left off the part when I ran `nix-build -A freeglut.dev`

EDIT: Although, it's missing glut.h so i probably ran that on the other PR :( (3.2.0 outputs)

fixed output:
```
[10:29:04] jon@jon-workstation ~/projects/nixpkgs (bump-freeglut)
$ realpath ./result-dev
/nix/store/ng5ybj4dh2ra7xzjd1n86x9g7rnnh7cv-freeglut-3.2.1-dev
[10:29:29] jon@jon-workstation ~/projects/nixpkgs (bump-freeglut)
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
