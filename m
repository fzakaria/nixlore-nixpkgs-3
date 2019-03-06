From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Wed, 06 Mar 2019 21:27:19 +0000
Message-ID: <56904.c470283604@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-470283604
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ journalctl -b -1 | grep -E "(EE|WW)"
Mär 04 07:31:18 terry kernel: DMI: LENOVO 4290A11/4290A11, BIOS 8DET66WW (1.36 ) 10/22/2012
Mär 04 07:31:19 terry kernel: ata1.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
Mär 04 07:31:19 terry kernel: ata1.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
Mär 04 07:31:19 terry kernel: thinkpad_acpi: ThinkPad BIOS 8DET66WW (1.36 ), EC unknown
Mär 04 07:31:21 terry smartd[785]: Device: /dev/sda [SAT], Samsung SSD 850 PRO 256GB, S/N:S251NX0HC00131F, WWN:5-002538-8402a77a3, FW:EXM02B6Q, 256 GB
Mär 04 07:31:21 terry display-manager[844]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mär 04 07:31:21 terry display-manager[844]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Mär 04 07:31:21 terry display-manager[844]: (WW) Falling back to old probe method for cirrus
Mär 04 07:31:21 terry display-manager[844]: (WW) Falling back to old probe method for modesetting
Mär 04 07:31:21 terry display-manager[844]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:31:22 terry display-manager[844]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:31:26 terry display-manager[974]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mär 04 07:31:26 terry display-manager[974]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Mär 04 07:31:26 terry display-manager[974]: (WW) Falling back to old probe method for cirrus
Mär 04 07:31:26 terry display-manager[974]: (WW) Falling back to old probe method for modesetting
Mär 04 07:31:26 terry display-manager[974]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:31:26 terry display-manager[974]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:31:32 terry display-manager[1071]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mär 04 07:31:32 terry display-manager[1071]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Mär 04 07:31:32 terry display-manager[1071]: (WW) Falling back to old probe method for cirrus
Mär 04 07:31:32 terry display-manager[1071]: (WW) Falling back to old probe method for modesetting
Mär 04 07:31:32 terry display-manager[1071]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:31:32 terry display-manager[1071]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:31:40 terry kernel: Hardware name: LENOVO 4290A11/4290A11, BIOS 8DET66WW (1.36 ) 10/22/2012
Mär 04 07:31:40 terry kernel: Hardware name: LENOVO 4290A11/4290A11, BIOS 8DET66WW (1.36 ) 10/22/2012
Mär 04 07:31:40 terry kernel: Hardware name: LENOVO 4290A11/4290A11, BIOS 8DET66WW (1.36 ) 10/22/2012
Mär 04 07:32:26 terry display-manager[1208]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mär 04 07:32:26 terry display-manager[1208]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Mär 04 07:32:26 terry display-manager[1208]: (WW) Falling back to old probe method for cirrus
Mär 04 07:32:26 terry display-manager[1208]: (WW) Falling back to old probe method for modesetting
Mär 04 07:32:26 terry display-manager[1208]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:32:26 terry display-manager[1208]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:32:46 terry display-manager[1281]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mär 04 07:32:46 terry display-manager[1281]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Mär 04 07:32:46 terry display-manager[1281]: (WW) Falling back to old probe method for cirrus
Mär 04 07:32:46 terry display-manager[1281]: (WW) Falling back to old probe method for modesetting
Mär 04 07:32:46 terry display-manager[1281]: > Internal error:   Could not resolve keysym XF86WWAN
Mär 04 07:32:46 terry display-manager[1281]: > Internal error:   Could not resolve keysym XF86WWAN

$ ls /var/log | grep X | wc -l
0
```
