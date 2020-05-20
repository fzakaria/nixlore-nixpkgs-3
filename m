From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Wed, 20 May 2020 18:24:21 +0000
Message-ID: <88101.c631645008@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-631645008
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `DBUS_SESSION_BUS_ADDRESS` would only be set inside the systemd user session. I imagine the variable would not be available to the user environment as a whole.

I'm curious, though, why you aren't getting the "Unit xyz.service not found" error for dbus activated services. For example Gnome Terminal. Search for "Error constructing proxy" in https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-341860410 to see what I mean. Is you gnome-terminal package installed in the system or user profile?
