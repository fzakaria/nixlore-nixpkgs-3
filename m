From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hledger package does not install man pages or other user documention
Date: Fri, 26 Jan 2018 17:17:21 +0000
Message-ID: <34301.c360846922@nixpkgs.nixlore.dev>
In-Reply-To: <34301@nixpkgs.nixlore.dev>
References: <34301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34301#issuecomment-360846922
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation *is* installed. It's just that hledger puts them into strange locations where system tools can't find them. Check out:

~~~
$ hledger help -h
help [OPTIONS] [MANUAL]
  show any of the hledger manuals, choosing the most suitable viewer (info,
  man, a pager, or stdout). With no argument, list the manuals.

     --info   show the manual with info
     --man    show the manual with man
     --pager  show the manual with $PAGER or less
     --cat    show the manual on stdout
~~~

The command `hledger help --man hledger`, for example, gives you the man page for hledger itself.

It's not a pretty solution. I'll see whether I'll find a way to make those documents visible to system tools without breaking hledger's internal viewer.
