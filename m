From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error while building grub2 menu
Date: Sun, 10 May 2015 11:02:09 +0000
Message-ID: <7786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7786
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error while executing `nixos-rebuild switch --upgrade`.

```
building path(s) ‘/nix/store/hbnq07lwd5gb9pac9x7lzjx1jprz5wv3-unit-dbus.service’
building path(s) ‘/nix/store/91p8sv4g14rrhnv0pbamw5n1frygig9f-unit-cron.service’
building path(s) ‘/nix/store/bb77j0ns068nhd350q0b90x6damwhyvs-system-units’
building path(s) ‘/nix/store/cgg34r0q3bdnk6x5j868sg561vmn3081-etc’
building path(s) ‘/nix/store/h0zicnlvbx1jnv1nbjbfr1saa49p3501-nixos-15.05pre61987.7bda733’
updating GRUB 2 menu...
fileparse(): need a valid pathname at /nix/store/sv3wfwpwiwqpspkl8kyp2qjzg5yf943h-install-grub.pl line 373.
warning: error(s) occured while switching to the new configuration
```

My system is subscribed to `nixos-unstable-small`.  I can boot just fine.  The confusing part is that the mentioned file does not contain `fileparse()`.  Here is an excerpt starting with line 369:

```
    my $curEntry = 0;
    foreach my $link (@links) {
        last if $curEntry++ >= $configurationLimit;
        my $date = strftime("%F", localtime(lstat($link)->mtime));
        my $version =                                                           # line 373
            -e "$link/nixos-version"
            ? readFile("$link/nixos-version")
            : basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
        addEntry("NixOS - Configuration " . nrFromGen($link) . " ($date - $version)", $link);
    }
```

The output of nixos-version after this procedure is

```
$ nixos-version 
15.05pre61665.4c01e6d (Dingo)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7786
