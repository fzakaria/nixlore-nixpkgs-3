From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tests: firefox: make more comprehensive
Date: Thu, 16 Mar 2017 17:45:04 +0000
Message-ID: <23924.c287137114@nixpkgs.nixlore.dev>
In-Reply-To: <23924@nixpkgs.nixlore.dev>
References: <23924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23924#issuecomment-287137114
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Just an off-topic question, how do you debug the test driver?

By randomly issuing arbitrary commands, of course!

Well, you set HOME to something you don't care much about and run the
script `nixos-test-driver` and then feed it the contents of 
`test-script` line-by-line manually. If the test-script is too long, you
can probably use `expect`.

I don't use the mainline NixOS, and I don't usually touch its tests,
it's just this time that a test was relevant to a problem I also had, so
I am probably missing a much better solution somewhere.
