From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip: "ImportError: No module named hpmudext"
Date: Sun, 27 Jan 2013 19:02:17 +0000
Message-ID: <279.c12759209@nixpkgs.nixlore.dev>
In-Reply-To: <279@nixpkgs.nixlore.dev>
References: <279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279#issuecomment-12759209
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get a bit further by installing python for root and adding the directory in which hpmudext.so resides to PYTHONPATH:
```
[root@medusa:~]# PYTHONPATH=/nix/store/ql9wrvvmlr87nf90dpfg55r6bnnll6zb-hplip-3.11.1/lib/python2.7/site-packages/ hp-setup
warning: python-dbus not installed.
error: Unable to locate models.dat file

HP Linux Imaging and Printing System (ver. 0.0.0)
Printer/Fax Setup Utility ver. 9.0

Copyright (c) 2001-9 Hewlett-Packard Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

(Note: Defaults for each question are maked with a '*'. Press <enter> to accept the default.)


Using connection type: usb

error: No device selected/specified or that supports this functionality.
```
(as root)
