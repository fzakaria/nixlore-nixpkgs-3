From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Fri, 14 Oct 2016 14:05:28 +0000
Message-ID: <8247.c253809298@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-253809298
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted 942dbf8 because it was intended to go staging instead of master. But, we can also use `NIX_SSL_CERT_FILE` for Nix itself only (via https://github.com/NixOS/nix/commit/fb2dd3210072a03526e881cd2547cf4c2df4ba52). That prevents the issue @layus describes (except for Nix itself), but also prevents packages in Nixpkgs from having a working certificate bundle on systems that lack `/etc/ssl/certs/ca-certificates.crt`.
