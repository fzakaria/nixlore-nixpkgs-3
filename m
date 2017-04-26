From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add SSL_CERT_FILE environment variable
Date: Wed, 26 Apr 2017 23:26:57 +0000
Message-ID: <25251.c297569278@nixpkgs.nixlore.dev>
In-Reply-To: <25251@nixpkgs.nixlore.dev>
References: <25251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25251#issuecomment-297569278
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy just saying because it's unclear. For example I think we amended our patch to the Go http library so that it looks for `NIX_SSL_CERT_FILE` _instead of_ `SSL_CERT_FILE` (which we had to patch in previously). So for tools that we expect to use in builds _and_ as user tools, that's where this sort of question becomes more important, or at least it's unclear to me. If someone wrote some sort of go downloader fixed output derivation, they'd need to pass in `NIX_SSL_CERT_FILE` for it to work properly.
