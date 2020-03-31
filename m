From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Tue, 31 Mar 2020 05:10:14 +0000
Message-ID: <83111.c606403394@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-606403394
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy: Very cool :-) Will do a full review later, hopefully before Thursday.

Side note about performance: We could also avoid the call to `realpath()` (which potentially involves several syscalls) for the nginx patch and *only* really do it if we know that `last_modified_time == 1`.
