From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: add NIX_CHROOTENV_PATH, use UnionFS instead of bind mounts
Date: Thu, 28 Dec 2017 22:28:18 +0000
Message-ID: <33140.c354367809@nixpkgs.nixlore.dev>
In-Reply-To: <33140@nixpkgs.nixlore.dev>
References: <33140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33140#issuecomment-354367809
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OverlayFS is not an option: it doesn't allow to write in lower directory (which would be `/` ), and it also requires to have an empty directory in the same file system as upper directory (which we probably could get around by having an empty derivation, but Nix store is read-only).

But UnionFS implemented on top of FUSE is an option.
