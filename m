From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Wed, 26 Jun 2024 17:29:45 +0000
Message-ID: <78535.c2192265562@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-2192265562
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At boot it becomes a "Local Raw Printer"

I noticed this as well. With certain printers CUPS seems to be generating a PPD file on-the-fly by querying the printer attributes via IPP, regardless of what "make/model" you have specified.

The solution would probably be to add the printer manually from the [web UI](http://localhost:631), extract the generated PPD file from `/var/lib/cups/ppd/` and configure it using `lpadmin -P`. It seems to work, but I haven't tested actually printing after this.

> Note: Models other than "everywhere" are deprecated and will not be supported in a future version of CUPS.

I very much doubt the will do this: it will instantly break support for decades of printers. I can already see people raising their pitchforks.
