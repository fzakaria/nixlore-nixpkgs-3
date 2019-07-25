From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Thu, 25 Jul 2019 15:20:21 +0000
Message-ID: <63799.c515087838@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-515087838
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien 
> I could use mkDefault for users but I think this would be an ugly workaround.

seems it is the simplest solution. We can also introduce `internal` option in `postgresql.nix` module, which enables user only. This is slightly more invasive, but removes duplication.
