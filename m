From: "muradbu" <muradbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Wed, 11 Sep 2024 14:46:48 +0000
Message-ID: <21460.c2343890504@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-2343890504
X-GitHub-Login: muradbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue now on a multi-user system with user services intended to be enabled by users individually. So I'm leaving this here in hopes of coming across a solution or workaround.

After a reboot all services are enabled for every user, but *not* for the root user as described in the original post. System users seem to be unaffected as well.

This is unfortunate because it unnecessarily hogs resources when there are a lot of users. Manually disabling services is moot:
```
systemctl --user disable jellyfin
The following unit files have been enabled in global scope. This means
they will still be started automatically after a successful disablement
in user scope:
jellyfin.service
```

An example of such a service:
```nix
  systemd.user.services.jellyfin = {
    enable = true;
    after = [ "network.target" ];
    wantedBy = [ "default.target" ];
    description = "Jellyfin";
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.jellyfin}/bin/jellyfin";
    };
  };
```

Removing `wantedBy = [ "default.target" ];` prevents it I think (not tested with a reboot), but I think runs into what @ToxicFrog says here:

> in case (2), the service cannot be mutably managed by individual users using systemctl --user enable/disable. (It can still be managed but you have to do the mkdir and ln commands by hand.)

```
systemctl --user enable jellyfin
Created symlink /home/murad/.config/systemd/user/jellyfin.service → /nix/store/dq5f30ik76jfwrc8r3vhwg95qhaw6vp0-unit-jellyfin.service/jellyfin.service.
The unit files have no installation config (WantedBy=, RequiredBy=, UpheldBy=,
Also=, or Alias= settings in the [Install] section, and DefaultInstance= for
template units). This means they are not meant to be enabled or disabled using systemctl.

Possible reasons for having these kinds of units are:
• A unit may be statically enabled by being symlinked from another unit's
  .wants/, .requires/, or .upholds/ directory.
• A unit's purpose may be to act as a helper for some other unit which has
  a requirement dependency on it.
• A unit may be started when needed via activation (socket, path, timer,
  D-Bus, udev, scripted systemctl call, ...).
• In case of template units, the unit is meant to be enabled with some
  instance name specified.
```

I'm considering the following:
- writing services the non-nix way
- omitting `wantedBy = [ "default.target" ];` and script my own behavior which replaces `systemctl enable` functionality

Edit: loosely related [issue](https://github.com/NixOS/nixpkgs/issues/26128#issuecomment-525271326). I'm going to look into per-user services using home-manager first.

I'd like to hear how others deal with this.
