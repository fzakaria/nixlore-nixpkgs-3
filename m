From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: change default superuser
Date: Mon, 05 Sep 2016 12:13:39 +0000
Message-ID: <18144.c244732757@nixpkgs.nixlore.dev>
In-Reply-To: <18144@nixpkgs.nixlore.dev>
References: <18144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18144#issuecomment-244732757
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please test it :)

So, when you `initdb -U postgres`, you can no more `psql -d postgres` because user root (who runs `postStart`) is no more created. Probably `psql -U postgres -d postgres` should work, but this will be redundant.

I guess edlostra's solution is the only needed solution, but _requires_ to set `system.stateVersion` for fresh deployments.
