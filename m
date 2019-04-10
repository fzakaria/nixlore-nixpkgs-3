From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: respect NIX_SSL_CERT_FILE, remove 3.5.10 on darwin
Date: Wed, 10 Apr 2019 06:51:56 +0000
Message-ID: <58611.c481557996@nixpkgs.nixlore.dev>
In-Reply-To: <58611@nixpkgs.nixlore.dev>
References: <58611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58611#issuecomment-481557996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This functionality won't work on nixos either (`/etc/ssl` is readonly)

That contradicts my current understanding.  "At work" we do successfully use gnutls system trust store on NixOS (in knot-resolver) for verifying TLS servers.  I'm not aware of any functionality _writing_ the system trust list (there might be), but reading it seems far more important anyway.
