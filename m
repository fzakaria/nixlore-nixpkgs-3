From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Fri, 29 Dec 2017 16:49:40 +0000
Message-ID: <33139.c354470405@nixpkgs.nixlore.dev>
In-Reply-To: <33139@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#issuecomment-354470405
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are only two comments that still apply, specifically "Create new mount and user namespaces" and "Map users and groups to the parent namespace". I don't think these are particularly useful to keep around, because people who know about mount and user namespaces probably know about `unshare` anyway. If not, then `man 2 unshare` provides better documentation than these comments.

> So, what problem does this code solve?

Setting up a chroot to ultimately run programs that assume a FHS-compliant environment.
