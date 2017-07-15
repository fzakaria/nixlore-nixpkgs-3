From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashSnippets: init at 1.12.0
Date: Sat, 15 Jul 2017 20:38:17 +0000
Message-ID: <27408.c315561084@nixpkgs.nixlore.dev>
In-Reply-To: <27408@nixpkgs.nixlore.dev>
References: <27408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27408#issuecomment-315561084
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that doesn't work yet with this package are the man pages, they do end up in their separate output, but I think it messed up the structure at some point (I think `man1` is supposed to be a folder):

```
$ tree /nix/store/wmcrqnbynxrnynplj9j25ri2hafhwh2l-bashSnippets-1.12.0-man
/nix/store/w
mcrqnbynxrnynplj9j25ri2hafhwh2l-bashSnippets-1.12.0-man
└── share
    └── man
        └── man1.gz

2 directories, 1 file
```

I'm not sure how man pages work exactly, [this is the man page file for Bash-Snippets](https://github.com/alexanderepstein/Bash-Snippets/blob/v1.12.0/bash-snippets.1) (it contains all commands) and [here is the install process](https://github.com/alexanderepstein/Bash-Snippets/blob/v1.12.0/install.sh#L44) for it (note that I patched `/usr/local` to `$out`).
