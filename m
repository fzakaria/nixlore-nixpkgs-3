From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] channel.nix: Use filterSource to exclude unnecessary files from nixpkgs
Date: Wed, 30 Aug 2017 11:46:28 +0000
Message-ID: <23756.c325966167@nixpkgs.nixlore.dev>
In-Reply-To: <23756@nixpkgs.nixlore.dev>
References: <23756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23756#issuecomment-325966167
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason you didn't use `lib.filterSource` here?

There's no such thing, AFAIK. But `filterFn` can indeed be substantially
cleaned up with `lib.cleanSourceFilter` (or maybe the latter should be
patched instead).
