From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Tue, 29 Mar 2016 19:26:16 +0000
Message-ID: <10851.c203062601@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-203062601
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

Ok, it seems that I would have to handle the `override` case any way, because of the almost package loop with:

```
  libkrb5 = krb5Full.override { … };
  krb5Full   depends on openldap.
  openldap   depends on cyrus_sasl
  cyrus_sasl depends on libkrb5
```

Not having a lazy solution for the override keyword make the current solution loop as soon as I am trying to fix the static analysis, as the resolution of the override function is made on the result of the patch and not on the result of `fix f`.
