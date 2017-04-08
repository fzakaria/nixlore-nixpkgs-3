From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Sat, 08 Apr 2017 14:23:33 +0000
Message-ID: <24563.c292721333@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-292721333
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libraries tab:
```
KDE Frameworks 5.32.0
Qt 5.8.0 (built against 5.8.0)
The xcb windowing system
```
It seems to be working on 5.9.4 after moved the file.
```
ps aux | grep powerdevil
yochai    4155  0.0  0.1 663732 16908 ?        Sl   09:43   0:02 /nix/store/sy061mgy5bdr1938r6bylcxcyrrh1ysx-powerdevil-5.9.4/lib/libexec/org_kde_powerdevil
```
```
ls -l /run/current-system/sw/bin/systemsettings5
lrwxrwxrwx 1 root root 84 Jan  1  1970 /run/current-system/sw/bin/systemsettings5 -> /nix/store/0w3v1s6inyx1kb40aw0w2b1gsnk7xn1n-systemsettings-5.9.4/bin/systemsettings5
```
