From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spam Assassin Server: IPv6 related error in Perl when invoking sa-update
Date: Thu, 24 Nov 2016 18:12:46 +0000
Message-ID: <20450.c262827579@nixpkgs.nixlore.dev>
In-Reply-To: <20450@nixpkgs.nixlore.dev>
References: <20450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20450#issuecomment-262827579
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked a bit more in to this and found this:

```
[root@nixos:/home/mikael]# sa-update -D --updatedir /tmp/updates
Nov 24 18:55:10.184 [15815] dbg: logger: adding facilities: all
Nov 24 18:55:10.184 [15815] dbg: logger: logging level is DBG
Nov 24 18:55:10.184 [15815] dbg: generic: SpamAssassin version 3.4.1
Nov 24 18:55:10.184 [15815] dbg: generic: Perl 5.022002, PREFIX=/nix/store/xnm7i3zgjjac7f3aw1sjqn2830hrkwpv-perl-SpamAssassin-3.4.1, DEF_RULES_DIR=/nix/store/xnm7i3zgjjac7f3aw1sjqn2830hrkwpv-perl-SpamAssassin-3.4.1/share/spamassassin, LOCAL_RULES_DIR=/etc/spamassassin, LOCAL_STATE_DIR=/var/lib/spamassassin
Nov 24 18:55:10.184 [15815] dbg: config: timing enabled
Nov 24 18:55:10.187 [15815] dbg: config: score set 0 chosen.
Nov 24 18:55:10.194 [15815] dbg: generic: sa-update version svn1652181
Nov 24 18:55:10.194 [15815] dbg: generic: using update directory: /tmp/updates
Nov 24 18:55:10.252 [15815] dbg: diag: perl platform: 5.022002 linux
...
```

What makes me a bit confused is that it says Perl 5.022002 here. Any ideas why?
