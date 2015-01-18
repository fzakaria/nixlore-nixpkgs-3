From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 11:51:57 +0000
Message-ID: <5819.c70405205@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70405205
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arno, I solved the `deadline` scheduler thing by adding this snippet to my `configuration.nix` file:
> 
>    systemd.services.set-io-scheduler = {
>      description = "Configure I/O Scheduler";
>      wantedBy = [ "multi-user.target" ];
>      unitConfig.RequiresMountsFor = "/sys/block/sda/queue";
>      serviceConfig = {
>        Type = "oneshot";
>        ExecStart = "${pkgs.stdenv.shell} -c 'echo deadline >/sys/block/sda/queue/scheduler'";
>      };
>    };

For the record: of nine non-empty lines only one actually describes
something that the user cares about...

I thing we have something like boot.postBootCommands, though.
