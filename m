From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mnemosyne-2.3.2 missing locale
Date: Tue, 02 Feb 2016 02:16:24 +0000
Message-ID: <12763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12763
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed mnemosyne. It works pretty well; however, I can't launch the preferences window to changes settings. Attempting to do so gives the following warning on the command line (and in a pop up window).

> Traceback (innermost last):
>   File "/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/pyqt_ui/main_wdgt.py", line 215, in configure
>     self.controller().show_configuration_dialog()
>   File "/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/libmnemosyne/controllers/default_controller.py", line 906, in show_configuration_dialog
>     (self.component_manager).activate()
>   File "/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/pyqt_ui/configuration_dlg.py", line 28, in **init**
>     widget = widget(self.component_manager, parent=self)
>   File "/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/pyqt_ui/configuration_wdgt_main.py", line 51, in **init**
>     for language in self.translator().supported_languages():
>   File "/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/libmnemosyne/translators/gettext_translator.py", line 23, in supported_languages
>     return [os.path.split(x)[1] for x in os.listdir(self.lang_path) \
>  OSError: [Errno 2] No such file or directory: '/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale'

`nix-env (Nix) 1.11.1`

Running on Debian Jessie in [single user mode](http://nixos.org/nix/manual/#sec-single-user).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12763
