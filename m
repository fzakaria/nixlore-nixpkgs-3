From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] my-env: Support for running command directly by load-env-xxx script
Date: Sun, 13 Jul 2014 14:47:17 +0000
Message-ID: <3254.c48842450@nixpkgs.nixlore.dev>
In-Reply-To: <3254@nixpkgs.nixlore.dev>
References: <3254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3254#issuecomment-48842450
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain the use case? It seems to me that nix-shell covers what you're now implemented for load-env. Just substitute `load-env-xxx mycommand` with `nix-shell -A xxx --command mycommand`.

Also, what I just realised, is that this change has no documentation. Currently load-env-xxx just loads an environment. Pretty self-explanatory. Making it do more than that, without documentation, feels a bit "hackish". (IMHO, the documentation can be as simple as implementing `load-env-xxx -h|--help`.)

Yes, you can amend and force push.
