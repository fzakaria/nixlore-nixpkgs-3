From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow X and cli-only builds on Darwin
Date: Mon, 10 Sep 2018 03:03:11 +0000
Message-ID: <45988.c419774187@nixpkgs.nixlore.dev>
In-Reply-To: <45988@nixpkgs.nixlore.dev>
References: <45988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45988#issuecomment-419774187
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading your comments, I had another look at the gtk2/gtk3 support in emacs. It seems like if building against gtk, it must be X11 gtk. I've pushed an updated version of the patch to use `gtk2-x11` instead of `gtk2` and `gtk3-x11` instead of `gtk3`, and now all configurations build and run on macOS.
