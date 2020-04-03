From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Fri, 03 Apr 2020 21:52:19 +0000
Message-ID: <80191.c608704529@nixpkgs.nixlore.dev>
In-Reply-To: <80191@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#issuecomment-608704529
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it looks like you need to link `.a`s as well, because this new directory _overrides_ everything else. So linking will fail if your haskell package will try to link with a library that only exists in the static version.
