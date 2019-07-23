From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Tue, 23 Jul 2019 20:30:33 +0000
Message-ID: <63799.rc306518539@nixpkgs.nixlore.dev>
In-Reply-To: <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306518539
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
> @@ -0,0 +1,210 @@
> [...]
> +          When the replication client of <command>pg_receivewal</command> is configured on the server as a synchronous standby,
> +          then using a replication slot will report the flush position to the server, but only when a WAL file is closed.
> +          Therefore, that configuration will cause transactions on the primary to wait for a long time and effectively not work satisfactorily.
> +          The option <option>synchronous</option> must be specified in addition to make this work correctly.
> +        '';
> +      };
> +
> +      synchronous = mkOption {

I had to look into [source](https://git.postgresql.org/gitweb/?p=postgresql.git;a=blobdiff;f=src/bin/pg_basebackup/pg_receivewal.c;h=d801ea07fc8e421f88a0de31ee400fb5b7d880d0;hp=888ae6c571902be4c9f91fec1587aee8acafc87c;hb=5f3971291fc231bb65a38198b1bcb1c29ef63108;hpb=b7f3eb31405f1dbbf086e5a8f88569a6dc85157a) to understand why `noSync != !synchronous`

What do you think about making tristate option?
```
synchronous = mkOption {
  type = types.enum [ "synchronous" "fsync" "no-sync" ];
  default = "synchronous";
  description = ''
    Whether WAL is received synchronous with WAL generation. Possible options:

    </para><para><ul>
    <li><literal>"synchronous"</literal>: flush the WAL data to disk immediately after it has been received,
          and send a status packet back to server immediately after flushing, regardless of
          <option>statusInterval</option>. Requires server configured in synchronous standby mode</li>
    <li><literal>"fsync"</literal>: just flush the WAL data to disk immediately after it has been received</li>
    <li><literal>"no-sync"</literal>: do not even flush the WAL data to disk. This is fastest, but unsafe: 
          operating system crash can leave the WAL segments corrupt (requires PostgreSQL 11+).</li>
    </ul>
  '';
}
```
