From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Thu, 30 May 2019 12:08:42 +0000
Message-ID: <62153.c497307894@nixpkgs.nixlore.dev>
In-Reply-To: <62153@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#issuecomment-497307894
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg 
> a. avahi upstream provides a systemd unit file - we don't need our own service def (except for the activation)

Regarding `avahi-daemon.socket` the [unit file shipped with avahi](https://github.com/lathiat/avahi/blob/v0.7/avahi-daemon/avahi-daemon.socket.in) is not different from the one in nixpkgs.
Our definition for `avahi-daemon.service` has a small diff compared to [upstream](https://github.com/lathiat/avahi/blob/v0.7/avahi-daemon/avahi-daemon.service.in):
- we do not specify `ExecReload`, which I think makes sense, because we do not have our avahi config file in the build output of avahi
- we specify the extra `path` entries and `LD_LIBRARY_PATH`
- we don't speficy the unit's `Alias`

As I am not quite sure what you meant, could you maybe elaborate on why we don't need our own service definition?

> b. Why are we removing the static uid/gid?

The service [doesn't handle a lot of files](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix#L5-L7) and the ones that are handled by avahi don't rely on a static uid. Also, as the user was not even in the avahi group until now, the gid was never used - instead the group `nogroup` was.

Maybe you thought of a reason to keep the static uid?
