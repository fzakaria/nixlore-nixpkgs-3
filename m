From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: accountsservice .face icons/avatars do not work out of the box on NixOS
Date: Sat, 23 Nov 2019 17:15:36 +0000
Message-ID: <73976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73976
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I see that on NixOS 19.09 the line `Icon=/home/niklas/.face` was created by default:

```
% sudo cat /var/lib/AccountsService/users/niklas
[User]
Session=none+i3
XSession=xfce+i3
Icon=/home/niklas/.face
SystemAccount=false
```

However, it doesn't load my avatar in the login screen if it put it in `~/.face`, because `lightdm` gets `permission denied`:

```
openat(AT_FDCWD, "/home/niklas/.face", O_RDONLY) = -1 EACCES (Permission denied)
```

This is because `lightdm` (`display-manager.service`) runs as the `lightdm` user and the default permissions of a NixOS home directory are `700`, so it can't read any files within.

What can we do to make avatars work as expected in lightdm (and perhaps other display managers)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73976
