From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: overall update
Date: Tue, 13 Jan 2015 14:33:45 +0000
Message-ID: <5727.c69752162@nixpkgs.nixlore.dev>
In-Reply-To: <5727@nixpkgs.nixlore.dev>
References: <5727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5727#issuecomment-69752162
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a rule, we cannot merge anything that breaks Nixpkgs evaluation. You can test whether your patch evaluates by running `nix-env -f /path/to/your/nixpkgs -qaP -A rPackages | tail -1`. If that succeeds, then it can be merged. The build tests are supposed to determine how many packages were fixed/broken, but this is something I do mostly for my own pleasure.
