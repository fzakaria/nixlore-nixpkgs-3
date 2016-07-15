From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Fri, 15 Jul 2016 10:35:57 +0000
Message-ID: <16570.c232918816@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-232918816
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou: could you show the output of the following commands?

``` bash
$ cat .git/HEAD 
ref: refs/heads/obadz

$ grep "$(cat .git/HEAD | cut -f 2- -d \  )" .git/packed-refs 
4774831f80f877d70dc18c63762341a7d93ce15d refs/heads/obadz
```
