From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xclip does not work
Date: Wed, 01 Feb 2017 10:06:20 +0000
Message-ID: <22337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22337
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect 
```
echo hi| xclip && konsole
```
followed by Control-Shift-v  (default binding to paste something) while the KDE clipboard manager is running to paste hi to the now displayed terminal window. 

Observed result: it pastes whatever was on the clipboard before the command was executed. 

16.09.git.89c567c (Flounder)

Relevant configuration

``` 
services.xserver.desktopManager.kde5.enable = true;
```

Solution: 
```
echo hi | xclip -selection clipboard.
```

Please reply to this issue if there is any desktop environment in which this doesn't work. 

Thanks @puffnfresh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22337
