From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only set NIX_ENFORCE_PURITY when NIX_IGNORE_SYMLINK_STORE is unset
Date: Wed, 21 Jan 2015 17:39:06 +0000
Message-ID: <5888.c70883851@nixpkgs.nixlore.dev>
In-Reply-To: <5888@nixpkgs.nixlore.dev>
References: <5888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5888#issuecomment-70883851
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_IGNORE_SYMLINK_STORE` is not passed to builders, so they can't ignore it. I guess they could check if `$(realpath $NIX_STORE) = $NIX_STORE`. However, it's really better to use a bind mount for /nix/store.
