From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: add support for 'idle' IO scheduling class
Date: Fri, 17 Feb 2017 01:57:07 +0000
Message-ID: <22672.c280526329@nixpkgs.nixlore.dev>
In-Reply-To: <22672@nixpkgs.nixlore.dev>
References: <22672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22672#issuecomment-280526329
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely understand that perspective.  To play devil's advocate for a minute, though:

1) The `*.serviceConfig.*` options are not checked for correctness by nix, whereas purpose-built options like `daemonIONiceLevel` are.  It's much easier to discover `configuration.nix` typos etc. at `nix-build` time rather than by inspecting `systemctl status nix-daemon` output etc.

2) Most systemd options don't make sense for most services.  By "promoting" certain options like this, we help guide users to those that are most likely to make sense for each service.  (And limit our own maintenance overhead.)

WRT whether builds are starved: I've actually had the opposite problem, using `idle` has not had the effect I hoped for of making my desktop system more usable while builds are running in the background.  :-/
