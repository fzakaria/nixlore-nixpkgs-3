From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sun, 02 Aug 2015 07:30:00 +0000
Message-ID: <9081.c126996309@nixpkgs.nixlore.dev>
In-Reply-To: <9081@nixpkgs.nixlore.dev>
References: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-126996309
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My curl succeeds with `TLSv1.2`. IIRC SSLv3 is deprecated and currently being disallowed on various places, though I don't see if that would cause this problem. Your version of curl succeeds for me with a slightly different log:

```
SSLv3, TLS handshake, Client hello (1):
[...]
* SSLv3, TLS handshake, Finished (20):
* SSL connection using TLSv1.2 / ECDHE-RSA-AES128-GCM-SHA256
```

Could it be just some temporary problem? If not, your part of curl log doesn't show any error.
