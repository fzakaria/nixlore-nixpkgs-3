From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: 1.5.1 -> 1.7.0
Date: Fri, 03 Jun 2016 14:30:49 +0000
Message-ID: <15958.c223594676@nixpkgs.nixlore.dev>
In-Reply-To: <15958@nixpkgs.nixlore.dev>
References: <15958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15958#issuecomment-223594676
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing currently with 

```
/nix/store/hj7s4cbk9gkmddsjijbi6bqywcplv52f-stdenv/setup: line 69: ./autogen.sh: Permission denied
builder for ‘/nix/store/1pd6wvvaffx2c0mw7y42cw9jcmkxpy8a-rkt-1.7.0.drv’ failed with exit code 1
error: build of ‘/nix/store/1pd6wvvaffx2c0mw7y42cw9jcmkxpy8a-rkt-1.7.0.drv’ failed
The invocation of "nix-build -A rkt /home/travis/.nox/nixpkgs" failed
```

Unclear why there is no permission to run `./autogen.sh`, missing executable flag maybe, but why?
