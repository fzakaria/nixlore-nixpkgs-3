From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] tree-wide: use systemctl of running system
Date: Thu, 21 May 2020 09:06:47 +0000
Message-ID: <88492.c631975044@nixpkgs.nixlore.dev>
In-Reply-To: <88492@nixpkgs.nixlore.dev>
References: <88492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88492#issuecomment-631975044
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes a bunch of things depend on the filesystem layout of NixOS. If we want to say "use the ambient systemctl", would it not be reasonable to just take it from `PATH` and have it be a true runtime dependency?

In some of these cases, `systemctl` isn't available in `$PATH`. Most of the changes here are inside NixOS module code, writing unit files, so assuming NixOS seems reasonable.

In terms of patching applications people might install with Nix on non-NixOS - I didn't look through all of these. The only 3 changes in this PR don't seem critical:

 - `displaylink` and `autorandr` only refer to `systemctl` in some udev contexts, which aren't managed when using on non-NixOS
  - `deepin.dde-control-center` refers to `systemctl` in some dbus `.policy` file, which also likely isn't used when using outside of NixOS
