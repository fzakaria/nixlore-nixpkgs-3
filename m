From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Mon, 28 Aug 2017 00:30:19 +0000
Message-ID: <28621.c325234973@nixpkgs.nixlore.dev>
In-Reply-To: <28621@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#issuecomment-325234973
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, besides the issue with fuse that @fpletz mentioned

We already have quite some repetition in the service module. This should be replaced with one abstract ipfs service from which the concrete services derive their character (`systemd.services.ipfs-offline` `systemd.services.ipfs-norouting` `systemd.services.ipfs` etc.)

Edit: :arrow_double_up: at some point, not necessarily in this PR
