From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: 0.5.13 -> 0.5.17
Date: Fri, 15 Jun 2018 00:54:20 +0000
Message-ID: <41777.c397481769@nixpkgs.nixlore.dev>
In-Reply-To: <41777@nixpkgs.nixlore.dev>
References: <41777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41777#issuecomment-397481769
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflicting patch used to remove update notifications and "check for updates" functionality. Upstream now exposes `--without-update` flag that can be used to the same effect. We should wrap `rambox` executable via `wrapProgram` so that `--without-update` flag is always passed.
