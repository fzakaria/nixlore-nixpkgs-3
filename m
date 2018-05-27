From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Sun, 27 May 2018 12:28:48 +0000
Message-ID: <40355.c392327540@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-392327540
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nix 1.12, this lock was never acquired. So it was not a problem that
the `/nix/var/nix/db` was mounted `ro`
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/containers.nix#L129

However, acquiring the lock throws an `EROFS (Read only file system)`,
However, in Nix 2.0, the following patch was introduced:
https://github.com/NixOS/nix/commit/9bdd949cfdc9e49f1e01460a2a73215cac3ec904

Previously, the function would return on `EROFS`, but now the exception is actually raised...  So this seems to be an issue with `nix 2.0` not working with a readonly `db` folder.
