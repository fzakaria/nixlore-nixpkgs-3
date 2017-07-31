From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 11:41:05 +0000
Message-ID: <27105.c319043690@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-319043690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `hostname(1)` manpage doesn't really ensure me in this matter:
> *-f, --fqdn, --long* Display  the  FQDN  (Fully Qualified Domain Name). A FQDN consists of a short host name and the DNS domain name. Unless you are using bind or NIS for host lookups you can change the FQDN and the DNS domain name (which is part of the FQDN) in the /etc/hosts file.

The related docs seem to mainly describe the implementation, IMHO, and not the (intended) meaning of it.  We can't significantly affect that mess, except perhaps building some clearer abstraction above it.

In any case, I believe we should *allow* changing the 127.0.0.1 + ::1 lines declaratively &ndash; adding more aliases (which is what this PR did), even though we may not be recommending to do so.  As noted, by default this PR changes nothing.  We might perhaps improve the descriptions to better explain what the options do.

~~*BTW, if you use `gethostbyaddress` on `127.0.0.1` or `::1`, I believe `/etc/hosts` will take priority and get the first entry for it, i.e. you should get either `localhost` or `networking.fqdn` (if you explicitly set that option).  My DNS intuition about the function would prefer returning the real FQDN of that machine, i.e. the name that public DNS would resolve to this machine's public IP, though getting back `localhost` might be more correct in some ways.*~~
