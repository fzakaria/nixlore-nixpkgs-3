From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Read SSL truststore from JAVAX_NET_SSL_TRUSTSTORE
Date: Wed, 10 Dec 2014 16:26:55 +0000
Message-ID: <5282.c66478625@nixpkgs.nixlore.dev>
In-Reply-To: <5282@nixpkgs.nixlore.dev>
References: <5282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5282#issuecomment-66478625
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is inspired by the fact that we have now chosen to patch other packages to read `SSL_CERT_FILE` (see cacf3f6c1e4dddc3d44b442fbc2cec4d7b935dcb, for example). Unfortunately Java can't use a PEM CA-bundle directly, so we have to use another env var for it.
