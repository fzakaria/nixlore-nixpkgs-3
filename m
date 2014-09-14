From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add collectd module
Date: Sun, 14 Sep 2014 19:47:15 +0000
Message-ID: <4056.c55537063@nixpkgs.nixlore.dev>
In-Reply-To: <4056@nixpkgs.nixlore.dev>
References: <4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4056#issuecomment-55537063
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more thoughts:
- autoLoadPlugin option: it requires no more typing to enable/disable autoloading in collectd.conf syntax than in nix. I don't see why this directive (of the many many available) should have its own nixos option. I suggest to remove it.
- syslog config: I think the nixos module should just _load_ the syslog plugin and leave the config (loglevel) up to the user (via extraConfig). (Unless .extraConfig can be used to override...?)
- Include option: this one is also very easy to do in collectd.conf syntax. (It is also possible to do have include "blocks" with filters, something the nixos option doesn't support.) I suggest to remove it.

Is the hostname setting needed? According to the documentation, collectd will use gethostname(2) by default. Isn't that a good default?

I think the .enable option should have documentation which says that the user must to use .extraConfig to configure it (unless it won't do much!).

(In an earlier message, I mentioned that I have a (listOf str) plugin list in my collectd config. But now I think it's better to handle even those parameter-less plugins with extraConfig.)
