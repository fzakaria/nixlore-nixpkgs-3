From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services/printing/cupsd.nix is broken: fails to wire in (correctly installed) ghostscript
Date: Mon, 23 Jan 2017 15:54:22 +0000
Message-ID: <22062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22062
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Jan 23 18:39:29 andromedae cupsd[26324]: 3 filters for job:
Jan 23 18:39:29 andromedae cupsd[26324]: pdftopdf (application/pdf to application/vnd.cups-pdf,
 cost 66)
Jan 23 18:39:29 andromedae cupsd[26324]: gstoraster (application/vnd.cups-pdf to application/vn
d.cups-raster, cost 99)
Jan 23 18:39:29 andromedae cupsd[26324]: hpcups (application/vnd.cups-raster to printer/SD, cos
t 0)
...
Jan 23 18:39:30 andromedae cupsd[26324]: PID 26822 (/nix/store/93wbhp1pz4x7pfli3rnkijnyagdpdccg
-cups-progs/lib/cups/filter/pdftopdf) exited with no errors.
...
Jan 23 18:39:30 andromedae cupsd[26324]: Ghostscript command line: gs -dQUIET -dPARANOIDSAFER -
dNOPAUSE -dBATCH -dNOINTERPOLATE -dNOMEDIAATTRS -sstdout=%stderr -sOutputFile=%stdout -sDEVICE=
cups -sMediaType=Plain -sOutputType=0 -r600x600 -dMediaPosition=7 -dDEVICEWIDTHPOINTS=595 -dDEV
ICEHEIGHTPOINTS=841 -dcupsBitsPerColor=1 -dcupsColorOrder=0 -dcupsColorSpace=3 -dcupsRowCount=1
 -dcupsRowStep=2 -dcupsInteger0=26 -scupsPageSizeName=A4 -I/nix/store/nwdrn3sidwqzbdxzm3kgp4djc
dqc0l7g-cups-2.1.4/share/cups/fonts -c \'<</.HWMargins[18.000000 14.000000 18.000000 14.000000]
 /Margins[0 0]>>setpagedevice\' -f -_
...
Jan 23 18:39:30 andromedae cupsd[26324]: envp[32]=\"PATH=/nix/store/3al38ybllhnlckcjv1p35lm8cq0
rhz55-coreutils-8.26/bin:/nix/store/rmrkgnkdghahq7kjr1p1isv3d88npkb7-gnused-4.3/bin:/nix/store/
459ss5fhrbz8299h90pdpqpnb03v4y01-bc-1.06/bin:/nix/store/a3khm6g2lqp13a08r7y064dl5ysyrx08-gawk-4
.1.3/bin:/nix/store/hq2xb24mnwczmf6qsxn9cvvi3n95cnw3-gnugrep-2.27/bin:/nix/store/gi2qk4pimynjhv
pjqa8fh2wi28fffk6g-which-2.21/bin:/nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/lib/cu
ps/filter:/nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/bin\"
Jan 23 18:39:30 andromedae cupsd[26324]: envp[33]=\"AUTH_INFO_REQUIRED=username,password\"
Jan 23 18:39:30 andromedae cupsd[26324]: envp[34]=\"PRINTER_STATE_REASONS=none\"
Jan 23 18:39:30 andromedae cupsd[26324]: gs: No such file or directory
Jan 23 18:39:30 andromedae cupsd[26324]: PID 26823 (/nix/store/93wbhp1pz4x7pfli3rnkijnyagdpdccg
-cups-progs/lib/cups/filter/gstoraster) stopped with status 1.
```
### Steps to reproduce
In `/etc/configuration.nix`:
```
  services.printing = {
    enable = true;
    drivers = [ pkgs.hplip ];
  };
```
## Technical details

* System: 17.03.git.4a662e5 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03.git.4a662e5206"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22062
