From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: fix shebang lines for portability
Date: Wed, 16 Sep 2015 07:45:51 +0000
Message-ID: <9509.c140658158@nixpkgs.nixlore.dev>
In-Reply-To: <9509@nixpkgs.nixlore.dev>
References: <9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9509#issuecomment-140658158
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/bin/env` doesn't exist in the `chroot` environment. If those scripts have their shebang line rewritten, then the result cannot depend on `env` but must call the interpreter directly.
