From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Use a patched QEMU for testing
Date: Thu, 17 Nov 2016 17:01:31 +0000
Message-ID: <20500.c261304500@nixpkgs.nixlore.dev>
In-Reply-To: <20500@nixpkgs.nixlore.dev>
References: <20500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20500#issuecomment-261304500
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Also, there is another option to fix this in a generic way, which I forgot above: Use seccomp to force st_uid/st_gid to be 0 on `*stat()` in NixOS/nix#1131. The problem however is that this is more complicated, because we need to do this only for `stat()` calls on store paths, so implementing this for `fstat()` will be challenging.
