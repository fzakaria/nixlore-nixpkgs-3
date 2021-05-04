From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: Don't have restart=always by default, can cause issues with letsencrypt ratelimits
Date: Tue, 04 May 2021 19:14:36 +0000
Message-ID: <68415.c832180185@nixpkgs.nixlore.dev>
In-Reply-To: <68415@nixpkgs.nixlore.dev>
References: <68415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68415#issuecomment-832180185
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed now @arianvp, correct me if I'm wrong.  2 weeks after your last comment I made a change to the way nginx depends on ACME by creating a standalone [reload service](https://github.com/NixOS/nixpkgs/blob/4e55c8bc6703699a016093e9bf745bd713bcdfba/nixos/modules/services/web-servers/nginx/default.nix#L869) and made the actual nginx.service depend on the appropriate `acme-finished-${certName}.target`s for the configured vhosts. This means that restarting nginx does not cause renewals, and thus solves this issue. I'll let you decide if this issue can be closed.
