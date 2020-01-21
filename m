From: "abraunegg" <abraunegg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Tue, 21 Jan 2020 20:51:32 +0000
Message-ID: <77734.c576875651@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-576875651
X-GitHub-Login: abraunegg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given I have absolutely no knowledge of NixOS, please can you keep this in mind when reading below & making your decision as how best to run this under your OS / distribution:

1. If you run 'onedrive' as a 'super user' (eg root) either via cron or systemd, then all the files downloaded from OneDrive will have a UID/GID = this user. The issue here is that 'many' folk run this as a system service (see https://github.com/abraunegg/onedrive/blob/master/docs/USAGE.md#onedrive-service-running-as-a-non-root-user-via-systemd-without-notifications-or-gui). Example - you run as systemd, but configure the `sync_dir` to be `/path/to/my/files` - essentially you will get access / permission issues and problems when attempting to read / write the files.
2. Whilst the binary is installed with root privileges, standard users can run & configure the application as to how they want to 'use it'. Essentially the application 'has' to run as the user that intends to access / use the files. This allows then 'many' users on the same system, at the same time can use the same binary, but with their unique configuration to access OneDrive & sync in the manner that they want.
3. The `~/.config/onedrive` user path serves the following purposes:
    * Storing the 'configuration' file if you want to 'modify' the application defaults (see: https://github.com/abraunegg/onedrive/blob/master/docs/USAGE.md#configuration)
    * Storing the 'application sync cache' data
    * Storing a 'hash' to detect configuration changes
    * Storing the users O2Auth information for accessing the OneDrive service
4.  The config path is configurable via the CLI (or by modifying the systemd / initd scripts) by using `--confdir` - if `~/.config/onedrive`  if not applicable, then store elsewhere, but ensure that the `--confdir` is used at each application runtime.


@ianmjones
> This means the `systemd` services are controlled by the system administrator rather than users.

See above - unless you enable the right user service, then it will cause issues when downloading files as a non super / system admin user.
