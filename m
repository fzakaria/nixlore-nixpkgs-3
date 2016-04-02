From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Force no undefined symbols in shared libraries by default
Date: Sat, 02 Apr 2016 14:26:51 +0000
Message-ID: <14379.c204726101@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379#issuecomment-204726101
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From our wrapper it seems that we already do it like this, but filter paths to include only those that contain some library listed in `-l` flags. However, this doesn't work for wxGTK because `X11` and `pango` are not listed! I'm not sure how they are linked to (a linker script?), but avoiding that filtering may help -- I don't see much reason in it anyway, we filter redundant paths with patchelf's `--shrink-rpath` later. What do others think?
