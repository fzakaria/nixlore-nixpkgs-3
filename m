From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Tue, 06 Jun 2017 15:08:04 +0000
Message-ID: <24692.c306516357@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-306516357
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if linkWithGold should also pass --ghc-option=-optl-lm to the package it's compiling. Maybe also --ghc-option=-optl-pthread.

@domenkozar Personally I think it shouldn't, unless it's a temporary hack. It should be fixed upstream, as `ld` happily accepts these flags and that's better than implicitly linking those anyway.
