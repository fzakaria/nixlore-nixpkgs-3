From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Mon, 20 May 2019 09:58:21 +0000
Message-ID: <61684.c493919307@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493919307
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice detective work yall :)

I think I'm the one that installed rubygems directly into the ruby installation. The reason was that rubygems had a security vulnerability and I wanted to make sure that all the ruby users would have the latest version available.

Regarding the priority, how about marking `bundler` with `lib.hiPrio`? `bundlerEnv` should respect that and prioritize it.
