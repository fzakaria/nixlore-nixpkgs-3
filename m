From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Fri, 27 Mar 2020 12:03:42 +0000
Message-ID: <78535.c604963215@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-604963215
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like just one IPP printer is enough to trigger this problem for me.

My `ensure-printers-start` script gets generated as follows:
```
#! /nix/store/x7hj5hp24flxbx6jnnws5rnjs31g0ybw-bash-4.4-p23/bin/bash -e
/nix/store/7xzpwwsasf0709nm7rs8nzf4jfxsw36k-cups-2.3.0/bin/lpadmin -p 'PRINTERNAME' -E \
   \
   \
  -v 'ipp://1.1.1.2' \
  -m 'everywhere' \
  -o 'PageSize'='A4'
/nix/store/7xzpwwsasf0709nm7rs8nzf4jfxsw36k-cups-2.3.0/bin/lpoptions -d 'PRINTERNAME'
```
It is the fist command that fails, if I do: `/nix/store/7xzpwwsasf0709nm7rs8nzf4jfxsw36k-cups-2.3.0/bin/lpadmin -p 'PRINTERNAME' -E -v 'ipp://1.1.1.2' -m 'everywhere'` manually it times out on contacting the printer: `lpadmin: Unable to connect to "1.1.1.2:631": Operation now in progress`.

I suspect it fails here https://github.com/apple/cups/blob/master/systemv/lpadmin.c#L1216, when called from here https://github.com/apple/cups/blob/master/systemv/lpadmin.c#L630 only for `everywhere` printers. Not entirely sure that it even has the chance to contact the cups server at that point, but in case it does this is my `/etc/cups/cupsd.conf` file:
```
Listen localhost:631

Listen /run/cups/cups.sock

DefaultShared No

Browsing No

WebInterface No

LogLevel info

DefaultAuthType Basic

<Location />
  Order allow,deny
  Allow localhost
</Location>

<Location /admin>
  Order allow,deny
  Allow localhost
</Location>

<Location /admin/conf>
  AuthType Basic
  Require user @SYSTEM
  Order allow,deny
  Allow localhost
</Location>

<Policy default>
  <Limit Send-Document Send-URI Hold-Job Release-Job Restart-Job Purge-Jobs Set-Job-Attributes Create-Job-Subscription Renew-Subscription Cancel-Subscription Get-Notifications Reprocess-Job Cancel-Current-Job Suspend-Current-Job Resume-Job CUPS-Move-Job>
    Require user @OWNER @SYSTEM
    Order deny,allow
  </Limit>

  <Limit Pause-Printer Resume-Printer Set-Printer-Attributes Enable-Printer Disable-Printer Pause-Printer-After-Current-Job Hold-New-Jobs Release-Held-New-Jobs Deactivate-Printer Activate-Printer Restart-Printer Shutdown-Printer Startup-Printer Promote-Job Schedule-Job-After CUPS-Add-Printer CUPS-Delete-Printer CUPS-Add-Class CUPS-Delete-Class CUPS-Accept-Jobs CUPS-Reject-Jobs CUPS-Set-Default>
    AuthType Basic
    Require user @SYSTEM
    Order deny,allow
  </Limit>

  <Limit Cancel-Job CUPS-Authenticate-Job>
    Require user @OWNER @SYSTEM
    Order deny,allow
  </Limit>

  <Limit All>
    Order deny,allow
  </Limit>
</Policy>
```
How is that different to your config @florianjacob ?
