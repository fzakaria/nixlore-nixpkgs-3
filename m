From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive's context program hangs on scanning of `/nix/store` dir
Date: Thu, 14 Apr 2016 02:45:53 +0000
Message-ID: <14463.c209731650@nixpkgs.nixlore.dev>
In-Reply-To: <14463@nixpkgs.nixlore.dev>
References: <14463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14463#issuecomment-209731650
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @abbradar, thanks for the ref. I cherry picked your latest d0ac2b62c218feab530bba319770cc0e8b291392 and now I get a different error:

```
$ context --help
mtxrun          | unknown script 'context.lua' or 'mtx-context.lua' 
```

I assume that is a consequence of what was meant by [`TODO: perhaps do lua actions?`](https://github.com/ckauhaus/nixpkgs/commit/d0ac2b62c218feab530bba319770cc0e8b291392#diff-a83eecc89dcdbcb183fd79ea420fef55R66).

Could it be that `./share/texmf/web2c/texmfcnf.lua` need to be patched in the same way
that `./share/texmf/web2c/texmf.cnf` was?
