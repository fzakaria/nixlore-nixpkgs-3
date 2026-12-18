From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: harden systemd service
Date: Fri, 18 Dec 2026 10:25:06 +0000
Message-ID: <597663.r6408742211@nixpkgs.nixlore.dev>
In-Reply-To: <597663@nixpkgs.nixlore.dev>
References: <597663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597663#pullrequestreview-6408742211
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Note that nixosTests.man leaves documentation.man.cache.generateAtRuntime at its default (false), so the nixpkgs-review run didn't actually exercise systemd.services.mandb or the new hardening.

Would you consider adding a node with `generateAtRuntime = true` node, so this service is verified by the VM test?
