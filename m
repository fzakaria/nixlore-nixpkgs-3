From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 07 Aug 2019 13:06:32 +0000
Message-ID: <63799.rc311542236@nixpkgs.nixlore.dev>
In-Reply-To: <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r311542236
X-GitHub-Login: danbst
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

Pg 9.4 still didn't work. I figured out, that it was because walreceiver polls PG every 5 seconds, and it happens that `stop postgresql` is done during this period "between healthchecks". Timing issue, not sure why it is fine on 9.5+

I see two solutions:
- add 
```
+      # WAL receiver healthchecks PG every 5 seconds, so let's be sure they have connected each other
+      # required only for 9.4
+      $machine->sleep(5);
```
after this line
- or wait until some file occurs in WAL backup dir before stopping PG
