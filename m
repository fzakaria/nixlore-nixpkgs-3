From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Wed, 04 Apr 2018 00:03:07 +0000
Message-ID: <38369.c378437239@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-378437239
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok upgrading to the hash: `49a0ecc49b491c1f1a6f329d3d4fc9cf559b18aa` worked.

However your `postBuild` commands failed. I just copied the `postBuild` commands from https://github.com/NixOS/nixpkgs/blob/b2f53c76f83cbe91bb9c765b7a3aaaa50336d653/nixos/modules/services/databases/postgresql.nix and it worked.

I wonder what does it mean to remove `pg_config,postgres,pg_ctl`? And then copy the `postgres,pg_config,pg_ctl` from the `${pg}`. Why those programs in particular? What about all the other `pg_*` programs? Why are they not also removed and copied?
