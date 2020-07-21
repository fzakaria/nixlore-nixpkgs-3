From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Tue, 21 Jul 2020 11:23:23 +0000
Message-ID: <21796.c661797497@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-661797497
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on NixOS unstable, I didn't run into the `ModuleNotFoundError: No module named 'gi'` error.

Instead, it crashes after selecting the printer with a Python stacktrace:

```
Searching... (bus=net, timeout=5, ttl=4, search=(None) desc=0, method=slp)
Traceback (most recent call last):
  File "/nix/store/8lcsd6wk1myxxm1b39wvz3c7wk640ad6-hplip-3.20.5/share/hplip/ui5/setupdialog.py", line 1305, in NextButton_clicked
    self.showAddPrinterPage()
  File "/nix/store/8lcsd6wk1myxxm1b39wvz3c7wk640ad6-hplip-3.20.5/share/hplip/ui5/setupdialog.py", line 711, in showAddPrinterPage
    self.findPrinterPPD()
  File "/nix/store/8lcsd6wk1myxxm1b39wvz3c7wk640ad6-hplip-3.20.5/share/hplip/ui5/setupdialog.py", line 789, in findPrinterPPD
    self.ppds = cups.getSystemPPDs()
  File "/nix/store/8lcsd6wk1myxxm1b39wvz3c7wk640ad6-hplip-3.20.5/share/hplip/prnt/cups.py", line 329, in getSystemPPDs
    path = os.path.join(cups_ppd_path, ppd)
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/posixpath.py", line 76, in join
    a = os.fspath(a)
TypeError: expected str, bytes or os.PathLike object, not NoneType
[1]    25194 abort (core dumped)  hp-setup
```

In my case, I'm able to manually set up with this hplip uri from the cups web interface, but still, this smells like a bug.
