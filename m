From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin-node cannot start
Date: Thu, 12 Dec 2019 11:31:54 +0000
Message-ID: <70930.c564969479@nixpkgs.nixlore.dev>
In-Reply-To: <70930@nixpkgs.nixlore.dev>
References: <70930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70930#issuecomment-564969479
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This configuration has no perl error but claims that there are no nodes:
```
        services.munin-cron = {
          enable = true;
          hosts = ''
            [${config.networking.hostName}]
            address localhost
          '';
        };
        services.munin-node = {
          enable = true;
          extraAutoPlugins = map (plugin: (/. + "${builtins.unsafeDiscardStringContext pkgs.munin.out}/lib/plugins/${plugin}")) [
            "swap" "threads" "load" "acpi" "proc" "processes" "df"
          ];
        };
```

```
munin-cron.service: Main process exited, code=exited, status=1/FAILURE
munin-cron.service: Failed with result 'exit-code'.
Failed to start batch Munin master programs.
munin-cron.service: Consumed 637ms CPU time, received 100B IP traffic, sent 140B IP traffic.
```

The directory `/etc/munin/plugins/` is empty.
