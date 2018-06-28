From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Thu, 28 Jun 2018 00:30:24 +0000
Message-ID: <35395.c400872448@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-400872448
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Notice how it does do syntax checks (syntax is ok), and configuration sensibleness checks (test failed).

I've had a quick look into the nginx source code; it doesn't right now give a super easy way to check only the syntax, and the function that parses the config (`ngx_conf_parse()`) cannot be called without initialisation of some other, rather global nginx stuff.
