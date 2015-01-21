From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only set NIX_ENFORCE_PURITY when NIX_IGNORE_SYMLINK_STORE is unset
Date: Wed, 21 Jan 2015 18:44:46 +0000
Message-ID: <5888.c70896082@nixpkgs.nixlore.dev>
In-Reply-To: <5888@nixpkgs.nixlore.dev>
References: <5888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5888#issuecomment-70896082
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case is that I want to use nix on a hosted CI system where I have access to a cache directory to save files between builds, but I'm not allowed to do a bind mount. I'd like to avoid having to copy the nix store between the cache directory and /nix, so I'd like to use a symlink.
