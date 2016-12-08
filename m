From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ClamAV/clamscan doesn't work
Date: Thu, 08 Dec 2016 22:13:58 +0000
Message-ID: <21006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21006
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After setting

```
  services = {
    clamav = {
      daemon. enable = true;
      updater.enable = true;
    };
  };
```

I thought clamscan would work. But no:

```
$ clamscan -r /
LibClamAV Error: cl_load(): No such file or directory: /nix/store/bv3x9ls1fniyk7ykjf449grv7zb8d858-clamav-0.99.2/share/clamav
ERROR: Can't get file status

----------- SCAN SUMMARY -----------
Known viruses: 0
Engine version: 0.99.2
Scanned directories: 0
Scanned files: 0
Infected files: 0
Data scanned: 0.00 MB
Data read: 0.00 MB (ratio 0.00:1)
Time: 0.000 sec (0 m 0 s)
```

(I waited until the freshclam service had updated the virus database definition before running clamscan.)


## Technical details

* System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21006
