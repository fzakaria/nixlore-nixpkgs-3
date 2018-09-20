From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabar: test and module are broken
Date: Thu, 20 Sep 2018 10:14:13 +0000
Message-ID: <46899.c423127230@nixpkgs.nixlore.dev>
In-Reply-To: <46899@nixpkgs.nixlore.dev>
References: <46899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46899#issuecomment-423127230
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure why it succeeded from time to time though.

systemd starts `yabar.service`, `yabar` reads its config file and exits with an error because there's no bar defined. `waitForUnit('yabar.service')` can only check if the systemd unit is in active state, so it succeeds it the short interval between unit startup and unit failure.

Here's a fix for the non-deterministic success:
```
$yabar->waitForUnit("yabar.service", "bob");   # start the unit
$yabar->sleep(10); # give it some time to fail
$yabar->waitForUnit("yabar.service", "bob");   # see if it's still there
```
