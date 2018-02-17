From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Sat, 17 Feb 2018 12:41:41 +0000
Message-ID: <22357.c366438936@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-366438936
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Erlang <R20 is failing due to a configure error:
```
checking for OpenSSL kerberos 5 support... yes
checking for krb5.h in standard locations... not found
configure: WARNING: OpenSSL is configured for kerberos but no krb5.h found
```
Which disables the Erlang stdlib `crypto` library, which almost everyone uses:
```
crypto         : OpenSSL is configured for kerberos but no krb5.h found
```
