From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: socket unit restart logic
Date: Mon, 12 Oct 2020 12:12:43 +0000
Message-ID: <33661.c707082554@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661#issuecomment-707082554
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is desired behaviour.    If the daemon already has an open socket; systemd will not start the `.socket` unit as it's not needed for activation at that point. The daemon is already succesfully listening.

If you want `nix-daemon.service` to restart whenever `nix-daemon.socket` restarts; such that it gets handed a  socket FD with new settings from the `nix-daemon.socket` unit; you should add an explicit `Requires=nix-daemon.socket` to `nix-daemon.service`. However because `nix-daemon.service` works fine without socket activation; you don't _need_ to add this, and the failure for the `.socket` to restart is acceptable I think.

this is  documented in the man-page

> No implicit WantedBy= or RequiredBy= dependency from the socket to the service is added. This means that the service may be started without the socket, in which case it must be able to open sockets by itself. To prevent this, an explicit Requires= dependency may be added.

I thus think failure to restart sockets should be silently ignored by the activation script. As it's by design. 


Edit: It sounds the problem is similar to what is happening here: https://github.com/systemd/systemd/issues/13271 https://github.com/systemd/systemd/issues/8102
