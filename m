From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Thu, 23 May 2019 06:21:05 +0000
Message-ID: <30459.c495083501@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-495083501
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to this ancient problem:

Last night gchristensen and I were talking a bit about this problem. in the end he suggested to add a 

```
    systemd.services.wireguard-wg[...].serviceConfig.Restart = "on-failure";
    systemd.services.wireguard-wg[...].serviceConfig.RestartSec = "5s";
```

To the configuration.nix so that it will restart. However during rebuilding it complained that restart on failure does not go hand-in-hand with "oneshot" systemd type. (There's also an issue on systemd tracker that asks for adding retry on failure to oneshot type:  https://github.com/systemd/systemd/issues/2582 ).

So, I tried to alter the oneshot type to simple by altering

```
          Type = "oneshot";
```
to
```
          Type = "simple";
```

in the `https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wireguard.nix#L248` file.


Since I didn't know the proper syntax to add `RestartSec = "5s";` in the nix file there, I did just add
```
    systemd.services.wireguard-wg[...].serviceConfig.RestartSec = "5s";
```

to the `configuration.nix`


After that I did rebuild and it works fine. It will now re-try to connect to the wg vpns even if first attempt isn't successfull.


Currently my notebook connects to 3 wg vpns with this and I've had several reboots (for testing) and they always came back up again.


So the question is: What is the benefit of "oneshot" compared to "simple" since "oneshot" seems to prevent wg coming up properly when using a domain name as server traget instead of an ip address.
