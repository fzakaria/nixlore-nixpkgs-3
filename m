From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Sun, 20 Oct 2024 23:30:09 +0000
Message-ID: <30348.c2425288117@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-2425288117
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered too. After I adding a systemd mount unit:
```
[Unit]
After=var-cache-jfs.mount minio.service
Description=Juicefs

[Mount]
Environment=AWS_DEFAULT_REGION=ap-east-1
Options=_netdev,allow_other,writeback_cache
Type=juicefs
What=postgres://juice:3b@/juicemeta?host=/var/run/postgresql/
Where=/share


[Install]
WantedBy=remote-fs.target multi-user.target
```
Then I need to waitting for 25s to enter machine. And the mount unit itself seems works well.
