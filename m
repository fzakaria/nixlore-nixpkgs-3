From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use NIX_SSL_CERT_FILE for crypto/x509
Date: Mon, 20 Mar 2017 14:39:35 +0000
Message-ID: <24058.c287779177@nixpkgs.nixlore.dev>
In-Reply-To: <24058@nixpkgs.nixlore.dev>
References: <24058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24058#issuecomment-287779177
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related to our issue: https://github.com/golang/go/issues/17972 . Basically Go's interface to the native Mac TLS/CA library is not very stable.

~~I agree that the patch could be applied only on Darwin as it's a workaround just for that platform.~~ Actually it could also come in handy in a nix sandbox fetcher environment
