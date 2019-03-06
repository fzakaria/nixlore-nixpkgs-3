From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Wed, 06 Mar 2019 11:14:35 +0000
Message-ID: <52096.c470069120@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-470069120
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil on irc we had discussed the idea of fewer options being better, but still having the ability to tweak if needed. The url is a required value (with no default) as noted in your code. If we saw config as that last resort a sysadmin had to take to tweak the app for some special use case then I still think url should be a NixOS option. Consider that as soon as you need to tweak config you need applicationt specific knowledge, you have to read documentation on the app you are configuring. We had discussed how NixOS is awesome because you don't need application specific knowledge, you just type services.foo.enable = true; and you're done.

The thing that bothers me here is that in order to get the app working I need to tweak the config which means I need to read the manual. In the case of davmail only the url really jumps out at me as needing to be an option and documented in NixOS.

Thoughts?
