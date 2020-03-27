From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use `systemd-run` for `nixos-container run` again
Date: Fri, 27 Mar 2020 13:31:29 +0000
Message-ID: <83432.c605002301@nixpkgs.nixlore.dev>
In-Reply-To: <83432@nixpkgs.nixlore.dev>
References: <83432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83432#issuecomment-605002301
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `systemd-run` might be the  wrong command here to be honest!  Stupid oversight on my side. `systemd-run` starts a new transient unit inside the container; which probably gets confused as it gets reloaded (Sounds like a systemd bug too to me? not sure) We should be running `machinectl shell <container-name> switch-to-configuration` that will probably just work
