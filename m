From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify broken
Date: Sat, 24 Nov 2012 18:34:34 +0000
Message-ID: <195.c10682100@nixpkgs.nixlore.dev>
In-Reply-To: <195@nixpkgs.nixlore.dev>
References: <195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195#issuecomment-10682100
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am assuming that `libnss3.so.1d` is loaded by the spotify program instead of the dynamic linker, because this doesn't change the error message.

```
$ LD_PRELOAD=/nix/store/.../lib/libnss3.so.1d spotify
```

Is this correct? Then it would be necessary to replace dlopen by a wrapper function I guess. Is this what you suggested?
