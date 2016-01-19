From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 14:11:06 +0000
Message-ID: <12474.c172864492@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172864492
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming this is really needed, we shouldn't implement our own `env` but either have a tiny package that copies `env` from coreutils, or put `env` in a separate output of coreutils. Having `/usr/bin/env` differ from the one in coreutils is going to give lots of confusion/breakage.

However, given that this is probably a fairly special use case, it may be better to override `/usr/bin/env` in your own configurations by doing something like `system.activationScripts.usrbinenv = mkForce "..."`.
