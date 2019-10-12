From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-session: always run /etc/set-environment on startup
Date: Sat, 12 Oct 2019 07:56:06 +0000
Message-ID: <70501.c541298311@nixpkgs.nixlore.dev>
In-Reply-To: <70501@nixpkgs.nixlore.dev>
References: <70501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70501#issuecomment-541298311
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this didn't work completely. While crashing my session a bunch of times testing `nixos-rebuild switch` I noticed `sudo` not working again (ie. `/run/wrappers/bin` not being in the path`).

So I'd say we should work towards getting the pam environment to work correctly and rely on that. Getting the environment sourced correctly from the shell just doesn't work it seems :/
