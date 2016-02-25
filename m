From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set SSL_CERT_FILE only if it isn't already
Date: Thu, 25 Feb 2016 16:20:37 +0000
Message-ID: <13445.c188860937@nixpkgs.nixlore.dev>
In-Reply-To: <13445@nixpkgs.nixlore.dev>
References: <13445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13445#issuecomment-188860937
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original hack was added in https://github.com/NixOS/nixpkgs/commit/788da6894fac5b20d183ce5afbab3bacd7ddeaca. Its purpose IIUC is to force SSL to skip searching CA bundle in system paths (which it does when the variable is not set) and fail instead. Therefore, if the variable _is_ set by derivation already, it can be assumed that its author intended SSL to find its CA bundle where pointed. Search in system paths would be skipped either way.

cc @edolstra to check my reasoning

EDIT: By SSL here I mean SSL-as-library for some language (`OpenSSL`, `LibreSSL`, `rust-ssl` and so on).
