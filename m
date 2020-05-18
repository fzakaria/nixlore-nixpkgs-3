From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: build all official schemes on Hydra
Date: Mon, 18 May 2020 17:33:45 +0000
Message-ID: <88047.c630331533@nixpkgs.nixlore.dev>
In-Reply-To: <88047@nixpkgs.nixlore.dev>
References: <88047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88047#issuecomment-630331533
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a following test:
```
# nix-store --export /nix/store/2kya8vhwj6bq8ydk6afy7ap50rknxbrk-texlive-combined-full-2019 > test.nar
# du -hs test.nar 
252M    test.nar
# gzip test.nar
# du -hs test.nar.gz 
81M     test.nar.gz
```
Seems reasonable to me. I believe, we already put into the cache rest of ~3 Gb fixed-output dependencies of `texlive.combined.scheme-full`.
