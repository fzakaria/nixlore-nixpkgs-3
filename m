From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] default to including "man" in outputsToInstall
Date: Sun, 27 Jan 2019 21:35:14 +0000
Message-ID: <35884.c457956453@nixpkgs.nixlore.dev>
In-Reply-To: <35884@nixpkgs.nixlore.dev>
References: <35884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35884#issuecomment-457956453
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to get this merged for 19.03 but I can't figure out what the error is coming from...

weechat error seems to due to copying `meta` (including `meta.outputsToInstall`) to the wrapper expression which doesn't have a `man` output.  Not sure how to best solve but seems the problem is 'best' not whether it can be solved at all :).  Maybe wrapper should be propagating the man pages too? Or filter `outputsToInstall` when copying meta? Dunno.
