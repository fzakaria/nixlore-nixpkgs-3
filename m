From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to use lib.optional keys with configuration.nix
Date: Mon, 21 Mar 2016 02:28:14 +0000
Message-ID: <14097.c199088116@nixpkgs.nixlore.dev>
In-Reply-To: <14097@nixpkgs.nixlore.dev>
References: <14097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14097#issuecomment-199088116
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's the correct way to override these options of packages for the whole system.

Dovecot and some other service modules (but unfortunately not postfix) also support overriding the package to use. For Dovecot you could get away with:

```
services.dovecot2.package = pkgs.dovecot22.override { withPgSQL = true; };
```
