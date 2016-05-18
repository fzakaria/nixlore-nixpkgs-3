From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgis extension doesn't work
Date: Wed, 18 May 2016 08:31:00 +0000
Message-ID: <15512.c219960394@nixpkgs.nixlore.dev>
In-Reply-To: <15512@nixpkgs.nixlore.dev>
References: <15512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15512#issuecomment-219960394
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's working. The problem is still pg_config. In the current version `pg_config --libdir`  points to the postgresql-lib path, in the old working version it pointed to nixos's postgresq-and-plugins which is where the DLLs are. Need to find a way to bring that behavior back in the new split outputs world.
