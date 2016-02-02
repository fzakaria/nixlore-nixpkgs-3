From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kill SSL_CERT_FILE (aka fix openssl/curl config)
Date: Tue, 02 Feb 2016 10:35:31 +0000
Message-ID: <12748.c178501615@nixpkgs.nixlore.dev>
In-Reply-To: <12748@nixpkgs.nixlore.dev>
References: <12748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12748#issuecomment-178501615
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem is that this creates a source of impurity: a Nix package that uses OpenSSL at build time might access certificates (at build time) that are not explicitly defined as an input, via `/etc/ssl/certs`. This might be mitigated by having OpenSSL export a setup hook that sets `$SSL_CERT_FILE` to a non-existent or empty file.
