From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Wed, 07 Oct 2015 07:33:33 +0000
Message-ID: <10219.c146101438@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-146101438
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a general strategy, emptying `$XDG_DATA_DIRS` doesn't seem good. We use it on quite a few places, moreover the freedesktop standard says:

> If $XDG_DATA_DIRS is either not set or empty, a value equal to /usr/local/share/:/usr/share/ should be used.

... so to get purity we should better set it to something fixed (and nixos already defines it by default, but there you typically don't have the `/usr/{local,share}` paths anyway).
