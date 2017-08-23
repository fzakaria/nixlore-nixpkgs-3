From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service recommendedTlsSettings leads to B grade on SSL test
Date: Wed, 23 Aug 2017 06:54:36 +0000
Message-ID: <28493.c324238664@nixpkgs.nixlore.dev>
In-Reply-To: <28493@nixpkgs.nixlore.dev>
References: <28493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28493#issuecomment-324238664
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be the issue:
>All versions of nginx as of 1.4.4 rely on OpenSSL for input parameters to Diffie-Hellman (DH). Unfortunately, this means that Ephemeral Diffie-Hellman (DHE) will use OpenSSL's defaults, which include a 1024-bit key for the key-exchange. Since we're using a 2048-bit certificate, DHE clients will use a weaker key-exchange than non-ephemeral DH clients.
>
>We need generate a stronger DHE parameter:
>
>```
>cd /etc/ssl/certs
>openssl dhparam -out dhparam.pem 4096
>```
>
>And then tell nginx to use it for DHE key-exchange:
>
> `ssl_dhparam /etc/ssl/certs/dhparam.pem;`

Ideally, this is done automatically with an activation script, no?
