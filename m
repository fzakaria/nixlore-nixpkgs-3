From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsbeuter: patch memory leak
Date: Thu, 14 Jan 2016 08:23:01 +0000
Message-ID: <12374.c171569806@nixpkgs.nixlore.dev>
In-Reply-To: <12374@nixpkgs.nixlore.dev>
References: <12374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12374#issuecomment-171569806
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no easy way except to run `fetchpatch`.

It didn't complain because it used no network during build. The results of fixed-output are content-addressed &ndash; you provided hash of the plainly-fetched file and it was in nix store already because you pre-fetched it.
