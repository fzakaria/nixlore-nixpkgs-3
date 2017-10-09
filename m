From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Mon, 09 Oct 2017 00:18:15 +0000
Message-ID: <27050.c335049097@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-335049097
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -q` what, exactly?

The problem seems to be that `kcm_pulseaudio.so` is placed in /nix/store/...-system-path/lib/qt-5.9/plugins/kcms/kcm_pulseaudio.so - that is, in a `kcms` subdirectory rather than in `lib/qt-5.9/plugins`.

```
$ find /run/current-system/sw/lib/qt-5.9/plugins/ | grep kcm
/run/current-system/sw/lib/qt-5.9/plugins/kcm_view1394.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kgamma.so
/run/current-system/sw/lib/qt-5.9/plugins/libkcm_device_automounter.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_icons.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_phonon.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_powerdevilglobalconfig.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_dolphinviewmodes.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwinoptions.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_memory.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_access.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_info.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_colors.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_filetypes.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_input.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kded.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_devinfo.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwindesktop.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwinrules.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwintabbox.so
/run/current-system/sw/lib/qt-5.9/plugins/kcms
/run/current-system/sw/lib/qt-5.9/plugins/kcms/kcm_energyinfo.so
/run/current-system/sw/lib/qt-5.9/plugins/kcms/kcm_desktoptheme.so
/run/current-system/sw/lib/qt-5.9/plugins/kcms/kcm_pulseaudio.so
/run/current-system/sw/lib/qt-5.9/plugins/kcms/kcm_fileindexermonitor.so
/run/current-system/sw/lib/qt-5.9/plugins/kcms/kcm_lookandfeel.so
/run/current-system/sw/lib/qt-5.9/plugins/kcms/kcm_splashscreen.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_ssl.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_keys.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_smserver.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_webshortcuts.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_opengl.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_trash.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_cursortheme.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kdegtkconfig.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_samba.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_style.so
/run/current-system/sw/lib/qt-5.9/plugins/libkcm_translations.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_krunner_dictionary.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_dolphinservices.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_componentchooser.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_printer_manager.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwallet5.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_nic.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_krunner_spellcheck.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_emoticons.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_formats.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_fonts.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_powerdevilprofilesconfig.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_fontinst.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_launch.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_knotify.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_pci.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_solid_actions.so
/run/current-system/sw/lib/qt-5.9/plugins/kcmspellchecking.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_dolphinnavigation.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_joystick.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_keyboard.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwindecoration.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kio.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_powerdevilactivitiesconfig.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_plasmasearch.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_about_distro.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_dolphingeneral.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_autostart.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_activities.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_desktoppaths.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_krunner_kill.so
/run/current-system/sw/lib/qt-5.9/plugins/screenlocker_kcm.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_clock.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwinscreenedges.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwin_scripts.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_baloofile.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kwintouchscreen.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_standard_actions.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_usb.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_kscreen.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_workspaceoptions.so
/run/current-system/sw/lib/qt-5.9/plugins/kcm_hotkeys.so
```

If I run systemsettings5 in a terminal and go to "Multimedia", the following output is generated:
```
org.kde.kcoreaddons: Error loading plugin "kcm_pulseaudio" "The shared library was not found." 
Plugin search paths are ("/home/hugo/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/hugo/lib/qt-5.9/plugins", "/home/hugo/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/waf806j0naskbxcpaaava03apr6dhi61-plasma-desktop-5.10.5/lib/qt-5.9/plugins/kcms", "/nix/store/gqgl27ycx7c9v0b8xfaq9kac5wch38rv-system-path/lib/kde4/plugins", "/nix/store/kd8jqai08pyw0w41czds99b5mzk0cg0n-systemsettings-5.10.5-bin/bin") 
The environment variable QT_PLUGIN_PATH might be not correctly set
Trying to use rootObject before initialization is completed, whilst using setInitializationDelayed. Forcing completion
```
Selecting the "audio and video" tab then generates the following additional output:
```
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
"/home/hugo/.config/kde.org/libphonon.conf"
libpaths ("/home/hugo/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/hugo/lib/qt-5.9/plugins", "/home/hugo/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/waf806j0naskbxcpaaava03apr6dhi61-plasma-desktop-5.10.5/lib/qt-5.9/plugins/kcms", "/nix/store/gqgl27ycx7c9v0b8xfaq9kac5wch38rv-system-path/lib/kde4/plugins", "/nix/store/kd8jqai08pyw0w41czds99b5mzk0cg0n-systemsettings-5.10.5-bin/bin")
void BackendSelection::load() "/home/hugo/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/run/wrappers/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/etc/per-user-pkgs/hugo/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/home/hugo/.nix-profile/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/var/nix/profiles/default/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/run/current-system/sw/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/store/waf806j0naskbxcpaaava03apr6dhi61-plasma-desktop-5.10.5/lib/qt-5.9/plugins/kcms/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/store/gqgl27ycx7c9v0b8xfaq9kac5wch38rv-system-path/lib/kde4/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/store/kd8jqai08pyw0w41czds99b5mzk0cg0n-systemsettings-5.10.5-bin/bin/phonon4qt5_backend" does not exist
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
"/home/hugo/.config/kde.org/libphonon.conf"
libpaths ("/home/hugo/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/hugo/lib/qt-5.9/plugins", "/home/hugo/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/waf806j0naskbxcpaaava03apr6dhi61-plasma-desktop-5.10.5/lib/qt-5.9/plugins/kcms", "/nix/store/gqgl27ycx7c9v0b8xfaq9kac5wch38rv-system-path/lib/kde4/plugins", "/nix/store/kd8jqai08pyw0w41czds99b5mzk0cg0n-systemsettings-5.10.5-bin/bin")
void BackendSelection::load() "/home/hugo/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/run/wrappers/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/etc/per-user-pkgs/hugo/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/home/hugo/.nix-profile/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/var/nix/profiles/default/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/run/current-system/sw/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/store/waf806j0naskbxcpaaava03apr6dhi61-plasma-desktop-5.10.5/lib/qt-5.9/plugins/kcms/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/store/gqgl27ycx7c9v0b8xfaq9kac5wch38rv-system-path/lib/kde4/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/nix/store/kd8jqai08pyw0w41czds99b5mzk0cg0n-systemsettings-5.10.5-bin/bin/phonon4qt5_backend" does not exist
context_state_callback "Terminated"
context_state_callback "Terminated"
context_state_callback "Terminated"
Doing update 0
Got info about card "Built-in Audio"
Doing update 0
Got info about card "Built-in Audio"
Got info about sink "Built-in Audio Analog Stereo"
"Want ID: No; Have ID: No"
Got info about source "Built-in Audio Analog Stereo"
"Want ID: No; Have ID: No"
Doing update 0
```
