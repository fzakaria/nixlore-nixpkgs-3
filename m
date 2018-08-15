From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Wed, 15 Aug 2018 20:30:30 +0000
Message-ID: <45075.c413325876@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-413325876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 That would be 1.1.0.

```ShellSession
$ cat /etc/fwupd/uefi.conf 
[uefi]
OverrideESPMountPoint=/boot
```

@tadfisher Adding the following to your `configuration.nix` should work:

```nix
systemd.services.fwupd.serviceConfig.ExecStart = [
  "" # we need to clear the attribute first (see the last paragraph of https://www.freedesktop.org/software/systemd/man/systemd.unit.html#id-1.14.3)
  "${pkgs.fwupd}/libexec/fwupd/fwupd --verbose"
];
```
