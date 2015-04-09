From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printing with hplipWithPlugin fails
Date: Thu, 09 Apr 2015 18:54:06 +0000
Message-ID: <7297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7297
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to set up duplex printing on my HP Laserjet Pro P1606dn printer. Single-sided printing works fine with the generic PCL driver. Unfortunately, duplex printing for this model requires the proprietary binary plugin to work.

I have `services.printing.drivers = [ pkgs.hplipWithPlugin ];` in my `configuration.nix`. Searching online for the errors in the log and I find a lot of hits from people who forgot to install the binary plugin. Is it possible that the plugin is broken in its current state?

Here is the log output from cupsd of one of these failing hplip jobs:
```
Apr 09 12:17:13 hakase cupsd[11198]: [Job ???] Request file type is application/pdf.
Apr 09 12:17:13 hakase cupsd[11198]: REQUEST localhost - - "POST /printers/p1600dn HTTP/1.1" 200 84720 Print-Job successful-ok
Apr 09 12:17:15 hakase hpcups[11498]: prnt/hpcups/HPCupsFilter.cpp 466: m_Job initialization failed with error = 48
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Job stopped due to filter errors; please consult the error_log file for details.
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] The following messages were recorded from 12:17:13 PM to 12:17:16 PM
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Adding start banner page "none".
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Adding end banner page "none".
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] File of type application/pdf queued by "auntieneo".
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] hold_until=0
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Queued on "p1600dn" by "auntieneo".
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] time-at-processing=1428603433
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] 3 filters for job:
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] pdftopdf (application/pdf to application/vnd.cups-pdf, cost 66)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] gstoraster (application/vnd.cups-pdf to application/vnd.cups-raster, cost 99)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] hpcups (application/vnd.cups-raster to printer/p1600dn, cost 0)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] job-sheets=none,none
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] argv[0]="p1600dn"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] argv[1]="4"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] argv[2]="auntieneo"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] argv[3]="https://doc-00-8g-apps-v...i5f5tcu92gp9mnsdug150kr"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] argv[4]="1"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] argv[5]="PageSize=Quarto Collate ColorModel=Gray Duplex=DuplexNoTumble job-uuid=urn:uuid:5bd08187-adf3-3e65-7e74-bb4701c10f9a job-originating-host-name=localhost time-at-creation=1
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] argv[6]="/var/spool/cups/d00004-001"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[0]="PATH=/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups/filter:/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/bin:/nix/store/za6hh09yijy3gws9rh7h6v8d5
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[1]="CUPS_CACHEDIR=/var/cache/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[2]="CUPS_DATADIR=/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/share/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[3]="CUPS_DOCROOT=/nix/store/70h3m4yzay029ixq2vh2a6mhjsvknnjr-cups-1.7.5/share/doc/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[4]="CUPS_FONTPATH=/nix/store/70h3m4yzay029ixq2vh2a6mhjsvknnjr-cups-1.7.5/share/cups/fonts"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[5]="CUPS_REQUESTROOT=/var/spool/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[6]="CUPS_SERVERBIN=/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[7]="CUPS_SERVERROOT=/etc/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[8]="CUPS_STATEDIR=/var/run/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[9]="HOME=/tmp"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[10]="SERVER_ADMIN=root@hakase"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[11]="SOFTWARE=CUPS/1.7.5"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[12]="TMPDIR=/tmp"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[13]="USER=root"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[14]="CUPS_MAX_MESSAGE=2047"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[15]="CUPS_SERVER=/var/run/cups/cups.sock"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[16]="CUPS_ENCRYPTION=IfRequested"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[17]="IPP_PORT=631"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[18]="CHARSET=utf-8"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[19]="LANG=en_US.UTF-8"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[20]="PPD=/etc/cups/ppd/p1600dn.ppd"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[21]="RIP_MAX_CACHE=128m"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[22]="CONTENT_TYPE=application/pdf"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[23]="DEVICE_URI=socket://192.168.0.17"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[24]="PRINTER_INFO=HP LaserJet P1600dn"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[25]="PRINTER_LOCATION=closet"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[26]="PRINTER=p1600dn"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[27]="PRINTER_STATE_REASONS=hplip.plugin-error"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[28]="CUPS_FILETYPE=document"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[29]="FINAL_CONTENT_TYPE=application/vnd.cups-raster"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[30]="AUTH_I****"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Started filter /nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups/filter/pdftopdf (PID 11496)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Started filter /nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups/filter/gstoraster (PID 11497)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Started filter /nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups/filter/hpcups (PID 11498)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Started backend /nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups/backend/socket (PID 11499)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] STATE: +connecting-to-device
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Looking up "192.168.0.17"...
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] hrDeviceDesc="HP LaserJet Professional P1606dn"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] prtGeneralCurrentLocalization type is 5, expected 2!
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] backendWaitLoop(snmp_fd=5, addr=0x7f3c4cd20b88, side_cb=0x7f3c4bb4c308)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] PID 11496 (/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups/filter/pdftopdf) exited with no errors.
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Color Manager: Calibration Mode/Off
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Calling FindDeviceById(cups-p1600dn)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Failed to send: org.freedesktop.DBus.Error.ServiceUnknown:The name org.freedesktop.ColorManager was not provided by any .service files
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Failed to get find device cups-p1600dn
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Calling FindDeviceById(cups-p1600dn)
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Failed to send: org.freedesktop.DBus.Error.ServiceUnknown:The name org.freedesktop.ColorManager was not provided by any .service files
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Failed to get device cups-p1600dn
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Color Manager: no profiles specified in PPD
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Set job-printer-state-message to "Color Manager: no profiles specified in PPD", current level=INFO
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Color Manager: ICC Profile: None
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] Ghostscript command line: gs -dQUIET -dPARANOIDSAFER -dNOPAUSE -dBATCH -dNOINTERPOLATE -sDEVICE=cups -sstdout=%stderr -sOutputFile=%stdout -sMediaType=Plain -sOutputType=0 -dDuplex
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[0]="PATH=/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups/filter:/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/bin:/nix/store/za6hh09yijy3gws9rh7h6v8d5
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[1]="CUPS_CACHEDIR=/var/cache/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[2]="CUPS_DATADIR=/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/share/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[3]="CUPS_DOCROOT=/nix/store/70h3m4yzay029ixq2vh2a6mhjsvknnjr-cups-1.7.5/share/doc/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[4]="CUPS_FONTPATH=/nix/store/70h3m4yzay029ixq2vh2a6mhjsvknnjr-cups-1.7.5/share/cups/fonts"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[5]="CUPS_REQUESTROOT=/var/spool/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[6]="CUPS_SERVERBIN=/nix/store/za6hh09yijy3gws9rh7h6v8d5mf7vqqk-cups-progs/lib/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[7]="CUPS_SERVERROOT=/etc/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[8]="CUPS_STATEDIR=/var/run/cups"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[9]="HOME=/tmp"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[10]="SERVER_ADMIN=root@hakase"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[11]="SOFTWARE=CUPS/1.7.5"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[12]="TMPDIR=/tmp"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[13]="USER=root"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[14]="CUPS_MAX_MESSAGE=2047"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[15]="CUPS_SERVER=/var/run/cups/cups.sock"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[16]="CUPS_ENCRYPTION=IfRequested"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[17]="IPP_PORT=631"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[18]="CHARSET=utf-8"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[19]="LANG=en_US.UTF-8"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[20]="PPD=/etc/cups/ppd/p1600dn.ppd"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[21]="RIP_MAX_CACHE=128m"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[22]="CONTENT_TYPE=application/pdf"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[23]="DEVICE_URI=socket://192.168.0.17"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[24]="PRINTER_INFO=HP LaserJet P1600dn"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[25]="PRINTER_LOCATION=closet"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[26]="PRINTER=p1600dn"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[27]="PRINTER_STATE_REASONS=hplip.plugin-error"
Apr 09 12:17:16 hakase cupsd[11198]: [Job 4] envp[28]="CUPS_FILETYPE=document"
```
If I can get this working, I'll update the wiki for the benefit of any other poor souls with one of these HP printers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7297
