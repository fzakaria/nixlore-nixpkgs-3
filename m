From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Sat, 03 Feb 2018 13:03:16 +0000
Message-ID: <33787.c362804563@nixpkgs.nixlore.dev>
In-Reply-To: <33787@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#issuecomment-362804563
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here's the current status.

The easiest way to install the Digitalbitbox application is by adding

```nix
{
  programs.digitalbitbox.enable = true;
}
```

to your nixos-configuration which will install the `digitalbitbox` package and apply the udev rules by enabling the digitalbitbox hardware module.

That `programs.digitalbitbox.enable = true` line is basically equivalent to:

```nix
{
  environment.systemPackages = [ pkgs.digitalbitbox ];
  hardware.digitalbitbox.enable = true;
}
```

The hardware module for digitalbitbox simply allows the udev rules by means of

```nix
{
  services.udev.packages = [ pkgs.digitalbitbox ];
}
```
