From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run nginx-config-reload as the nginx user and group
Date: Mon, 27 Apr 2020 23:47:13 +0000
Message-ID: <85820.c620293723@nixpkgs.nixlore.dev>
In-Reply-To: <85820@nixpkgs.nixlore.dev>
References: <85820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85820#issuecomment-620293723
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli would `AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];` fix the issue in mean time, as @Izorkin proposed?

This won't help. The `nginx-config-reload` unit runs `nginx -t` if the real nginx is already running. So even if it'd have `CAP_NET_BIND_SERVICE`, it still couldn't bind, as the socket is already in use by the real nginx process.

Also, on @Izorkin 's proposed alternative: This will still chown state files around, while the real nginx is still running.

I'm more in favor of not executing `nginx -t` at all, and just handling nginx reloads via the original `systemctl reload nginx.service`. What was the reason for this separate unit in first place?
