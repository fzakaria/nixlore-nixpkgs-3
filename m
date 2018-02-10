From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vswitches : Fix vswitch-netdev.service going down just after startup
Date: Sat, 10 Feb 2018 11:43:30 +0000
Message-ID: <34586.c364645887@nixpkgs.nixlore.dev>
In-Reply-To: <34586@nixpkgs.nixlore.dev>
References: <34586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34586#issuecomment-364645887
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that the `bindsTo =  [ "vswitchd.service" (subsystemDevice n) ] ++ deps` binds to the current vswitch subsystem device (as well as other, such as interfaces comprises in the vswitch and the vswitchd service) : if any of those go down, then the service will be shutdown. This enables synchronisation between the kernel openvswitch device and the `-netdev.service` (meaning if you shut down the openvswitch device manually, this will be reflected on the `-netdev.service`).

After some more testing and reflexion, I have the following remarks on dependencies configured :
1. the `BindsTo=vswitchd.service` makes sense : if the service go down, all vswitches should be brought down
2. the `BindsTo=(subsystemDevice n)` could make sense : if the vswitch device is shutdown (by external events), the resulting `netdev` should go down (so that it can be brought back up)
3. the `BindsTo=deps` (interfaces member of the vswitch) does not make sense to me: if an interface of the vswitch goes down, the vswitch should be able to continue working with the other interfaces

Regardless of the issue mentioned in this PR, I think we should refactor the following dependencies like so:
```
bindsTo=["vswitchd.service" (subsystemDevice n)];
wants=deps;

```
Because:
- the vswitch should go up and should stay up if one of the interfaces fails
- the vswitch should shut down if vswitchd daemon shuts down

We should maybe to the same analysis for other services (e.g. bridges).

For the original issue, I have tested adding  `ovs-vsctl wait-until bridge ${n}` at the end of the pre-start script, but to no avail (I think add-br implicitly does that). I have had some success with adding `sleep 1` (positive result after multiple reboots).

The problem seems to be random, sometimes occurring when manually restarting the service, more frequently on reboots (but not consistently failing across reboots). This leads me to think that there is some kind of race condition, because the `-netdev.service` binds to the device it's creating. I don't know if this is a supported scenario by systemd and it is very specific to nixos : I haven't seen other distro is creating vswitches and associating interfaces in a systemd service (mostly because vswitch configuration is persistent in the openvswitch database, the user does it once and it is reactivated on reboots).

Maybe we should ask @tstrobel ("Thomas Strobel <ts468@cam.ac.uk>") who made the commits to the vswitchd, for more information ?
What do you think about the proposed refactoring ?
