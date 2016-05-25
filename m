From: "rexim" <rexim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox couldn't start after update from 3.12.6 -> 3.20.1
Date: Wed, 25 May 2016 18:25:28 +0000
Message-ID: <15703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15703
X-GitHub-Login: rexim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Couldn't start dropbox after upgrading it. Seeing the following error:

```
$ dropbox                                                                                                                                                                                ~
Couldn't start Dropbox.
This is usually because of a permissions error. Storing your home folder on a network share can also cause an error.

Get more help at https://www.dropbox.com/c/help/permissions_error

Please contact Dropbox support with the following info for help:

/tmp/dropbox_errorDIvhJa.txt
```

The info file that the error message refers to: [dropbox_errorDIvhJa.txt](https://github.com/NixOS/nixpkgs/files/282618/dropbox_errorDIvhJa.txt)

I believe the most interesting part there is

```
ImportError: /nix/store/ds09005c7a83ms3nzhsq6c0fc6rymw9v-dropbox-3.20.1/opt/dropbox/PyQt5.QtCore.so: undefined symbol: _ZN19QItemSelectionModel8setModelEP18QAbstractItemModel
```

Probably a wrong version of PyQt5, but I don't know for sure and have a little expertise in NixOS to troubleshoot that by myself, sorry. :(

Could be caused by #15566

(Even though the error message suggest to contact Dropbox support I still would like to consult here first)
### Steps to reproduce
- Have dropbox 3.12.6 installed on your system
- Upgrade dropbox with `$ nix-env --upgrade dropbox`
- Try to start dropbox `$ dropbox`

(Well I believe it may be reproduced without actually upgrading existing dropbox, but just by installing the 3.20.1 version for the first time, but I've never actually tried that)
## Technical details
- System: 16.03.836.aff03ae (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.836.aff03ae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15703
