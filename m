From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timesyncd: run migration even if stateVersion is unset
Date: Mon, 19 Aug 2019 21:25:33 +0000
Message-ID: <66982.c522760160@nixpkgs.nixlore.dev>
In-Reply-To: <66982@nixpkgs.nixlore.dev>
References: <66982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66982#issuecomment-522760160
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real solution might be to change the condition to something like `mkIf (lib.versionAtLeast "242" config.systemd.package.version)`, which should allow rollbacks too

This way people don't need to set `stateVersion` at all
