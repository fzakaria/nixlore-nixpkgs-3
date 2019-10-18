From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor_agent: fix startup error
Date: Fri, 18 Oct 2019 19:00:29 +0000
Message-ID: <71290.r304081410@nixpkgs.nixlore.dev>
In-Reply-To: <71290@nixpkgs.nixlore.dev>
References: <71290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71290#pullrequestreview-304081410
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (python38.cytoolz is broken on master)
diff LGTM
executable is fixed

```
[2 built (4 failed), 144 copied (342.9 MiB), 69.2 MiB DL]
error: build of '/nix/store/466m47fbkqcl76l9w1i2nlqfgggpw73x-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71290
1 package failed to build:
python38Packages.trezor_agent

1 package were build:
python37Packages.trezor_agent
```

```
[nix-shell:~/.cache/nix-review/pr-71290]$ ./results/python37Packages.trezor_agent/bin/trezor-agent --help
usage: trezor-agent [-h] [-v] [--version] [-e CURVE] [--timeout TIMEOUT]
                    [--debug] [--log-file LOG_FILE] [--sock-path SOCK_PATH]
                    [--pin-entry-binary PIN_ENTRY_BINARY]
                    [--passphrase-entry-binary PASSPHRASE_ENTRY_BINARY]
                    [--cache-expiry-seconds CACHE_EXPIRY_SECONDS]
                    [-d | -f | -s | -c | --mosh]
                    identity [ARGUMENT [ARGUMENT ...]]
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
