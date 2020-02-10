From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC]: nixos/opendkim: umask, extraConfig options
Date: Mon, 10 Feb 2020 12:19:08 +0000
Message-ID: <78126.r355892896@nixpkgs.nixlore.dev>
In-Reply-To: <78126@nixpkgs.nixlore.dev>
References: <78126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78126#pullrequestreview-355892896
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works and I'm in favor of this change.

I also wonder if UMask should perhaps be set to 0002 by default? The socket is owned by `opendkim:opendkim`, so 0022 is not really a useful default for other processes to use opendkim as intended.

Beyond this PR, I would welcome a setting to integrate with postfix directly, like [what rspamd does](https://github.com/NixOS/nixpkgs/blob/c496b1b102457d0d7403a200087e4d3b5de0280c/nixos/modules/services/mail/rspamd.nix#L325). Fiddling with socket paths and permissions isn't ideal.

Reviewed-by: Valodim <Valodim@users.noreply.github.com>
