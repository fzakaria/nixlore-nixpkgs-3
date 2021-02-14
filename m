From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Sun, 14 Feb 2021 20:49:56 +0000
Message-ID: <37857.c778839776@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-778839776
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally found some time again to try your proposal @cx405 and it worked! Unfortunately, it seems that it only works until I reboot my computer. After that, I tried my luck with `hp-setup -i 172.16.3.1` again, since it was updated to 3.20.11 in the meantime and guess what: the `python-dbus not installed` warning disappeared and scanning is working fine now.

Now I can do what I needed on my NixOS machine and am happy so far.

On top of that, I tried the `hp-toolbox` that was mentioned in the original post, but that doesn't seem to be fixed (NixOS 20.09):
```
$ hp-toolbox

HP Linux Imaging and Printing System (ver. 3.20.11)
HP Device Manager ver. 15.0

Copyright (c) 2001-18 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/ui5/devmgr_ext.py:15: SyntaxWarning: "is not" with a literal. Did you mean "!="?
  if self.latest_available_version is not "":
/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/ui5/devmgr_ext.py:37: SyntaxWarning: "is not" with a literal. Did you mean "!="?
  if self.latest_available_version is not "":
Traceback (most recent call last):
  File "/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/base/password.py", line 85, in get_distro_name
    os_name = platform.dist()[0]
AttributeError: module 'platform' has no attribute 'dist'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/toolbox.py", line 281, in <module>
    toolbox = ui.DevMgr5(__version__, device_uri,  None)
  File "/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/ui5/devmgr5.py", line 235, in __init__
    core =  CoreInstall(MODE_CHECK)
  File "/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/installer/core_install.py", line 241, in __init__
    self.passwordObj = password.Password(ui_mode)
  File "/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/base/password.py", line 118, in __init__
    self.__readAuthType()  # self.__authType
  File "/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/base/password.py", line 141, in __readAuthType
    distro_name = get_distro_name().lower().replace(" ","")
  File "/nix/store/c9pj2a9433rl68hdvklh5mmpcicmc1zk-hplip-3.20.11/share/hplip/base/password.py", line 87, in get_distro_name
    import distro
ModuleNotFoundError: No module named 'distro'
```
