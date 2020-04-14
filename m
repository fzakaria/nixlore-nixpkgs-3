From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Tue, 14 Apr 2020 10:53:02 +0000
Message-ID: <85043.c613369535@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-613369535
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae great feedback. To address your points:
- I haven't thoroughly tested this yet, so it remains in`draft` mode. Even once I have tested this thoroughly I will need other people to test this as well. Fortunately it is very easy to teston NixOS `20.03`. I'll post instructions in the near future.
- I'm glad you could learn something
- Maybe you run some really sketchy old `perl` code using `mod_perl` as the `wwwrun` user and have a wildcard ssl certificate. You may or may not want to run as an unprivileged user in really exceptional and crazy situations :man_shrugging: The release notes mention this, and I made it exceptionally easy to continue to run the master process as `root`. Switching back and forth any number of times is supported too.
- I haven't done `cgi` testing yet but it is on my list. Being on my list isn't enough, though. `httpd` is so massive and so flexible two absolute requirements on my mind are: a good number of people other than myself need to test this, and we need to support running the master process as `root` because this change doesn't work with every possible scenario I can conceive. It **is** a good and sane default, though.
- I would probably consider merging a PR that added some sandboxing so long as it was well documented how to undo it for users. A bunch of code I maintain wouldn't work, so personally I have zero motivation at the the moment.
