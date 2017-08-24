From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't send mail from php-fpm via sendmail
Date: Thu, 24 Aug 2017 12:59:09 +0000
Message-ID: <26611.c324627447@nixpkgs.nixlore.dev>
In-Reply-To: <26611@nixpkgs.nixlore.dev>
References: <26611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26611#issuecomment-324627447
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Yay, thanks alot for tracking this down. 😄

@fpletz @ixmatus Can you confirm sending mail from php-fpm now works in your setups?

With my setup (IPv6 enabled), after updating to the current master, I still can't send mail from piwik or from my test script, now with a different error:

```
php-fpm[26577]: [WARNING] [pool piwik] child 26596 said into stderr: "sendmail: fatal: inet_addr_local[getifaddrs]: getifaddrs: Address family not supported by protocol"
postfix/sendmail[7962]: fatal: inet_addr_local[getifaddrs]: getifaddrs: Address family not supported by protocol
```

Could this be some other capability problem? `sendmail` still works just fine when used on the command line or by a python daemon.
