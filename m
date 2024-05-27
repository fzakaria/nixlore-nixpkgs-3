From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Mon, 27 May 2024 01:27:08 +0000
Message-ID: <77971.c2132488655@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-2132488655
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, how I'm working around this problem right now in [my config](https://github.com/Yeshey/nixOS-Config), is by using substituters to hopefully grab as many packages from caches as possible. ([in my config](https://github.com/Yeshey/nixOS-Config/blob/main/modules/nixos/mySystem/default.nix), also, in case of [non nixos systems with home-manager](https://github.com/Yeshey/nixOS-Config/blob/main/modules/home-manager/myHome/non-nixos.nix), this is heavily based in [LongerHV's](https://github.com/LongerHV) [nixos-configuration](https://github.com/LongerHV/nixos-configuration/tree/master), thats what you should probably look at):

```nix

let
  # Extra caches to pull from (taken from https://discourse.nixos.org/t/package-building-in-flake-despite-provided-substitutes/18107)
  substituters = {
    cachenixosorg = {
      url = "https://cache.nixos.org";
      key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
    };
    cachethalheimio = {
      url = "https://cache.thalheim.io";
      key = "cache.thalheim.io-1:R7msbosLEZKrxk/lKxf9BTjOOH7Ax3H0Qj0/6wiHOgc=";
    };
    numtidecachixorg = {
      url = "https://numtide.cachix.org";
      key = "numtide.cachix.org-1:2ps1kLBUWjxIneOy1Ik6cQjb41X0iXVXeHigGmycPPE=";
    };
    nrdxpcachixorg = {
      url = "https://nrdxp.cachix.org";
      key = "nrdxp.cachix.org-1:Fc5PSqY2Jm1TrWfm88l6cvGWwz3s93c6IOifQWnhNW4=";
    };
    nixcommunitycachixorg = {
      url = "https://nix-community.cachix.org";
      key = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
    };
    nixgaming = {
      url = "https://nix-gaming.cachix.org";
      key = "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4=";
    };
  };
in
{

    nix = let
      mySubstituters = mapAttrsToList (name: value: name) substituters; # mapAttrsToList: https://ryantm.github.io/nixpkgs/functions/library/attrsets/#function-library-lib.attrsets.mapAttrsToList
in {
    [...]
        substituters = map (x: substituters.${x}.url) mySubstituters;
        trusted-public-keys = map (x: substituters.${x}.key) mySubstituters;
    };
```

and besides that, in my laptop system, I set a systemd service that runs only when I poweroff once per week and updates the system, so I essencialy abandoned the normal `system.autoUpgrade.enable` configuration. [This](https://github.com/Yeshey/nixOS-Config/blob/main/modules/nixos/mySystem/autoUpgradesOnShutdown.nix) is the service in my config, and [here](https://www.reddit.com/r/NixOS/comments/f3twx0/comment/l3rzd5f/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button) is my explanation on Reddit of it, that I'll repost below as well:

using the normal system.autoUpgrades option creates a systemd service called nixos-upgrade, but overriding that was giving me headaches so I made my own service, you can see in [my config](https://github.com/Yeshey/nixOS-Config/blob/70b8014350dabf1c55013fa27f88e48e272c8c2b/modules/nixos/mySystem/autoUpgradesOnShutdown.nix) the final service I'm using.

So I tried a bunch of ways to do this through a systemd service, there are a couple ways to do it, [see my messy comments if you're interested](https://github.com/Yeshey/nixOS-Config/blob/70b8014350dabf1c55013fa27f88e48e272c8c2b/modules/nixos/mySystem/autoUpgradesOnShutdown.nix), here is the one I settled with:

            systemd.timers."my-nixos-upgrade" = {
              wantedBy = [ "timers.target" ];
              timerConfig = {
                Persistent = true; # If missed, run on boot (https://www.freedesktop.org/software/systemd/man/systemd.timer.html)
                OnCalendar = "Fri *-*-* 20:00:00"; # Every Friday at 19:00 activate (then when shutdown, will run the upgrade)
                Unit = "my-nixos-upgrade.service";
              };
            };
            systemd.services."my-nixos-upgrade" = {
              # runs on shutdowns, but nor reboots, caveat: if it's activated and you reboot instead of shutdown, it'll only update next week
              preStop = ''
                if ! systemctl list-jobs | egrep -q 'reboot.target.*start'; then
                  echo "test7 poweroff" > ~/Downloads/test7.txt 
                fi
              '';
              unitConfig = {
                Conflicts="reboot.target";
              };
              serviceConfig = {
                #User = "yeshey";
                Type = "oneshot";
                RemainAfterExit="true";
              };
        # make sure internet and domain name resolution are still active
        # With network manager, you will always need to set "let all users connect to this network", so you still have internet after logging out
        wants = [ "network-online.target" "nss-lookup.target" ];
        after = [ "network-online.target" "nss-lookup.target" ]; # will run before network turns of, bc in shutdown order is reversed
        requires = [ "network-online.target" "nss-lookup.target" ];
        
              #wantedBy = [ "multi-user.target" ]; # uncomment this so it runs on every shutdown, won't need the timer anymore
            };

So this creates a systemd service that is activated by a timer, it only has a stop script, when the computer shuts down, the stop script is executed, so we put there our code to upgrade, change the line `echo "test7 poweroff" > \~/Downloads/test7.txt` to have your upgrade code. The line `wantedBy = [ "multi-user.target" ];` is commented so our service is not always active and doesn't run on every shutdown, it is activated on Fridays at 19:00 (or on the next boot if it was powered off because of `Persistent`) and then run on shutdown.

With `unitConfig.Conflicts="reboot.target";` and the check `if ! systemctl list-jobs | egrep -q 'reboot.target.*start'; then` in the script, it makes sure the upgrade is only executed on a shutdown and not on a reboot. One caveat is that if you reboot when it was activated, it will not upgrade and on powering on the service won't be activated, so it will only upgrade now next week if you shutdown and not reboot then.

If your upgrade requires Internet you might have trouble if you're using network manager because you need internet before the login or after logout, if you're connected through ethernet or have a configuration for your own wifi without network manager it will be fine, but having network manager, you'll have to store passwords for all users: [https://imgur.com/duouAH0](https://imgur.com/duouAH0)

And check all users may connect to this network: [https://imgur.com/z729fZg](https://imgur.com/z729fZg)

And you'll have to do this for every new wifi you connect to where you want upgrades to work. I still havent figured out a way to have this declaritivley.


For detecting if powering off and not anything else like hybernate or logoff, IM actually using this now:
```nix
          if ! systemctl list-jobs | egrep -q 'poweroff.target.*start'; then

            echo "will not poweroff, doing something else, not upgrading..."
            # but then I should activate the timer again right? otherwise, it will only get activated next week...

          else
            echo "Is powering off, upgrading..."
```
