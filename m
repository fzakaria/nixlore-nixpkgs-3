From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS umount errors during shutdown
Date: Mon, 11 Feb 2019 07:36:54 +0000
Message-ID: <34616.c462239232@nixpkgs.nixlore.dev>
In-Reply-To: <34616@nixpkgs.nixlore.dev>
References: <34616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34616#issuecomment-462239232
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked on a virtual machine
```
фев 11 10:31:13 nixos-local systemd[1]: Unmounting /var/lib/mysql/ibdata...
фев 11 10:31:13 nixos-local systemd[1]: Unmounting /var/lib/mysql/iblogs...
...
фев 11 10:31:13 nixos-local systemd[1]: Unmounted /var/lib/mysql/ibdata.
фев 11 10:31:13 nixos-local systemd[1]: Unmounted /var/lib/mysql/iblogs.
...
фев 11 10:31:13 nixos-local systemd[1]: Unmounting /var/lib/mysql...
...
фев 11 10:31:13 nixos-local systemd[1]: Unmounted /var/lib/mysql.
фев 11 10:31:13 nixos-local systemd[1]: Unmounting /var...
фев 11 10:31:13 nixos-local umount[25261]: umount: /var: target is busy.
фев 11 10:31:13 nixos-local systemd[1]: var.mount: Mount process exited, code=exited status=32
фев 11 10:31:13 nixos-local systemd[1]: Failed unmounting /var.
фев 11 10:31:13 nixos-local systemd[1]: Reached target Unmount All Filesystems.
```
/var/lib/mysql normally unmount
