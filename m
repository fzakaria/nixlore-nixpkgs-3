From: "msuperdock" <msuperdock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brother HL-L2390 prints as if set to A4 when set to letter
Date: Wed, 09 Dec 2020 03:48:21 +0000
Message-ID: <53027.c741508160@nixpkgs.nixlore.dev>
In-Reply-To: <53027@nixpkgs.nixlore.dev>
References: <53027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53027#issuecomment-741508160
X-GitHub-Login: msuperdock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, my post above on Jan 16, 2019, is still the current state of things: there's a hacky fix to print to letter, and with or without the fix, certain (all?) command-line options passed to `lpr` are ignored. If we merge the fix, then the derivation won't allow printing to A4, so I don't think it makes sense to merge as is.

I think a reasonable solution would be to provide an option whose possible values are "A4" and "letter," with "A4" as the default, such that the fix is only applied if the given value is "letter."

Personally, I find this printer unreliable on Linux, even with this fix. I have no issues printing to it over WIFI from a laptop running OS X, but when I try to print over a wired connection from Linux, it just rejects the job about half the time with a generic error message. For this reason I'm not motivated to work on a solution here--my reluctant recommendation to Linux users with this printer is to print from a non-Linux machine. (If others have a better experience I'd like to hear!)

I am not opposed to closing this if no one else is interested in working on it.
