From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libiconv-osx is borken on macOS 10.12 Sierra
Date: Fri, 09 Sep 2016 12:47:56 +0000
Message-ID: <18461.c245903046@nixpkgs.nixlore.dev>
In-Reply-To: <18461@nixpkgs.nixlore.dev>
References: <18461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18461#issuecomment-245903046
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extremely weird! Look:

``` text
Load command 4
     cmd LC_SYMTAB
 cmdsize 24
  symoff 0
   nsyms 0
  stroff 4104
 strsize 8
```

As you can see, there are no symbols, therefore, `symoff` is set to zero. I would say, that in this case `symtab` should be `nullptr` and therefore the check you pointed out should not be triggered.

Well, I edited the file and set `symoff` to `4096` (that is, the beginning of `__LINKEDIT`) and, guess what, it worked. 😕
