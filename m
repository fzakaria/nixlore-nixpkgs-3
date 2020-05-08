From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Fri, 08 May 2020 12:02:06 +0000
Message-ID: <86242.c625782360@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-625782360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this upgrade my local IPFS instance tells me it requires repo migrations and we don't seem to handle that yet.

```
● ipfs-init.service - IPFS Initializer
     Loaded: loaded (/nix/store/z6bg2vgg8q4qp3j72bw3ykjscmygcpd0-unit-ipfs-init.service/ipfs-init.service; linked; vendor preset: enabled)
     Active: failed (Result: exit-code) since Fri 2020-05-08 13:51:18 CEST; 7min ago
    Process: 19520 ExecStart=/nix/store/hgw4ll6kfpw8cwdxs0flcyd22mars268-unit-script-ipfs-init-start (code=exited, status=1/FAILURE)
   Main PID: 19520 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 15ms

May 08 13:51:18 gaia systemd[1]: Starting IPFS Initializer...
May 08 13:51:18 gaia hgw4ll6kfpw8cwdxs0flcyd22mars268-unit-script-ipfs-init-start[19521]: Error: ipfs repo needs migration
May 08 13:51:18 gaia systemd[1]: ipfs-init.service: Main process exited, code=exited, status=1/FAILURE
May 08 13:51:18 gaia systemd[1]: ipfs-init.service: Failed with result 'exit-code'.
May 08 13:51:18 gaia systemd[1]: Failed to start IPFS Initializer.
May 08 13:51:19 gaia systemd[1]: ipfs-init.service: Start request repeated too quickly.
May 08 13:51:19 gaia systemd[1]: ipfs-init.service: Failed with result 'exit-code'.
May 08 13:51:19 gaia systemd[1]: Failed to start IPFS Initializer.
```

The 0.5.0 release note say the following:

```
Repo Migrations

IPFS uses repo migrations to make structural changes to the "repo" (the config, data storage, etc.) on upgrade.

This release includes two very simple repo migrations: a config migration to ensure that the config contains working bootstrap nodes and a keystore migration to base32 encode all key filenames.

In general, migrations should not require significant manual intervention. However, you should be aware of migrations and plan for them.

    If you update go-ipfs with ipfs update, ipfs update will run the migration for you. Note: ipfs update will refuse to run the migrations while ipfs itself is running.
    If you start the ipfs daemon with ipfs daemon --migrate, ipfs will migrate your repo for you on start.

Otherwise, if you want more control over the repo migration process, you can manually install and run the repo migration tool.
```

Also it seems somewhat tricky:

```
$ ipfs daemon --migrate
Initializing daemon...
go-ipfs version: 0.5.0
Repo version: 9
System version: amd64/linux
Golang version: go1.14.2
Found outdated fs-repo, migrations need to be run.
  => Looking for suitable fs-repo-migrations binary.
  => None found, downloading.
The migrations of fs-repo failed:
  no fs-repo-migration binary found for version 9: failed to check migrations version: fork/exec /tmp/go-ipfs-migrate435794195/fs-repo-migrations: no such file or directory
If you think this is a bug, please file an issue and include this whole log output.
  https://github.com/ipfs/fs-repo-migrations

Error: no fs-repo-migration binary found for version 9: failed to check migrations version: fork/exec /tmp/go-ipfs-migrate435794195/fs-repo-migrations: no such file or directory
```

The `ipfs-migrator` package is also not quite intuitive:

```
$ ipfs-update 
NAME:
   ipfs-update - update ipfs

USAGE:
   ipfs-update [global options] command [command options] [arguments...]
   
VERSION:
   0.1.0
   
COMMANDS:
   versions	print out all available versions
   version	print out currently installed version
   install	install a version of ipfs
   stash	stashes copy of currently installed ipfs binary
   revert	revert to previously installed version of ipfs
   fetch	fetch a given (default: latest) version of ipfs
   help, h	Shows a list of commands or help for one command
   
GLOBAL OPTIONS:
   --verbose		print verbose output
   --help, -h		show help
   --version, -v	print the version
```

How did y'all solve that?
