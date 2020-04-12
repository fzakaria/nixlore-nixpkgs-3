From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Sun, 12 Apr 2020 23:08:02 +0000
Message-ID: <83770.c612689765@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-612689765
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai in either case, `psql` won't connect to one of: either `pg_ctl`-based server or NixOS service-based server. This compile flag also affects `psql`. So our dilemma in fact is: which should be default compilation flag for `psql`? That which supports nixos service and Ubuntu out of box or that which supports `pg_ctl`?

We can make both servers starting, by wrapping one or another. But in any case, local `psql` will require host argument for one of those.
