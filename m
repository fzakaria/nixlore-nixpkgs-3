From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Print Test Page" in GNOME results in error
Date: Fri, 26 Aug 2016 14:47:40 +0000
Message-ID: <17990.c242756291@nixpkgs.nixlore.dev>
In-Reply-To: <17990@nixpkgs.nixlore.dev>
References: <17990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17990#issuecomment-242756291
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the offending part is here:

https://github.com/Distrotech/pycups/blob/140c5591190b7dfc2516eee7ef9cc0769696ce4c/cupsconnection.c#L3965-L3967

Perhaps we can set CUPS_DATADIR to ${cups}/share/cups/, somewhere?
