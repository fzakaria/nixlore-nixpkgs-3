From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-session: always run /etc/set-environment on startup
Date: Sun, 06 Oct 2019 21:02:56 +0000
Message-ID: <70501.c538787835@nixpkgs.nixlore.dev>
In-Reply-To: <70501@nixpkgs.nixlore.dev>
References: <70501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70501#issuecomment-538787835
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems there's a patch upstream where they copy the same spawn_session code in GDM to gnome-session

Yeah, I tried to patch it like gdm without success (tried with `variable_blacklist` and `variable_unsetlist`, though without the unsetenv on logout patch). I find this solution a lot cleaner tbh, and possibly more robust as we don't have to rely on gnome-session cleaning up after itself correctly.

I mean we want gnome-session to always source the environment on startup, so unsetting `__NIXOS_SET_ENVIRONMENT_DONE` just before running the logging shell is straight forward and makes sense to me.
