From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: quote variables
Date: Fri, 10 Nov 2017 19:50:29 +0000
Message-ID: <31497.c343569345@nixpkgs.nixlore.dev>
In-Reply-To: <31497@nixpkgs.nixlore.dev>
References: <31497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31497#issuecomment-343569345
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
export NIX_CFLAGS_COMPILE=-isystem /nix/store/3cv0q9g9zyg5alzzz6072rhdmvzhk5yy-cuda-floatn.h/include${NIX_CFLAGS_COMPILE:+ }$NIX_CFLAGS_COMPILE
```

After:

```
export NIX_CFLAGS_COMPILE="-isystem /nix/store/3cv0q9g9zyg5alzzz6072rhdmvzhk5yy-cuda-floatn.h/include${NIX_CFLAGS_COMPILE:+ }$NIX_CFLAGS_COMPILE"
```
