From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sun, 05 May 2019 08:25:04 +0000
Message-ID: <60365.c489402934@nixpkgs.nixlore.dev>
In-Reply-To: <60365@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#issuecomment-489402934
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this: by default we don't warn for every identical-content collision, but if there were any, at the end we print a single message saying something like "Note: there were N collisions with identical file content, if you want to see them set environment.warnForIdenticalContentCollisions=true".

> Should we then have NixOS tests to test these don't occur? That obviously raises the question what packages to include.

We could make buildEnv produce a secondary output that includes a file with collision information (e.g. a file with all collision messages) and tests could check that. This would be better than invoking `buildEnv` with `ignoreCollisions=false` because the test can make more informative errors/warnings (not sure what infrastructure for collecting such info is available).
