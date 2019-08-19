From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.10.0 -> 3.11.0
Date: Mon, 19 Aug 2019 17:34:32 +0000
Message-ID: <66951.r276707983@nixpkgs.nixlore.dev>
In-Reply-To: <66951@nixpkgs.nixlore.dev>
References: <66951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66951#pullrequestreview-276707983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executables seem to work.
leaf package

still get odd error, but not enough willpower to fix it:
```
[nix-shell:~/.cache/nix-review/pr-66951]$ ./results/piwik/bin/matomo-console --help

The configuration file {/nix/store/lwhdn3nm736z7mf2l847r4x9jvn93f14-matomo-3.11.0/share/config/config.ini.php} has not been found or could not be read.
 » Please check that /nix/store/lwhdn3nm736z7mf2l847r4x9jvn93f14-matomo-3.11.0/share/config/config.ini.php is readable by the user 'jon'.
```
but the file is readable...
```
[nix-shell:~/.cache/nix-review/pr-66951]$ ls -lg ./results/piwik/share/config/global.ini.php
.r-xr-xr-x 48k root root 31 Dec  1969 ./results/piwik/share/config/global.ini.php
```
piwik was the old name, i believe they are alias'ed

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
