From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Mon, 15 Jul 2019 15:22:02 +0000
Message-ID: <64720.c511447303@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-511447303
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens when a `bin/` executable execs a `libexec/` executable? Won't the environment grow?

Yes, environment variables are going to propagate to child processes and often they can be wrapped too.
So this leakage can be problematic, but it's a known drawback to this approach.
