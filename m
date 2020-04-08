From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC does not compile on pkgsMusl after the ld.gold change
Date: Wed, 08 Apr 2020 17:46:06 +0000
Message-ID: <84670.c611097708@nixpkgs.nixlore.dev>
In-Reply-To: <84670@nixpkgs.nixlore.dev>
References: <84670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84670#issuecomment-611097708
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If #49071 is still current it we should use -fpie (for compiling C) and -pie for linking? Or should we disable ld.gold whith musl libc?

Disabling ld.gold for musl seems like the simplest and least invasive option.

Thoughts?
