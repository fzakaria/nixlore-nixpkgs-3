From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.daemonNiceLevel has no effect on nix-daemon
Date: Fri, 12 Jun 2015 10:47:27 +0000
Message-ID: <8303.c111446156@nixpkgs.nixlore.dev>
In-Reply-To: <8303@nixpkgs.nixlore.dev>
References: <8303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8303#issuecomment-111446156
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see anything like that:

```
# cat /etc/systemd/system/nix-daemon.service
[Unit]
Description=Nix Daemon
RequiresMountsFor=/nix/store
RequiresMountsFor=/nix/var
ConditionPathIsReadWrite=/nix/var/nix/daemon-socket

[Service]
ExecStart=@/nix/store/xf667rba4zrg3iwfl7hn8caf2kjjwn4a-nix-1.9pre4153_b64988b/bin/nix-daemon nix-daemon --daemon
KillMode=process
```

The `nix-daemon` process certainly isn't running with nice level 20, like I configured.
