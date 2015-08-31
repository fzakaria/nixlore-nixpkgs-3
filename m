From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Mon, 31 Aug 2015 07:05:20 +0000
Message-ID: <9044.c136283744@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-136283744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Complete reverting would (reportedly) break cygwin, which has less users, probably, but it's still not too good. Perhaps revert only on darwin (to minimize rebuilding ATM and preserve cygwin) and only the needed files (to minimize pairs of almost-same scripts)?
