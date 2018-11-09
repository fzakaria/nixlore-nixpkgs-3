From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: set to umask to 0077
Date: Fri, 09 Nov 2018 13:04:19 +0000
Message-ID: <49840.c437353508@nixpkgs.nixlore.dev>
In-Reply-To: <49840@nixpkgs.nixlore.dev>
References: <49840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49840#issuecomment-437353508
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get it to work with the systemd UMask setting. If I set `UMask=0077` or `UMask=0007` in the service config, then the service script fails with `Permission denied` when it tries to write the backup. I do not understand why it behaves different to setting the umask directly in the shell script.
