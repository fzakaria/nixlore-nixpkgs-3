From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't send mail from php-fpm via sendmail
Date: Thu, 24 Aug 2017 14:16:34 +0000
Message-ID: <26611.c324648243@nixpkgs.nixlore.dev>
In-Reply-To: <26611@nixpkgs.nixlore.dev>
References: <26611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26611#issuecomment-324648243
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, we do have the following the phpfpm service config:

```
RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
```

That should actually allow IPv6 sockets. Seems we need to remove that too? :confused: 

I'll try to come up with a testcase and investigate further.
