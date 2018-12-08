From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpop: 1.2.6 -> 1.4.1
Date: Sat, 08 Dec 2018 09:26:55 +0000
Message-ID: <51692.r182938501@nixpkgs.nixlore.dev>
In-Reply-To: <51692@nixpkgs.nixlore.dev>
References: <51692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51692#pullrequestreview-182938501
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream strongly recommends to use GnuTLS only for TLS support. We should remove `openssl` here and keep only `gnutls` in build inputs and configure flags.

https://marlam.de/mpop/news/openssl-discouraged/
https://marlam.de/msmtp/news/openssl-discouraged/

> The OpenSSL-related code in msmtp is essentially unmaintained. I don't work on it myself anymore, and the last time somebody sent a patch was 8 years ago. As a result, if you use msmtp with OpenSSL today, you don't get support for TLS SNI, --tls-priorities, --tls-crl-file, or --tls-min-dh-prime-bits. 

SNI support is pretty much mandatory nowadays.
