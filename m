From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos: add environment.gnome3.enableExtensions
Date: Sun, 27 Oct 2024 14:17:00 +0000
Message-ID: <46433.c2440041987@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-2440041987
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you doing this via home-manager?

Using the dconf module. For example:

```nix
{ pkgs, lib, ... }:

let
  # Make widgets smaller to not clip other widgets (default: 100).
  graphWidth = 95;
in
{
  dconf.settings."org/gnome/shell".enabled-extensions = [
    pkgs.gnomeExtensions.system-monitor-next.extensionUuid
  ];

  dconf.settings = {
    "org/gnome/shell/extensions/system-monitor" = {
      # Highlight IO wait with dark red
      cpu-iowait-color = "#a40000ff";

      disk-display = true;
      # In the default color scheme it's impossible to separate reads and
      # writes.
      disk-read-color = "#00ff00ff"; # bright green
      disk-write-color = "#ff0000ff"; # bright red

      cpu-graph-width = graphWidth;
      memory-graph-width = graphWidth;
      net-graph-width = graphWidth;
      disk-graph-width = graphWidth;
    };
  };
}
```

> I looked at [your repo](https://github.com/bjornfor/nixos-config/) but I see it's been a while since that mirror got an update

Yes, I intentionally stopped updating it.
