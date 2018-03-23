From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/atd : remove non-deterministic test of batch command
Date: Fri, 23 Mar 2018 23:11:29 +0000
Message-ID: <37507.c375821843@nixpkgs.nixlore.dev>
In-Reply-To: <37507@nixpkgs.nixlore.dev>
References: <37507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37507#issuecomment-375821843
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relative timing looks reliable: at now + 1min is done before sleep 1.5min, no matter the system load.

I bet if the VM spawned a few CPU hogging processes with high enough priority, we could make "at" fail too. So I think both tests are somewhat non-deterministic, and that batch could be made reliable "enough" with some more sleep + poll.

But to be pragmatic, I'm ok with removing the test.
