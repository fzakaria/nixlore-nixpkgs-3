From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Fri, 14 Oct 2016 12:51:30 +0000
Message-ID: <8247.c253790804@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-253790804
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra If someone relies on setting SSL_CERT_PATH, and this gets overridden by NIX_SSL_CERT_PATH. And its just one example. This is a sensitive area, it costs nothing to warn people.

Plus we need packagers to understand how certificates are managed. We want as many packages as possible to follow the rule  NIX_SSL_CERT_PATH > SSL_CERT_PATH > /etc/ssl/certs/ca-certificates.crt and as little as possible using ${cacert}/etc/ssl/certs/ca-bundle.crt directly.
