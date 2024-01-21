From: "koppor" <koppor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Sun, 21 Jan 2024 12:24:51 +0000
Message-ID: <74281.c1902612699@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-1902612699
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the googlers who land here, because the cannot boot at all. (For me, it was changing the file system of an ext4 partition to f2fs. Then I could not boot)

1. Log in into rescue mode using the root password
2. `cd /etc`
3. `mv fstab fstab.old`
4. Follow the symlinks of `fstab` and copy that file as `fstab`
   - `ls -la /etc/static/fstab`
   - Check that link. Let is be `X`
   - `cp X fstab`
5. Edit `fstab` according to your needs. E.g., remove the non-mountable drives
6. Make fstab immutable `chattr +i fstab`
7. Reboot. If it does not work, go back to step 5.
8. Make fstab mutable again: `chattr -i fstab`
9. Boot into nix and try to fix the issue. Maybe using the hint above - https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-1646272631
