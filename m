From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL breaks when dataDir is set
Date: Tue, 28 Mar 2017 12:08:01 +0000
Message-ID: <24400.c289749040@nixpkgs.nixlore.dev>
In-Reply-To: <24400@nixpkgs.nixlore.dev>
References: <24400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24400#issuecomment-289749040
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [this snippet](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/mysql.nix#L195-L200) is the culprit:

```bash
            if ! test -e ${cfg.dataDir}/mysql; then
                mkdir -m 0700 -p ${cfg.dataDir}
                chown -R ${cfg.user} ${cfg.dataDir}
                ${mysql}/bin/mysql_install_db ${mysqldOptions}
                touch /tmp/mysql_init
            fi
```

So basically, if the `dataDir` isn't already set up it calls `mysql_install_db` with the same command-line options as it passes to the main daemon (which makes little sense to me), so `mysql_install_db` gets passed `--pid-file` which breaks it.
