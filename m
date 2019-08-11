From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Sun, 11 Aug 2019 01:10:54 +0000
Message-ID: <63799.rc312719654@nixpkgs.nixlore.dev>
In-Reply-To: <63799.rc311542236@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.rc311542236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r312719654
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -0,0 +1,83 @@
> [...]
> +        directory = walBackupDir;
> +      };
> +    };
> +
> +    testScript = ''
> +      # make an initial base backup
> +      $machine->waitForUnit('postgresql');
> +      $machine->waitForUnit('postgresql-wal-receiver-main');

I've added the suggested delay and amended.

I couldn't reproduce the timing issue with pg 9.4 on my machine in the first place.
Could you confirm that this solves the issue on yours?
