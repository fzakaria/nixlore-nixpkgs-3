From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Tue, 16 Aug 2016 11:50:55 +0000
Message-ID: <14472.c240079731@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-240079731
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makewhatis` and `mandb` seem to be two alternate means of doing the same thing: generating an index that enables `apropos` and `whatis` searches.  The main point I'm trying to make is that `mandb` seems to be the newer, preferred way of building the index.  `makewhatis`, the program you suggested in your initial description of this issue, seems to be deprecated -- it looks like the current versions of `apropos` and `whatis` would probably work with the index that it produces, but future versions may not.

Since my initial attempts to run either `makewhatis` or `mandb` on nixos were unsuccessful (both seem to only want to write into the manpage hierarchy, neither provides an option to write to an arbitrary destination directory), it looks like it's going to be a non-trivial task to get one of them working.  So I want to make sure we spend that effort on the current, supported one.  :smile: 

However, I should also say that I knew almost nothing about how the suite of `man`-related programs actually worked until about a week ago, and the above is just what I've gathered from poking around on http://man-db.nongnu.org/ etc. -- so it's entirely possible that I'm missing something obvious ...

(On my old gentoo system, FWIW, there was a daily cron job to run `makewhatis`.)
