From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builders should use ${stdenv.shell} instead of /bin/sh
Date: Wed, 04 Jan 2017 16:33:33 +0000
Message-ID: <183.c270416595@nixpkgs.nixlore.dev>
In-Reply-To: <183@nixpkgs.nixlore.dev>
References: <183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183#issuecomment-270416595
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over long term, I'd prefer if `/bin/sh` in builds were taken from `stdenv.shell`, to improve purity.  That would side-step this problem of trying to rebuild (part of) bash's glibc.
