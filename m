From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Tue, 23 Mar 2021 03:36:51 +0000
Message-ID: <73095.c804591591@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-804591591
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that would be fun to try as I don't think it's the udev settle thing that does it - we are dealing with a race condition here (see https://github.com/sddm/sddm/issues/1316) and I think that udev-settle just takes long enough for the devices to be in place. 

Instead of your workaround, can you try adding `systemd.services.display-manager.serviceConfig.ExecStartPre = "/bin/sh -c 'sleep 3'";` to see if *any* delay will work. My guess is that it will.
