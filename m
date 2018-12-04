From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Tue, 04 Dec 2018 16:27:56 +0000
Message-ID: <51510.c444163268@nixpkgs.nixlore.dev>
In-Reply-To: <51510@nixpkgs.nixlore.dev>
References: <51510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51510#issuecomment-444163268
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think setting an invalid date is the right thing to do. We should use `SOURCE_DATE_EPOCH` (which stdenv already sets anyway, see `pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh`) instead.
