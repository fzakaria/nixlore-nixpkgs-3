From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Packaging cope
Date: Sat, 28 Oct 2017 07:37:29 +0000
Message-ID: <30824.c340156817@nixpkgs.nixlore.dev>
In-Reply-To: <30824@nixpkgs.nixlore.dev>
References: <30824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30824#issuecomment-340156817
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with the Perl tooling, but maybe you have to set 
```
PERL5LIB = with perlPackages; stdenv.lib.makePerlPath [EnvPath FileShareDir IOTty IOStty ListMoreUtils RegexpCommon RegexpIPv6 perl ];
```
Does the program need Perl during runtime with these tools? In that case it may need some patching or wrapping.
