From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Tue, 21 Jan 2020 10:17:56 +0000
Message-ID: <77734.c576613365@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-576613365
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if there was a compromise that meant the system admin could declare which users OneDrive is enabled for?
```nix
{
  services.onedrive.package = pkgs.onedrive;

  services.onedrive.users."ian" = {
    enable = true;
    configDirs = [ ".config/onedrive" ".config/office365" ];
  };
}
```
This means the `systemd` services are controlled by the system administrator rather than users.

The module would only set up the services where declared users have a config file in one of the prescribed config directories.

`services.onedrive.users.<name?>.configDirs` would be optional, defaults to value of `services.onedrive.configDirs`.

`services.onedrive.configDirs` would be optional, defaults to `[ ".config/onedrive" ]`.

`configDirs` entries are always evaluated relative to the user's home dir.
