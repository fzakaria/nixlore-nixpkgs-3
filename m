From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Fri, 28 Aug 2020 13:47:58 +0000
Message-ID: <87268.c682584853@nixpkgs.nixlore.dev>
In-Reply-To: <87268@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#issuecomment-682584853
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that using `stateVersion` is the most practical solution if we don't want to migrate containers automatically. We could issue a warning if you try to enable nixos-containers *and* podman *and* `stateVersion` < 20.09.
