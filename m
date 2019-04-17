From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Wed, 17 Apr 2019 19:38:40 +0000
Message-ID: <57712.c484231964@nixpkgs.nixlore.dev>
In-Reply-To: <57712@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#issuecomment-484231964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij 

Thank you! Applied changes.

> you can't use `createHome` there, the home directory needs to be created on every startup if it does not exist, else things are very easy to break

Tor module uses createHome too.

> I would also add `services.jack.a2jmidid.package` option for completeness

We only have one version and also JACK1 has this functional builtin

> Hm, I had it working before, I'll play with it sometime later.

Would be really glad if you let me know how to make it work (no necessity to test this PR, just an instruction on how to kick it will be enough). For me only control functions do work with jack1 in promiscuous mode. If I try to use programs there are errors "subgraph starting at ADLplug timed out (subgraph_wait_fd=9, status = 0, state = Triggered, pollret = 0 revents = 0x0)". If I run jack client from the same user as jack server user then everything works.
