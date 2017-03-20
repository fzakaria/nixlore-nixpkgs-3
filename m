From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quote paths in makeWrapper
Date: Mon, 20 Mar 2017 13:08:16 +0000
Message-ID: <23511.c287753714@nixpkgs.nixlore.dev>
In-Reply-To: <23511@nixpkgs.nixlore.dev>
References: <23511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23511#issuecomment-287753714
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, so:

```
foo=(a b c)
wrapProgram --add-flags "${foo[@]}"
```
results in an empty argument list. My best guess is that becase `wrapProgram` is a Bash function, not a program, Bash passes _arrays_ instead of strings and they break inside (because code is obviously not suited to handle arrays).

I made a workaround at https://github.com/abbradar/nixpkgs/commit/4b364130a493b4f9d9d31d489fcf4dc3e8bea735 which fixes this problem but haven't yet pushed it -- maybe some Bash guru knows how to do this more elegantly? (I argue that elegance is a relative concept so it can be applied even to Bash)
