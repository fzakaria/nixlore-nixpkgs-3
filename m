From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplip: "ImportError: No module named hpmudext"
Date: Sun, 27 Jan 2013 18:45:59 +0000
Message-ID: <279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run programs like hp-makeuri or hp-setup, I get the following error:
```
$ sudo hp-setup
Traceback (most recent call last):
  File "/run/current-system/sw/bin/hp-setup", line 45, in <module>
    from base import device, utils, tui, models, module
  File "/nix/store/ql9wrvvmlr87nf90dpfg55r6bnnll6zb-hplip-3.11.1/share/hplip/base/device.py", line 39, in <module>
    import status
  File "/nix/store/ql9wrvvmlr87nf90dpfg55r6bnnll6zb-hplip-3.11.1/share/hplip/base/status.py", line 45, in <module>
    import hpmudext
ImportError: No module named hpmudext
```
hplip is installed via environment.systemPackages. I have successfully installed a HPLIP network printer via the CUPS webinterface already, but I wanted to try also installing the integrated scanner with the HP tools.

I'm not sure what needs to be changed, but I can find the following hpmudext files in the same package:
```
$ find /nix/store/ql9wrvvmlr87nf90dpfg55r6bnnll6zb-hplip-3.11.1/ -name 'hpmudext*'
/nix/store/ql9wrvvmlr87nf90dpfg55r6bnnll6zb-hplip-3.11.1/lib/python2.7/site-packages/hpmudext.la
/nix/store/ql9wrvvmlr87nf90dpfg55r6bnnll6zb-hplip-3.11.1/lib/python2.7/site-packages/hpmudext.so
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279
