From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Mon, 04 Jan 2021 03:30:25 +0000
Message-ID: <21796.c753738498@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-753738498
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hplipWithPlugin's hp-plugin appears broken in 20.09 due to missing Python deps:

    Checking for network connection...
    Downloading plug-in from: 
    Traceback (most recent call last):
      File "/nix/store/d0qmxn3ib3h4wvknkiaj5ibhinxml23w-hplip-3.20.5/share/hplip/base/password.py", line 85, in get_distro_name
        os_name = platform.dist()[0]
    AttributeError: module 'platform' has no attribute 'dist'
    
    During handling of the above exception, another exception occurred:
    
    Traceback (most recent call last):
      File "/nix/store/d0qmxn3ib3h4wvknkiaj5ibhinxml23w-hplip-3.20.5/share/hplip/ui5/plugindialog.py", line 248, in NextButton_clicked
        status, download_plugin_file, error_str = self.pluginObj.download(self.plugin_path,self.plugin_download_callback)
      File "/nix/store/d0qmxn3ib3h4wvknkiaj5ibhinxml23w-hplip-3.20.5/share/hplip/installer/pluginhandler.py", line 254, in download
        core = core_install.CoreInstall()
      File "/nix/store/d0qmxn3ib3h4wvknkiaj5ibhinxml23w-hplip-3.20.5/share/hplip/installer/core_install.py", line 240, in __init__
        self.passwordObj = password.Password(ui_mode)
      File "/nix/store/d0qmxn3ib3h4wvknkiaj5ibhinxml23w-hplip-3.20.5/share/hplip/base/password.py", line 118, in __init__
        self.__readAuthType()  # self.__authType
      File "/nix/store/d0qmxn3ib3h4wvknkiaj5ibhinxml23w-hplip-3.20.5/share/hplip/base/password.py", line 141, in __readAuthType
        distro_name = get_distro_name().lower().replace(" ","")
      File "/nix/store/d0qmxn3ib3h4wvknkiaj5ibhinxml23w-hplip-3.20.5/share/hplip/base/password.py", line 87, in get_distro_name
        import distro
    ModuleNotFoundError: No module named 'distro'
    Aborted (core dumped)
