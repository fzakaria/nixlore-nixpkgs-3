From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Tue, 05 Jan 2021 04:17:29 +0000
Message-ID: <21796.c754382539@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-754382539
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, that was when I tried to run `hp-plugin` from `hplipWithPlugin`, but I realise now that `hp-plugin` (which downloads and installs the proprietary plugin from HP servers) isn't necessary when using `hplipWithPlugin`.

That said, I experience this when I try to run `hp-setup`:

    $ hp-setup
    
    HP Linux Imaging and Printing System (ver. 3.20.5)
    Printer/Fax Setup Utility ver. 9.0
    
    Copyright (c) 2001-18 HP Development Company, LP
    This software comes with ABSOLUTELY NO WARRANTY.
    This is free software, and you are welcome to distribute it
    under certain conditions. See COPYING file for more details.
    
    Searching... (bus=usb, search=(None), desc=0)
    Traceback (most recent call last):
      File "/nix/store/3qkd2cfycava3l9rpkyyrz8shckcli2j-hplip-3.20.5/share/hplip/ui5/setupdialog.py", line 1305, in NextButton_clicked
        self.showAddPrinterPage()
      File "/nix/store/3qkd2cfycava3l9rpkyyrz8shckcli2j-hplip-3.20.5/share/hplip/ui5/setupdialog.py", line 711, in showAddPrinterPage
        self.findPrinterPPD()
      File "/nix/store/3qkd2cfycava3l9rpkyyrz8shckcli2j-hplip-3.20.5/share/hplip/ui5/setupdialog.py", line 789, in findPrinterPPD
        self.ppds = cups.getSystemPPDs()
      File "/nix/store/3qkd2cfycava3l9rpkyyrz8shckcli2j-hplip-3.20.5/share/hplip/prnt/cups.py", line 329, in getSystemPPDs
        path = os.path.join(cups_ppd_path, ppd)
      File "/nix/store/v72cj06nk69cynckz2s12rhar25k1h7v-python3-3.8.5/lib/python3.8/posixpath.py", line 76, in join
        a = os.fspath(a)
    TypeError: expected str, bytes or os.PathLike object, not NoneType
    Aborted (core dumped)

The `getSystemPPDs()` function in `cups.py` is expecting the `getPPDPath()` function from the same file to return non-null in this case, but `prop.ppd_search_path` is only set to a bunch of FHS paths, and of course none of these exist:

    $ grep -rn ppd_search_path /nix/store/3qkd2cfycava3l9rpkyyrz8shckcli2j-hplip-3.20.5/
    /nix/store/3qkd2cfycava3l9rpkyyrz8shckcli2j-hplip-3.20.5/share/hplip/prnt/cups.py:212:    search_paths = prop.ppd_search_path.split(';') + addtional_paths
    /nix/store/3qkd2cfycava3l9rpkyyrz8shckcli2j-hplip-3.20.5/share/hplip/base/g.py:286:prop.ppd_search_path = '/usr/share;/usr/local/share;/usr/lib;/usr/local/lib;/usr/libexec;/opt;/usr/lib64'
