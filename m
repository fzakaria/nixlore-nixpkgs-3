From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partition-manager: 3.0.1 -> 3.3.1
Date: Tue, 22 May 2018 07:35:17 +0000
Message-ID: <40895.c390892200@nixpkgs.nixlore.dev>
In-Reply-To: <40895@nixpkgs.nixlore.dev>
References: <40895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40895#issuecomment-390892200
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as we can't (or shouldn't) drop `wrapGAppsHook` (which was added in favor of the KDE hooks in the commit I linked above).
When removing this hook from `nativeBuildInputs` the following happens:

```
kf5.kxmlgui: cannot find .rc file "partitionmanagerui.rc" for component "partitionmanager"
"Using backend plugin: pmlibpartedbackendplugin (1)"
"Scanning devices..."
getting smart status failed for  "/dev/nvme0n1" :  Operation not supported
blkid: unknown file system type  ""  on  "/dev/nvme0n1p1"
"Device found: Unknown"
"Partition ‘/dev/nvme0n1p3’ is not properly aligned (last sector: 1000215182, modulo: 655)."
"Scan finished."
[1]    17597 segmentation fault  sudo ./result/bin/partitionmanager
```

This happens even when using `sudo` (although `partition-manager` supports a restricted non-sudo mode). After looking at the shell script in `pkgs/build-support/setup-hook/wrap-gapps-hook.sh` it seems as it also sets variables like `XDG_DATA_DIRS`. If I get the code correctly the hook can be used for non-Gnome apps as done in be7b7d9 for most of the KDE apps.

Unfortunately I don't know too much about the wrappers, so unless you have an idea how to simplify this I'd suggest to keep it for now as this repairs the build at least and makes the package functional again :-)
