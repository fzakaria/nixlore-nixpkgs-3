From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Thu, 25 Apr 2013 16:43:48 +0000
Message-ID: <441.c17019125@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17019125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tadaaa! I found **the** problem! And solved it already, only it still introduces some crashes.

The problem was that xfce4session was still designed around ConsoleKit which is deprecated by systemd now. I found that they recently fixed this in git to work with systemd but haven't released yet, so I added a patch for the single change.

https://bugzilla.xfce.org/show_bug.cgi?id=8729
https://github.com/vcunat/nixpkgs/commit/d54a0607fbd334eff5f8bcf19d6bc3137e4885cd
