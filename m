From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add SSL_CERT_FILE environment variable
Date: Wed, 31 May 2017 09:02:28 +0000
Message-ID: <25251.c305130281@nixpkgs.nixlore.dev>
In-Reply-To: <25251@nixpkgs.nixlore.dev>
References: <25251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25251#issuecomment-305130281
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @shlevy For me this change looks somewhat confusing too.

Am I right in my understading that the idea is to make sure that TLS verifications _during the build_ (e.g. fetching sources, etc.) use a fixed set of trusted certs (the one from `pkgs.cacert`), while making sure at the same time that the path to this bundle is never embedded in the binaries, so that during runtime binaries do their best to use a system-default location (or `NIX_SSL_CERT_FILE` as an override)?

Aren’t similar changes necessary for all the `fetch*` functions out there? For example `fetchgit` does not seem to override anything, which will probably result in a (minor) impurity: if my system trusted roots are different from Hydra’s it is possible that the build will fail for me locally (won’t be able to fetch surces) while succeeding on Hydra. Is that what we want to avoid?

Or could it be that we want the opposite: the system’s preferred certificates to be always used, even during the build?
