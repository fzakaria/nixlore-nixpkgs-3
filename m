From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Wed, 15 Feb 2023 16:14:20 +0000
Message-ID: <72970.c1431622731@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1431622731
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oddly I am actually still running into the original issue even on unstable. If I add the following:
> 
> ```nix
>     fileSystems."/data" = {
>       device = "/dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1";
>       fsType = "bcachefs";
>     };
> ```
> 
> Then systemd times out with `Timed out waiting for device /dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1` and then fails to boot.

same here. it sounds like we're waiting on https://github.com/systemd/systemd/issues/8234 ?

i see the `bcachefs.sh` workaround has been abandoned.
