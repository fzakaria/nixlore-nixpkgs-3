From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg build fails on mac os x
Date: Fri, 07 Jun 2019 15:05:52 +0000
Message-ID: <60313.c499921195@nixpkgs.nixlore.dev>
In-Reply-To: <60313@nixpkgs.nixlore.dev>
References: <60313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60313#issuecomment-499921195
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is caused by a of unix socket path length limit (which is just 104 on darwin). A workaround that works for me is to build it with a different TMPDIR:
```
TMPDIR=/tmp nix-build . -A gpgme
```
