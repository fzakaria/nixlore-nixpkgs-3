From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If you call wrapProgram twice on the same program, it breaks
Date: Thu, 10 Dec 2015 13:36:31 +0000
Message-ID: <11586.c163619918@nixpkgs.nixlore.dev>
In-Reply-To: <11586@nixpkgs.nixlore.dev>
References: <11586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11586#issuecomment-163619918
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it works under Linux. https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L105:

```
wrapProgram() {
   local prog="$1"
   local hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
   mv $prog $hidden
   makeWrapper $hidden $prog --argv0 '"$0"' "$@"
}
```

So the `mv` overwrites the wrapped program. Probably we should fail instead. (Use something like `mv -nT $prog $hidden && [ ! -f $prog ]`). (Or have I overlooked something?)
