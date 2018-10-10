From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 48 (master)
Date: Wed, 10 Oct 2018 09:17:26 +0000
Message-ID: <48051.c428499646@nixpkgs.nixlore.dev>
In-Reply-To: <48051@nixpkgs.nixlore.dev>
References: <48051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48051#issuecomment-428499646
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the `nmap-dev` list:
```

Hi Shashi.  Thanks for your mail.  Even though someone applied for a CVE
number for this, it's not actually a very serious issue.  Apparently some
systems are so low in resources that they can't handle our previous depth
limit in matching service banners to our service detection signatures.  On
one of those rare systems (we haven't been able to reproduce it on any of
our modern systems), a service you scan on a remote host could accidentally
or intentionally cause the Nmap scan to crash.  We have now reduced the
depth limit so that pretty much any system should be able to handle these
edge cases.

While this doesn't seem like much of a risk in itself, there is the issue
you noted that tools may now flag Nmap 7.70 and complain because of the CVE
number.  So maybe doing a new Nmap release would be the easiest way to
solve the problem.  We'll be keeping that option in mind, although we do
have some more features we'd like to add first if possible.
```

The issue doesn't seem very serious and there isn't a newer version yet. 
@ckauhaus I think we can safely ignore this one.
