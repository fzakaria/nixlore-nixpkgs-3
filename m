From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoModule: support impure modules
Date: Thu, 26 Dec 2019 16:08:54 +0000
Message-ID: <76532.c569082181@nixpkgs.nixlore.dev>
In-Reply-To: <76532@nixpkgs.nixlore.dev>
References: <76532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76532#issuecomment-569082181
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I wanted to see what you think of the solution. I will document this more thoroughly then.

I would rather add the warning in the documentation than adding noise to the output with `lib.warn`. The user will have to read the doc to use this as it's not the default behavior. If it ends-up being used by mistake in nixpkgs, ofborg and hydra will refuse to build it.
