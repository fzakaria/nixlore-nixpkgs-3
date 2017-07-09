From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pbkbfd: Use getdelim instead of fgets
Date: Sun, 09 Jul 2017 16:37:44 +0000
Message-ID: <27258.c313930697@nixpkgs.nixlore.dev>
In-Reply-To: <27258@nixpkgs.nixlore.dev>
References: <27258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27258#issuecomment-313930697
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Truncation occurs because of `strlen()`, which `getdelim()` solves by reporting the number of bytes it read.  Presumably, the strength of the derived key would be unaffected by truncation, but it seems recovering the key could accidentally become easier.

As long as users never feed strange inputs to the program, there's no problem, but I think it's unfair to discount the potential (whether or not it's worth doing anything about it).
