From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overrideDerivation: fix meta handling
Date: Tue, 18 Aug 2015 15:38:13 +0000
Message-ID: <9312.c132253074@nixpkgs.nixlore.dev>
In-Reply-To: <9312@nixpkgs.nixlore.dev>
References: <9312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9312#issuecomment-132253074
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using stdenv.mkDerivation is the only way to avoid duplicating its code. And with the various adapters, it is also the only extensible possibility.  If you want to use derivation directly, then write your own stdenv, like so:

```
myStdenv = stdenv // { mkDerivation = args: derivation (args // { stdenv = myStdenv; }); };
```

I have updated the commit to be more concise; I forgot that cross-compiling will use stdenv properly.
