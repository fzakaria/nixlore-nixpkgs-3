From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo nix-channel --update fails on recent unstable-channel
Date: Sun, 03 May 2015 10:23:21 +0000
Message-ID: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like I hit an issue where I can't upgrade my system on the unstable channel anymore. `sudo nix-channel --update` or `sudo nixos-rebuild ... --upgrade` fails with:

```
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.05pre61665.4c01e6d/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unpacking channels...
/nix/store/j7ghngyylfkl64xx1js6f2dfix48fw7g-xz-5.2.0/bin/xz: (stdin): File format not recognized
/nix/store/s16y2pk8lljsm37b55h2dsl6gpbsb62g-gnutar-1.27.1/bin/tar: This does not look like a tar archive
/nix/store/s16y2pk8lljsm37b55h2dsl6gpbsb62g-gnutar-1.27.1/bin/tar: Exiting with failure status due to previous errors
builder for ‘/nix/store/35lmnri499d3kifqbzaz35hz067zfwsv-nixos-15.05pre61665.4c01e6d.drv’ failed with exit code 2
```

This is on `15.05pre61665.4c01e6d (Dingo)` but as far as I know, @1126 hit the issue on earlier channels too.

If this is fixed in master already, can someone please document here how to get out of this? I can rebuild from git just fine, but we should document issues like this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7669
