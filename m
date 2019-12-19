From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: "Sign in with google" causes browser to open, without any link
Date: Thu, 19 Dec 2019 14:07:38 +0000
Message-ID: <75903.c567503573@nixpkgs.nixlore.dev>
In-Reply-To: <75903@nixpkgs.nixlore.dev>
References: <75903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75903#issuecomment-567503573
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan indeed, confirmed that wtih `strace`:
```
[pid 28151] execve("./zopen", ["./zopen", "https://www.facebook.com/v3.2/di"...], 0x7ffc464a4338 /* 77 vars */ <unfinished ...>
```
so zoom must be executed while sitting in `$out/share/zoom-us` directory. Now we have to find out how to pass this to `wrapProgram`....
