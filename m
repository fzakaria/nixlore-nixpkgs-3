From: "bcaccia" <bcaccia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jack Audio does not present any valid output devices
Date: Sat, 30 Nov 2019 18:30:36 +0000
Message-ID: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742
X-GitHub-Login: bcaccia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Due to the outdated Jack setup page on the Nix wiki and the fact that my similar audio setup in Ubuntu functions, I'm assuming this is an issue with the Jack or QjackCtl Nix packages.

When running jack audio via QJackCtl, the `jackdbus` server is running but no Jack audio devices are available as outputs in any audio software. 

This was reproduced on:
* Thinkpad X1 Carbon Generation 6
* Virtualbox

No audio outputs in VCV Rack:
![screenshot_20191130_180151](https://user-images.githubusercontent.com/23156454/69904182-a1955b00-139b-11ea-99e5-2e13c2566d3f.png)

No Audio outputs in Reaper:
![screenshot_20191130_180222](https://user-images.githubusercontent.com/23156454/69904183-a1955b00-139b-11ea-8147-dc5e7924a1a0.png)

I've ensured that system outputs were created in the QjackCtl patchbay:
![screenshot_20191130_182959](https://user-images.githubusercontent.com/23156454/69904526-70b72500-139f-11ea-9fba-c7d251dc981d.png)


Here is the contents of the QjackCtl Messages window showing relevant errors when one of the above audio apps is started:
```
17:48:13.227 Statistics reset.
17:48:13.229 ALSA connection change.
17:48:13.231 D-BUS: Service is available (org.jackaudio.service aka jackdbus).
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
17:48:13.243 ALSA connection graph change.
17:51:30.715 ALSA connection graph change.
17:56:46.886 D-BUS: JACK server is starting...
17:56:46.894 D-BUS: JACK server was started (org.jackaudio.service aka jackdbus).
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
Sat Nov 30 17:56:46 2019: Starting jack server...
Sat Nov 30 17:56:46 2019: JACK server starting in realtime mode with priority 10
Sat Nov 30 17:56:46 2019: self-connect-mode is "Don't restrict self connect requests"
Sat Nov 30 17:56:46 2019: Acquired audio card Audio0
Sat Nov 30 17:56:46 2019: creating alsa driver ... hw:0|hw:0|1024|2|48000|0|0|nomon|swmeter|-|32bit
Sat Nov 30 17:56:46 2019: configuring for 48000Hz, period = 1024 frames (21.3 ms), buffer = 2 periods
Sat Nov 30 17:56:46 2019: ALSA: final selected sample format for capture: 32bit integer little-endian
Sat Nov 30 17:56:46 2019: ALSA: use 2 periods for capture
Sat Nov 30 17:56:46 2019: ALSA: final selected sample format for playback: 32bit integer little-endian
Sat Nov 30 17:56:46 2019: ALSA: use 2 periods for playback
Sat Nov 30 17:56:46 2019: graph reorder: new port 'system:capture_1'
Sat Nov 30 17:56:46 2019: New client 'system' with PID 0
Sat Nov 30 17:56:46 2019: graph reorder: new port 'system:capture_2'
Sat Nov 30 17:56:46 2019: graph reorder: new port 'system:playback_1'
Sat Nov 30 17:56:46 2019: graph reorder: new port 'system:playback_2'
17:56:49.024 JACK connection change.
17:56:49.025 Statistics reset.
17:56:49.040 Client activated.
17:56:49.040 Patchbay deactivated.
17:56:49.040 Post-startup script...
17:56:49.041 pactl load-module module-jack-sink channels=2; pactl load-module module-jack-source channels=2; pacmd set-default-sink jack_out
17:56:49.061 JACK connection graph change.
Sat Nov 30 17:56:48 2019: Saving settings to "/home/bcaccia/.config/jack/conf.xml" ...
Sat Nov 30 17:56:48 2019: New client 'qjackctl' with PID 3733
Sat Nov 30 17:56:49 2019: New client 'PulseAudio JACK Sink' with PID 1401
Sat Nov 30 17:56:49 2019: Connecting 'PulseAudio JACK Sink:front-left' to 'system:playback_1'
Sat Nov 30 17:56:49 2019: Connecting 'PulseAudio JACK Sink:front-right' to 'system:playback_2'
Sat Nov 30 17:56:49 2019: New client 'PulseAudio JACK Source' with PID 1401
Sat Nov 30 17:56:49 2019: Connecting 'system:capture_1' to 'PulseAudio JACK Source:front-left'
Sat Nov 30 17:56:49 2019: Connecting 'system:capture_2' to 'PulseAudio JACK Source:front-right'
36
37
17:56:49.590 Post-startup script terminated successfully.
17:56:49.591 JACK connection change.
Sat Nov 30 17:57:17 2019: ERROR: CheckSize error size = 85 Size() = 81
Sat Nov 30 17:57:17 2019: ERROR: CheckRead error
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 1883337810
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 1667320425
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 1970226027
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 29806
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 2048
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 256
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 0
Sat Nov 30 17:57:17 2019: ERROR: Unknown request 256
Sat Nov 30 17:57:17 2019: ERROR: Cannot read socket fd = 23 err = Success
Sat Nov 30 18:01:44 2019: ERROR: CheckSize error size = 85 Size() = 81
Sat Nov 30 18:01:44 2019: ERROR: CheckRead error
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 1883337810
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 1667320425
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 1970226027
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 29806
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 2048
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 256
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 0
Sat Nov 30 18:01:44 2019: ERROR: Unknown request 256
Sat Nov 30 18:01:44 2019: ERROR: Cannot read socket fd = 23 err = Success
18:01:54.176 ALSA connection graph change.
18:10:54.079 XRUN callback (1).
```

**To Reproduce**
1. Ensure that Pulse Audio with jack support is enabled by adding the following to your `configuration.nix`
```
  # Enable sound and gfx
  sound.enable = true;
  hardware = {
    opengl = {
      enable = true;
      driSupport32Bit = true;
    };
    pulseaudio = {
      support32Bit = true;
      enable = true;
      package = pkgs.pulseaudioFull;
    };
  };
```
Additionally, add the following packages: `qjackctl libjack2 jack2 unstable.vcv-rack unstable.reaper`
And add your user to the `audio` group.
2. Follow the QJackCtl setup instructions for Jack audio with Dbus on this wiki page:
https://nixos.wiki/wiki/JACK
3. Launch QJackCtl.
4. Press Start
5. Launch VCV Rack. In the Audio Module, select JACK and then attempt to select an output device. 

**Expected behavior**
User should be able to select JACK audio output devices in an audio app. 

**Screenshots**
![screenshot_20191130_175727](https://user-images.githubusercontent.com/23156454/69904148-20d65f00-139b-11ea-8ba6-37c646a43ba0.png)
![screenshot_20191130_175756](https://user-images.githubusercontent.com/23156454/69904149-20d65f00-139b-11ea-915e-b344642f09e4.png)
![screenshot_20191130_175810](https://user-images.githubusercontent.com/23156454/69904150-20d65f00-139b-11ea-9c44-b87ff51e1ec9.png)
![screenshot_20191130_175821](https://user-images.githubusercontent.com/23156454/69904151-20d65f00-139b-11ea-930c-a2e5ae1cdb25.png)
![screenshot_20191130_175835](https://user-images.githubusercontent.com/23156454/69904152-20d65f00-139b-11ea-9a97-daf493701296.png)
![screenshot_20191130_181035](https://user-images.githubusercontent.com/23156454/69904285-c5a56c00-139c-11ea-8342-c9c4956336d2.png)


**Additional context**
Here is the output of `cat /proc/asound/cards`
```
 0 [PCH            ]: HDA-Intel - HDA Intel PCH
                      HDA Intel PCH at 0x2ffb018000 irq 136
```

Output of `ps -A | ack "jackd"` output:
`2324 ?        00:00:04 jackdbus`

Disabling `pulseaudio` completely and just running the non dbus version of jack results in the same error messages seen in the original bug description.

Below is the full content of my `configuration.nix` file
```
{ config, pkgs, ... }:

let
  # Get the unstable channel
  unstableTarball =
    fetchTarball
      https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz;
in
{

  # Import the unstable channel
  nixpkgs.config = {
    packageOverrides = pkgs: {
      unstable = import unstableTarball {
        config = config.nixpkgs.config;
      };
    };
  };

  # Import and enable Musnix
  imports = [
    /home/bcaccia/musnix
  ];

  musnix.enable = true;
  
  # Enable sound and gfx
  sound.enable = true;
  hardware = {
    opengl = {
      enable = true;
      driSupport32Bit = true;
    };
    pulseaudio = {
      support32Bit = true;
      enable = true;
      package = pkgs.pulseaudioFull;
    };
  };
  
  # No access time and continuous TRIM for SSD
  fileSystems."/".options = [ "noatime" "discard" ];
  
  # Enable microcode updates for Intel CPU
  hardware.cpu.intel.updateMicrocode = true;
  
  # Enable all firmware
  hardware.enableAllFirmware = true;
  
  # Enable all firmware with a license allowing redistribution
  hardware.enableRedistributableFirmware = true;
  
  # A DBus service that allows applications to update firmware
  services.fwupd.enable = true;
  
  # A service that provides power management support to applications
  services.upower.enable = true;

  # Enable printing
  # Note that the CUPS Web UI for configuration can be accessed at: http://localhost:631
  services.printing = {
    enable = true;
    drivers = [ pkgs.hplipWithPlugin ];
  };

  # Enable scanning
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.hplipWithPlugin ];
  };

  # Enable Redshift
  services.redshift = {
    enable = true;
    provider = "geoclue2";
  };

  # Enable physlock
  services.physlock = {
    enable = true;
    lockOn = {
      hibernate = true;
      suspend = true;
    };
  };

  # Run periodic garbage collection on the Nix store
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  # Required for our screen-lock-on-suspend functionality
  #services.logind.extraConfig = ''
  #  LidSwitchIgnoreInhibited=False
  #  HandleLidSwitch=suspend
  #  HoldoffTimeoutSec=10
  #'';

  # Setup UEFI
  boot.loader = {
    efi.efiSysMountPoint = "/boot";
    systemd-boot.enable = true;
  };

  # Install packages
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    # Docker utils
    #unstable.docker unstable.docker_compose
    # System Security & Libs
    openssl openjdk adobe-reader ntfs3g ldmtool gvfs
    # System Utils
    fish wget neovim git dtrx htop pciutils tmux jq terminator numlockx gparted neofetch xclip ack usbutils
    # Network Utils
    bind nmap nload nixops tcptrack ncdu openvpn transmission ipcalc
    # Password Utils
    keepassxc
    # Development
    unstable.vscode virtualbox unstable.postman tig python python3 go nodejs
    # Productivity
    pcmanfm libreoffice pandoc texlive.combined.scheme-full unstable.dropbox
    # Imaging
    inkscape gimp shotwell scrot xclip sxiv
    # Communication
    discord signal-desktop zoom-us unstable.slack
    # Web Browsing
    firefox google-chrome
    # Media
    libsForQt511.vlc ffmpeg-full obs-studio spotify pavucontrol mplayer
    # i3-gaps
    i3-gaps
    # Desktop Utilities
    redshift-plasma-applet breeze-icons arandr xorg.xev dunst libnotify udiskie breeze-gtk
    # Music
    unstable.reaper helm zynaddsubfx unstable.vcv-rack unstable.sunvox qjackctl libjack2 jack2
    # Gaming
    unstable.steam
    # Printing/Scanning
    skanlite
  ];

  # Make terminator the default
  environment.variables.TERMINAL = "terminator";

  # Install and set fonts
  fonts = {
    fonts = with pkgs; [
      font-awesome-ttf
      fira
      fira-code
      montserrat
    ];
    fontconfig = {
      defaultFonts = {
        monospace = [ "Fira Code" ];
        sansSerif = [ "Fira Sans" ];
        serif = [ "Fira Sans" ];
      };
      dpi = 0;
    };
  };

  # Setup aesthetics
  services.xserver = {
    enable = true;
    layout = "us";
    desktopManager = {
      default = "none";
      xterm.enable = false;
    };
    # Setup i3-gaps
    windowManager = {
      i3 = {
        package = pkgs.i3-gaps;
        enable = true;
      };
      default = "i3";
    };
    # Setup login screen
    displayManager.lightdm = {
      greeters = {
        gtk.enable = false;
        mini = {
          enable = true;
          user = "bcaccia";
          extraConfig = ''
            [greeter]
            show-password-label = false
            invalid-password-text = Access Denied
            show-input-cursor = false
            password-alignment = right
            [greeter-hotkeys]
            mod-key = meta
            shutdown-key = s
            restart-key = r
            hibernate-key = h
            suspend-key = u
            [greeter-theme]
            # A color from X11's `rgb.txt` file, a quoted hex string(`"#rrggbb"`) or a
            # RGB color(`rgb(r,g,b)`) are all acceptable formats.
            font = "unicode"
            font-size = 10px
            text-color = "#FFB728"
            error-color = "#650000"
            background-image = ""
            background-color = "#121212"
            window-color = "#FFB728"
            border-color = "#323232"
            border-width = 3px
            # The pixels of empty space around the password input.
            # Do not include a trailing `px`.
            layout-space = 10
            password-color = "#FFB728"
            password-background-color = "#000000"
          '';
        };
      };
    };
  };

  # Enable java
  programs.java.enable = true;

  # Setup cronjobs
  #time.timeZone = "America/New_York";
  #services.cron = {
  #  enable = true;
  #  systemCronJobs = [
  #    "00 04 * * 6    root    docker image prune --force"
  #  ];
  #};

  # Setup Docker
  virtualisation.docker.enable = true;
  virtualisation.docker.liveRestore = false;

  # Write nxt script
  environment.etc.nxt = {
    uid = 1000;
    gid = 100;
    mode = "0755";
    text = ''
      #!/usr/bin/env bash

      case $1 in
          -u) sudo nixos-rebuild switch --upgrade;;
          -s) sudo nixos-rebuild switch;;
          -e) sudo code --user-data-dir /root /etc/nixos/configuration.nix;;
      esac
    '';
  };

  # Setup fish shell
  users.defaultUserShell = pkgs.fish;
  programs.fish.enable = true;
  programs.fish.shellAliases = {
    ll = "ls -lh";
    la = "ls -lah";
    nxt = "/etc/nxt";
  };

  # Setup user
  users.users.bcaccia = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "sys" "wheel" "networkmanager" "docker" "video" "audio" "jackaudio" "scanner" "lp" "realtime" ];
    home = "/home/bcaccia";
  };

  # Docker group
  users.groups = { docker = { }; };
  users.groups.docker.members = [ "bcaccia" ];

  system.stateVersion = "19.03";

}

```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67, NixOS, 19.03.173322.67135fbcc5d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74742
