From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No man page for ed, the standard text editor
Date: Wed, 29 Nov 2017 00:06:23 +0000
Message-ID: <32150.c347707024@nixpkgs.nixlore.dev>
In-Reply-To: <32150@nixpkgs.nixlore.dev>
References: <32150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32150#issuecomment-347707024
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like an issue in how ed installs things:

```
$ tree /nix/store/ann881y0l5f72fim46mnzc13yy4xf6p2-ed-1.14.2/
/nix/store/ann881y0l5f72fim46mnzc13yy4xf6p2-ed-1.14.2/
├── bin
│   ├── ed
│   └── red
└── nix
    └── store
        └── ann881y0l5f72fim46mnzc13yy4xf6p2-ed-1.14.2
            └── share
                ├── info
                │   └── ed.info
                └── man
                    └── man1
                        ├── ed.1
                        └── red.1 -> ed.1

8 directories, 5 files
```
