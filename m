From: "xor-xor" <xor-xor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Fri, 13 Nov 2015 23:05:43 +0000
Message-ID: <8451.c156583715@nixpkgs.nixlore.dev>
In-Reply-To: <8451@nixpkgs.nixlore.dev>
References: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451#issuecomment-156583715
X-GitHub-Login: xor-xor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calvinchengx and @wkennington: same situation here - I had to delete `/var/db/postgresql` dir and reinstall postgresql to make it work after restart.

```
$ nixos-version
16.03pre71289.7ae05ed (Emu)
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```

Relevant part from `/etc/nixos/configuration.nix`:

```
services.postgresql = {
  enable = true;
  package = pkgs.postgresql;
};
```

EDIT: I've just realized that it wasn't due to a restart - it was something else (some combination of `nix-collect-garbage -d`, `nixos-rebuild switch` and `package = pkgs.postgresql94` instead of `package = pkgs.postgresql` - if that difference matters at all). Seems to be working fine now (except that I have to restore the contents of my db).
