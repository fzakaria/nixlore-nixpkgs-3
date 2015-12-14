From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-config-printer needs pysmb to add Windows network printer
Date: Mon, 14 Dec 2015 18:50:38 +0000
Message-ID: <11716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11716
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to use `system-config-printer` to add a Windows network printer (smb:// protocol), this error is given:

```
Caught non-fatal exception.  Traceback:
File "/nix/store/8p4w7v88winr0zlgqd08qnc4hh8picia-system-config-printer-1.3.12/share/system-config-printer/newprinter.py", line 2175, in on_btnSMBVerify_clicked
    smbc_auth = pysmb.AuthContext (self.NewPrinterWindow,
NameError: global name 'pysmb' is not defined
Continuing anyway..
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11716
