From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix: fix default postfix config
Date: Wed, 24 Jan 2018 22:19:28 +0000
Message-ID: <34060.c360293094@nixpkgs.nixlore.dev>
In-Reply-To: <34060@nixpkgs.nixlore.dev>
References: <34060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34060#issuecomment-360293094
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uwap you are right about the merging of the values, which is the intended behaviour, but you should still be able to override the default value with a 'lower' priority e.g.
```
recipient_canonical_maps = lib.mkForce [ "tcp:127.0.0.1:10003" ]
```
