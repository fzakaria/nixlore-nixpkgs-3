From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifskope: 1.1.3 -> 2.0.dev7
Date: Sun, 17 Jun 2018 23:34:08 +0000
Message-ID: <42143.c397913898@nixpkgs.nixlore.dev>
In-Reply-To: <42143@nixpkgs.nixlore.dev>
References: <42143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42143#issuecomment-397913898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42143&attempt_id=80fd7d60-9725-4334-a313-d20ac27ef02f)

Attempted: nifskope

Partial log (click to expand)
```
         got = write(state->fd, strm->next_in, strm->avail_in);
               ^~~~~
               fwrite
lib/zlib/gzwrite.c: In function 'gzclose_w':
lib/zlib/gzwrite.c:573:9: warning: implicit declaration of function 'close'; did you mean 'pclose'? [-Wimplicit-function-declaration]
     if (close(state->fd) == -1)
         ^~~~~
         pclose
builder for '/nix/store/cr27zj02sa96v27158gy69dxym9ri1f2-nifskope-2.0.dev7.drv' failed with exit code 2
error: build of '/nix/store/cr27zj02sa96v27158gy69dxym9ri1f2-nifskope-2.0.dev7.drv' failed
```
