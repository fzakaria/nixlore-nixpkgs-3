From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [QUESTION] acpid handlers not working
Date: Thu, 27 Apr 2017 10:05:03 +0000
Message-ID: <25248.c297671229@nixpkgs.nixlore.dev>
In-Reply-To: <25248@nixpkgs.nixlore.dev>
References: <25248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25248#issuecomment-297671229
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT:** Updated to include double invocation workaround.  
And here's what I've finally ended up with (working!). 
The power button script seems to be invoked twice (perhaps once for key press, and once for key release?), so I've included a little logic to work around it. The same can be said for lid close and open.  

Figure I'd share here in case anyone finds it handy:
```
  # acpid
  services.acpid = {

    # Slock & suspend on lid close
    lidEventCommands = ''
    export PATH=/run/wrappers/bin:/run/current-system/sw/bin:$PATH
    export DISPLAY=":0.0"
    export XAUTHORITY="/home/cmacrae/.Xauthority"
    export LID_STATE=$(awk '{print$NF}' /proc/acpi/button/lid/LID0/state)
    if [[ $LID_STATE == "closed" ]]; then
      sudo -u cmacrae slock
    else
      rmmod brcmfmac
      modprobe brcmfmac
      systemctl restart wpa_supplicant
    fi
    '';

    # Power menu a la rofi on power button
    powerEventCommands = ''
    export PATH=/run/current-system/sw/bin:$PATH
    export DISPLAY=":0.0"
    export XAUTHORITY="/home/cmacrae/.Xauthority"
    OPTIONS="Reboot\nKexec\nPower-off\nSuspend\nHibernate\nExit"
    LAUNCHER="rofi -lines 6 -width 20 -dmenu -i -p rofi-power:"
    
    menu (){
      option=`echo -e $OPTIONS | $LAUNCHER | awk '{print $1}' | tr -d '\r\n'`
      case $option in
        Reboot)
          systemctl reboot
          ;;
        Kexec)
          systemctl kexec
          ;;
        Power-off)
          systemctl poweroff
          ;;
        Suspend)
          sudo -u cmacrae slock & \
  	    systemctl suspend
          ;;
        Hibernate)
          systemctl hibernate
          ;;
        Exit)
          eval $1
          ;;
        *)
          ;;
      esac
    }

    # Handle double invocation
    if [ ! -f /tmp/rofipwr.hasrun ]; then
      menu
      touch /tmp/rofipwr.hasrun
    else
      rm -f /tmp/rofipwr.hasrun
    fi
    '';
  };
```
