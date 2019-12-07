From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: add tests
Date: Sat, 07 Dec 2019 16:43:26 +0000
Message-ID: <75117.c562866812@nixpkgs.nixlore.dev>
In-Reply-To: <75117@nixpkgs.nixlore.dev>
References: <75117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117#issuecomment-562866812
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thanks for your feedback!

>To be honest, I do not see much value in these trivial execution tests. I would say that the application builds but does not execute after update is pretty small. And the reviewer still needs to at least run the program and try some action so it will be already covered by this.

My plan is to automate this manual tests to check this boxes:

- Built on platform(s) NixOS
- Tested execution of all binary files (usually in ./result/bin/)

This is especially useful for automated updates with [nixpkgs-update](https://github.com/ryantm/nixpkgs-update/pull/118), but also for easier review with [ofborg](https://github.com/NixOS/ofborg/issues/368) and [nixpkgs-review](https://github.com/Mic92/nixpkgs-review/issues/77).

>Even a trivial actions would be enough for this approach to be worth in my eyes (e.g. testing that calculator returns 4 for 2+2). But perhaps this is a rather hard program to test, as it probably relies on real hardware.

Yes, this specific program downloads tests from the internet (about 1 MB or more) and run a benchmark which uses 100% CPU on one core for several minutes. Nothing you want to run on a CI.

So i have choosen this dummy command to test if basic functionality is given.

For other programs i would test at least one common task.

Do you see a difference in testing with this automated tests and testing manual in a real terminal?
