From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Borg Backup does not play nice with rclone-mounted repositories
Date: Sat, 11 Jul 2020 22:49:25 +0000
Message-ID: <84484.c657142245@nixpkgs.nixlore.dev>
In-Reply-To: <84484@nixpkgs.nixlore.dev>
References: <84484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84484#issuecomment-657142245
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the solution is to add `systemd.services.borgbackup-job-rootBackup.after = [ "mount-rclone.service" ]`, where `mount-rclone.service` is the name of the systemd service that mounts your destination using rclone.
