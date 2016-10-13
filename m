From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imagemagick: 6.9.5-10 -> 6.9.6-2 for CVEs (and other fixing from the subsequent breakage.)
Date: Thu, 13 Oct 2016 21:02:42 +0000
Message-ID: <19507.c253637930@nixpkgs.nixlore.dev>
In-Reply-To: <19507@nixpkgs.nixlore.dev>
References: <19507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19507#issuecomment-253637930
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage took too long to compile for me unfortunately. It also doesn't get built on hydra to check if it was already failing. It needs an upgrade anyways so we should probably mark it as broken.

Fixed the other failing packages mostly by package updates. `gimpPlugins.gap` was broken due to hardening flags.

Switched back to the source tarballs from imagemagick.org because they have version 6.9.6-2 there which is not tagged on github. :/
