From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: Fix "libocsync.so.0 not found" error
Date: Wed, 01 Jun 2016 23:34:40 +0000
Message-ID: <15406.c223155992@nixpkgs.nixlore.dev>
In-Reply-To: <15406@nixpkgs.nixlore.dev>
References: <15406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15406#issuecomment-223155992
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mayeu: please remove the whole code in question and use the:

```
cmakeFlags = [
"-UCMAKE_INSTALL_LIBDIR"
]; 
```

code instead! afterwards we should merge this patch.

@HappyEnte thanks for your research.
