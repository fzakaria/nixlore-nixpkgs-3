From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unable to compile/link on darwin
Date: Thu, 04 Sep 2014 21:32:19 +0000
Message-ID: <3592.c54548499@nixpkgs.nixlore.dev>
In-Reply-To: <3592@nixpkgs.nixlore.dev>
References: <3592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3592#issuecomment-54548499
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I think I was running my test script with my patch applied. It fails on current master.

```
$ cat hello.c
int main(void) {
  return 33;
}
```

```
#!/bin/sh
export NIX_PATH="nixpkgs=$PWD"
nix-shell -p stdenv --command 'cc hello.c && ./a.out; [ "$?" = 33 ] && { echo "good"; exit 0; } || { echo "bad"; exit 11; }'
```

I'm testing out #3661, but it's taking a while to get a stdenv (but I guess that's good sign because things are compiling).
