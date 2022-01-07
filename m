From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Fri, 07 Jan 2022 03:05:24 +0000
Message-ID: <34084.c1007104016@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1007104016
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Wow it somehow made an effect. The error message changed to

`[0107/111426.778860:ERROR:daemon_controller_delegate_linux.cc(98)] Failed to enable unit: File /etc/systemd/system/multi-user.target.wants/chrome-remote-desktop@sepiabrown.service: Read-only file system
[0107/111426.778976:ERROR:daemon_controller_delegate_linux.cc(204)] Failed to start host.
`

So I had added the code below in my NixOS module(`configuration.nix`). I copied the basic form from `${pkgs.chrome-remote-desktop}/lib/systemd/system/chrome-remote-desktop@.service`
```
systemd.services.chrome-remote-desktop = {
      enable = true;
      unitConfig = {
        Description = "Chrome Remote Desktop instance for ${cfg.user}";
        After = [ "network.target" ];
      };
      serviceConfig = {
        Type = "simple";
        User = cfg.user;
        Environment = "XDG_SESSION_CLASS=user XDG_SESSION_TYPE=x11";
        # Environment = { 
        #   XDG_SESSION_CLASS = "user";
        #   XDG_SESSION_TYPE = "x11";
        # };
        PAMName = "chrome-remote-desktop";
        TTYPath = "/dev/chrome-remote-desktop";
        ExecStart = "${pkgs.chrome-remote-desktop}/opt/google/chrome-remote-desktop/chrome-remote-desktop --start --new-session";
        ExecReload = "${pkgs.chrome-remote-desktop}/opt/google/chrome-remote-desktop/chrome-remote-desktop --reload";
        ExecStop = "${pkgs.chrome-remote-desktop}/opt/google/chrome-remote-desktop/chrome-remote-desktop --stop";
        # Log output to the journal
        StandardOutput = "journal";
        # Use same fd as stdout
        StandardError = "inherit";
        # Must be kept in sync with RELAUNCH_EXIT_CODE in linux_me2me_host.py
        RestartForceExitStatus = "41";
      };
      wantedBy = [ "multi-user.target" ];
};
```
But the error message doesn't change.

It feels like I'm just a step away!

P.S. How did you diagnosed my error such that it may be related to `systemd`? If you searched, what was the keyword? Or is it from your abundunt experience related to the nix packaging errors?
