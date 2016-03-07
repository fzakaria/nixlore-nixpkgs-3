From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper.sh: add an --unset argument
Date: Mon, 07 Mar 2016 12:57:34 +0000
Message-ID: <13721.c193238173@nixpkgs.nixlore.dev>
In-Reply-To: <13721@nixpkgs.nixlore.dev>
References: <13721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13721#issuecomment-193238173
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be useful to shield your program from some environment variables.

For example the `cide` wrapper is using ruby and rubygems and I want to prevent the `GEM_HOME` environment variable to propagate to it. The issue is that if the user sets the `GEM_HOME` for his own project for example then `cide`'s rubygems will also look in that path even if it's not using any of these dependencies. This in turn can create errors and warning if the ruby versions don't match.
