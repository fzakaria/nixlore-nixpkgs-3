From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konsole is slow to start, stats too many icons
Date: Sat, 31 Aug 2019 18:27:30 +0000
Message-ID: <67691.c526854930@nixpkgs.nixlore.dev>
In-Reply-To: <67691@nixpkgs.nixlore.dev>
References: <67691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67691#issuecomment-526854930
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice two separate bugs:

1. There are some build dependencies in `XDG_DATA_DIRS`.
1. About half the entries in `XDG_DATA_DIRS` are redundant; there should not be XDG data in both the `$out` and `$bin` output, yet we are searching both.
