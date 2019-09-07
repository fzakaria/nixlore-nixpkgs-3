From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Sat, 07 Sep 2019 20:30:02 +0000
Message-ID: <65069.c529144575@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-529144575
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks very promising. ccpd is running and listening on the right ports, you have the /dev/usb/lbp3050 symlink and the message from captstatusui is one that I have never seen and seems more advanced than what I got.

One issue I have with your script is that it goes quite fast, and you may be missing failures at some stages. For example, the journalctl information that you obtained is heavily truncated. It stops right after starting the filters
```
Sep 07 17:53:50 nixos cupsd[3061]: LBP3050 root 25 [07/Sep/2019:17:53:50 +0700] total 0 - localhost setup-printer.sh - -
Sep 07 17:53:50 nixos cupsd[3061]: Adding start banner page "none".
Sep 07 17:53:50 nixos cupsd[3061]: Queued on "LBP3050" by "root".
Sep 07 17:53:50 nixos cupsd[3061]: REQUEST localhost - - "POST /printers/LBP3050 HTTP/1.1" 200 334 Create-Job successful-ok
Sep 07 17:53:50 nixos cupsd[3061]: File of type application/x-shell queued by "root".
Sep 07 17:53:50 nixos cupsd[3061]: Adding end banner page "none".
Sep 07 17:53:50 nixos cupsd[3061]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/texttopdf (PID 3113)
Sep 07 17:53:50 nixos cupsd[3061]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/pdftopdf (PID 3114)
Sep 07 17:53:50 nixos cupsd[3061]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/pdftops (PID 3115)
Sep 07 17:53:50 nixos cupsd[3061]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/pstocapt3 (PID 3116)
Sep 07 17:53:50 nixos cupsd[3061]: Started backend /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/backend/ccp (PID 3117)
```
Looking at the previous cups session (also included in the logs) I can see
```
Sep 07 17:43:18 nixos cupsd[2738]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/texttopdf (PID 2767)
Sep 07 17:43:18 nixos cupsd[2738]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/pdftopdf (PID 2768)
Sep 07 17:43:18 nixos cupsd[2738]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/pdftops (PID 2769)
Sep 07 17:43:18 nixos cupsd[2738]: Started filter /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/filter/pstocapt3 (PID 2770)
Sep 07 17:43:18 nixos cupsd[2738]: Started backend /nix/store/hvp542pjmhz1zsx7cys5kjl4l1yb9dcw-cups-progs/lib/cups/backend/ccp (PID 2771)
Sep 07 17:43:18 nixos cupsd[2738]: REQUEST localhost - - "POST /printers/LBP3050 HTTP/1.1" 200 570 Send-Document successful-ok
Sep 07 17:43:49 nixos cupsd[2738]: Saving job.cache...
Sep 07 17:44:20 nixos cupsd[2738]: Can\'t connect to CCPD: Connection refused
Sep 07 17:44:20 nixos cupsd[2738]: send_data error, no ccpd connection, exit
Sep 07 17:44:20 nixos cupsd[2738]: ccp send_data error, exit
Sep 07 17:44:20 nixos cupsd[2738]: Hint: Try setting the LogLevel to "debug" to find out more.
Sep 07 17:44:20 nixos cupsd[2738]: LBP3050 root 25 [07/Sep/2019:17:44:20 +0700] total 0 - localhost setup-printer.sh - -
Sep 07 17:44:20 nixos cupsd[2738]: Backend returned status 1 (failed)
Sep 07 17:44:20 nixos cupsd[2738]: Printer stopped due to backend errors; please consult the syslog file for details.
```
which means that all the filters started, but the backend (ccp) failed, being incapable of connecting to ccpd.

This issue should be solved now (it works for me here), so I guess you either have an old ccpd running (these processes are incredibly hard to kill) or you did not allow enough time for ccpd to start.

## killing ccpd

To kill it, use `ps`
```
$ ps axu | grep ccpd
layus    7492  0.0  0.0 129016  2412 pts/0    S+   21:44   0:00 grep --color=auto ccpd
root     22520  0.0  0.0  88092  3568 ?        Rs   sep06   1:38 ccpd
root     22521  0.0  0.0      0     0 ?        Z    sep06   0:18 [ccpd] <defunct>
```
and then force kill anything related to ccpd with `sudo kill -9`
```
$ sudo kill -9 22520 22521
```
You should really kill manually all old ccpd before making a new attempt.

### testing ccpd connection

To test that the server is reachable, you can use telnet:
```
echo "" | telnet 127.0.01 59787
Trying 127.0.0.1...
Connected to 127.0.01.
Escape character is '^]'.
Connection closed by foreign host.
```
telnet is quite explicit on failure:
```
echo "" | telnet 127.0.01 98765
Trying 127.0.0.1...
telnet: Unable to connect to remote host: Connection refused
```
### testing cups filters + backend manually

You can debug printing issues manually by running the cups filters in a custom script
```
cups_path=/etc/cups/path/lib/cups
export PATH=$cups_path/filter:$cups_path/backend:$PATH
# here the name is the queue name. Check that this file exists
export PPD=/etc/cups/ppd/LBP3050.ppd
export FINAL_CONTENT_TYPE=application/vnd.cups-postscript

texttopdf 1 me '' 1 '' <./setup-printer.sh >texttopdf-out.pdf
pdftopdf  1 me '' 1 '' <texttopdf-out.pdf  >pdftopdf-out.pdf
pdftops   1 me '' 1 '' <pdftopdf-out.pdf   >pdftops-out.ps
pstocapt3 1 me '' 1 '' <pdftops-out.ps     >pstocapt3-out.capt
ccp       1 me '' 1 '' <pstocapt3-out.capt
```
You should see the same error message by running this script as the one printed in cups logs.

you can inspect the `*-out.{pdf,ps}` files to see that everything went well. `pstocapt3-out.capt` should be a binary blob. You should not recognize any text in there. In particular I had ghostscript debug output in there, and that was plain wrong.

You need not be root to run this.

### Other worries/issues.

I am a bit surprised that the owner of /dev/usb/lbp3050 is set to root:root but this is just a world readable symlink. What are the permissions and owners of /dev/bus/usb/001/006 ?

The correct order seems to be
1. Start printer
2. Plug in printer
3. Start ccpd
4. try to print

Calling ccpdadmin may require a ccpd restart to take the new configuration. Try not calling ccpdadmin when the setup is correct.

If you are willing to give even more help, you can run ccp manually, with strace, like this: `sudo strace -ff -s 1000 ccpd |& tee ccpd.log` and then run the last two printing steps (pstocapt3 & ccp) with strace too. With strace, you need `|&` to pipe the output because it prints everything to stderr, but we want to get stderr and stdout in sync in the logs.
