From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 18:04:30 +0000
Message-ID: <47426.c425188674@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425188674
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick check for this patch. Without patch:
```
# mtxrun --path=nowhere --script context test.tex

mtxrun          | unknown script 'context.lua' or 'mtx-context.lua'
```
With the patch
```
# mtxrun --path=nowhere --script context test.tex
mtxrun          | unable to change to path 'nowhere'

```
