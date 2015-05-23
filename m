From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix
Date: Sat, 23 May 2015 10:31:34 +0000
Message-ID: <7915.c104879747@nixpkgs.nixlore.dev>
In-Reply-To: <7915@nixpkgs.nixlore.dev>
References: <7915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7915#issuecomment-104879747
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# the problem is this:

the manuals always mention to use:

<pre>
smtp      inet  n       -       -       -       -       smtpd -o content_filter=spamfilter
</pre>

along with:

<pre>
spamfilter
          unix  -       n       n       -       -       pipe
   flags=Rq user=spamd argv=/usr/bin/spamfilter.sh -oi -f ${sender} ${recipient}
</pre>

**note:** this means that one has to alter main.cf as appending would not overwrite the configuration (i tried that already).

see:
https://wiki.apache.org/spamassassin/IntegratedSpamdInPostfix

# solution

do you have a better idea how to do that? i wonder, don't you use spamassassin?
