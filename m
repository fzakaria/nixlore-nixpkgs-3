From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Mon, 23 Jan 2023 22:26:59 +0000
Message-ID: <77971.c1401093980@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-1401093980
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did anyone try playing around with the `systemd.services.nixos-upgrade` service? I feel like using [this](https://unix.stackexchange.com/a/495013) as a starting place is going to yield results... but have not tried myself.

I added this to my configuration:

```nix
  systemd.services.nixos-upgrade.serviceConfig = {
    # https://unix.stackexchange.com/questions/436791/limit-total-memory-usage-for-multiple-instances-of-systemd-service
    # This doesn't prevent it from using swap
    MemoryHigh = [ "500M" ];
    MemoryMax = [ "2048M" ];

    # https://unix.stackexchange.com/questions/494843/how-to-limit-a-systemd-service-to-play-nice-with-the-cpu
    CPUWeight = [ "20" ];
    CPUQuota = [ "85%" ];
    IOWeight = [ "20" ];
  };
```

After a `nixos-rebuild` I can see the changes in the service `cat /etc/systemd/system/nixos-upgrade.service`.
I'll report back on how well this works once I figure out a way to test that.

my autoUpgrade option is set like this rn:
```nix
  # Auto Upgrade
  system.autoUpgrade = {
    enable = true;
    # dates = "22:14";
    flake = "${location}#${host}"; # my flake online uri is for example github:yeshey/nixos-config#laptop
    flags = [
      "--upgrade" # upgrade NixOS to the latest version in your chosen channel
      "--option fallback false" # fallback false should force it to use pre-built packages (https://github.com/NixOS/nixpkgs/issues/77971)
      "--update-input nixos-hardware --update-input home-manager --update-input nixpkgs" # To update all the packages
      # "--commit-lock-file" # commit the new lock file with git
    ];
    allowReboot = false; # set to false
  };
```
