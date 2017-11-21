From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document Postgresql upgrade
Date: Tue, 21 Nov 2017 17:34:21 +0000
Message-ID: <7454.c346102524@nixpkgs.nixlore.dev>
In-Reply-To: <7454@nixpkgs.nixlore.dev>
References: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-346102524
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I found out why `pg_dumpall` wasn't working for me, like I mentioned in https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-190701873.

It seems to be due to this line in the Hydra module:

https://github.com/NixOS/nixpkgs/blob/54a4b77caa17113f317c76984434c3545cf7e741/nixos/modules/services/continuous-integration/hydra/default.nix#L417

If I change the mapping to `hydra-users root root` then the `pg_dumpall` command works fine.

But I'm not exactly sure what are the implications of doing this, or why `root` was mapped to `hydra` in the first place...
