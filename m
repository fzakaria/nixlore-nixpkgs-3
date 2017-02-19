From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Sun, 19 Feb 2017 20:41:55 +0000
Message-ID: <22948.c280947201@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-280947201
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin can you point me to the patch?

For docker the workaround is to add this in the configuration.nix:
```nix
{
  boot.kernelParams = [
    "systemd.legacy_systemd_cgroup_controller=1"
  ];
}
```
See https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=843509
