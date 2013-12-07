From: "himikof" <himikof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc is built without samba support (contrary to build deps)
Date: Sat, 07 Dec 2013 21:58:51 +0000
Message-ID: <1341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1341
X-GitHub-Login: himikof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba is a build input for vlc, but the smb module fails to build:

```
checking for SMBCLIENT... no
configure: WARNING: Library smbclient needed for smbclient was not found
```

(from http://hydra.nixos.org/build/6960894/log/raw)

Because of this, the VLC media player fails to play any files from Samba shares.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1341
