From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: service not restarted after config change
Date: Wed, 18 Jul 2018 03:02:08 +0000
Message-ID: <43341.c405793823@nixpkgs.nixlore.dev>
In-Reply-To: <43341@nixpkgs.nixlore.dev>
References: <43341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43341#issuecomment-405793823
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so new connections would use the new config?

Correct

> I don't use that mode currently. Should i?

In my opinion everything should be at least socket activated as it immediately solves all ordering issues for us and then the activated service should either run permanently (for high volume services) and spawned once per connection (for low volume).
