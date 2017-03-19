From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use NIX_SSL_CERT_FILE for crypto/x509
Date: Sun, 19 Mar 2017 18:42:33 +0000
Message-ID: <24058.c287637423@nixpkgs.nixlore.dev>
In-Reply-To: <24058@nixpkgs.nixlore.dev>
References: <24058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24058#issuecomment-287637423
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm There's no file with the cert bundle on darwin so it's not possible to use the host's CA like on other systems. I don't know if this is an issue with cgo or the [`loadSystemRoots `](https://golang.org/src/crypto/x509/root_cgo_darwin.go) implementation.
