From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH should prioritize user defined packages
Date: Wed, 31 Oct 2018 20:02:36 +0000
Message-ID: <38657.c434828117@nixpkgs.nixlore.dev>
In-Reply-To: <38657@nixpkgs.nixlore.dev>
References: <38657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38657#issuecomment-434828117
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the core issue is just that we always process native build inputs (even default ones) before buildInputs. I think the easiest solution is to just use nativeBuildInputs here. I've opened a PR to fix this in nix-shell:

https://github.com/NixOS/nix/pull/2504
