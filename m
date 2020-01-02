From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useOSProber fails to detect (LVM-installed) OSes
Date: Thu, 02 Jan 2020 19:54:46 +0000
Message-ID: <76690.c570323465@nixpkgs.nixlore.dev>
In-Reply-To: <76690@nixpkgs.nixlore.dev>
References: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690#issuecomment-570323465
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I might have figured out the problem. `install-grub.pl` calls `30_os-prober`, which calls `os-prober`, which calls `.os-prober-wrapped`, which, at one point, calls `lvs`.
```bash
# Also detect OSes on LVM volumes (assumes LVM is active)
if type lvs >/dev/null 2>&1; then
	echo "$(LVM_SUPPRESS_FD_WARNINGS=1 log_output lvs --noheadings --separator : -o vg_name,lv_name |
		sed "s|-|--|g;s|^[[:space:]]*\(.*\):\(.*\)$|/dev/mapper/\1-\2|")"
fi
```
If `lvs` is missing, the script continues to run without showing any errors, which is what is happening in this case. The problem can be reproduced in an interactive shell using `--pure`.

Replacing `lvs` with a hard-coded path makes OS probing work, although there are a lot of error messages about "Internal error: unreleased memory pool(s) found".

There may also be similar problems with `log-output`, `dmraid`, `udevadm`, and `udevinfo`.
