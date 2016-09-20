From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN not working inside container
Date: Tue, 20 Sep 2016 07:42:23 +0000
Message-ID: <18708.c248227752@nixpkgs.nixlore.dev>
In-Reply-To: <18708@nixpkgs.nixlore.dev>
References: <18708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-248227752
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out why OpenVPN works with `nixos-container run`: it uses `nsenter` to get an environment similar to that of the container, but doesn't switch cgroups, so it's not really comparable with how the systemd service is run. When I open a shell with `machinectl shell vpn` I get a "real" session inside the container and when I manually run OpenVPN it also fails to open the tun device, just like the service.

@edolstra Why does `nixos-container` use `nsenter` instead of just `machinectl shell`? It seems like `nsenter` doesn't give you the complete environment of the container leading to surprising results.
