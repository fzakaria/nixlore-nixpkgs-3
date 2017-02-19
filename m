From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: enable DIG_SIGCHASE (fix #10728)
Date: Sun, 19 Feb 2017 09:45:15 +0000
Message-ID: <22989.c280907655@nixpkgs.nixlore.dev>
In-Reply-To: <22989@nixpkgs.nixlore.dev>
References: <22989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22989#issuecomment-280907655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it works, as it should accept `+sigchase` but still doesn't. (I tested it does work on Ubuntu.)
```
$ ./result-dnsutils/bin/dig @dns102.comcast.net. dnssec-failed.org +dnssec +sigchase
Invalid option: +sigchase
...
```
