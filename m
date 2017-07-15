From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashSnippets: init at 1.12.0
Date: Sat, 15 Jul 2017 20:52:06 +0000
Message-ID: <27408.c315561884@nixpkgs.nixlore.dev>
In-Reply-To: <27408@nixpkgs.nixlore.dev>
References: <27408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27408#issuecomment-315561884
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now wrapping all scripts with a prefixed `PATH` using `makeBinPath` instead.

Creating the folder for man pages before installing doesn't seem to work. The contents of the `man1.gz` are indeed correct. Does it maybe have something to do with all commands being in a single file? Because in other packages there is usually one file per command:

```
$ tree /nix/store/vfxbxngdp2da42nsr430fgpp1h865hgl-curl-7.53.1-man        
/nix/store/vfxbxngdp2da42nsr430fgpp1h865hgl-curl-7.53.1-man
└── share
    └── man
        └── man1
            ├── curl.1.gz
            └── curl-config.1.gz

3 directories, 2 files
```
