From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf depends on shared-mime-info
Date: Tue, 01 May 2018 09:03:19 +0000
Message-ID: <39493.c385629589@nixpkgs.nixlore.dev>
In-Reply-To: <39493@nixpkgs.nixlore.dev>
References: <39493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39493#issuecomment-385629589
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with hardcoding.  Semantically I'd imagine this to be as if appended to the XDG_DATA_DIR search list, in ideal case, so it's still overridable in the usual ways.

There is a small downside for closure sizes: `shared-mime-info` ATM depends (also) on `libxml2.out` (which isn't in `gdk_pixbuf.out` closure ATM).  We probably could just split the utility (and locale) away from the data (`share/mime`).  Still, we can defer that to later, as I expect `libxml2.out` will be present in most larger closures anyway.
