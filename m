From: "duhirsch" <duhirsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Sat, 20 Jul 2019 14:59:22 +0000
Message-ID: <65015.c513474501@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-513474501
X-GitHub-Login: duhirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix's solution, which is disabling ipv6 works for me.
Instead of disabling it on the default interface one could also disable it on all interfaces via
`echo 1 > /proc/sys/net/ipv6/conf/all/disable_ipv6`
(must be executed under root permissions)

Nevertheless I consider this to be only a temporary fix, the real problem has to be somewhere else.
