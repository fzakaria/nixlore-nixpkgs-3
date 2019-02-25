From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ignore: init at v0.2.0
Date: Mon, 25 Feb 2019 15:28:56 +0000
Message-ID: <56248.c467054537@nixpkgs.nixlore.dev>
In-Reply-To: <56248@nixpkgs.nixlore.dev>
References: <56248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56248#issuecomment-467054537
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure is a weird ssh handshake issue: 
```
error: failed to sync
Caused by:
  failed to load pkg lockfile
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  [16/-1] unexpected return value from ssl handshake -9808
```
I've seen this with other rust packages recently, may be a transient issue or some github rate limit. 

Anyway, @sondr3 if  you can build it on a Mac I think we can ignore this.
