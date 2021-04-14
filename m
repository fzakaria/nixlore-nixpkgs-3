From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Wed, 14 Apr 2021 09:31:46 +0000
Message-ID: <84446.c819378285@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-819378285
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a way to support old and new interface using the `freeformType` option :)

It will seamlessly use old sites definitions while issuing warnings:

```
 nix-build nixos/tests/wordpress.nix
trace: warning: services.wordpress.site1.local is deprecated use services.wordpress.sites.site1.local
...
```
