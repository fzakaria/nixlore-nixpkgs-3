From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is not overriding/specializing a systemd template unit file
Date: Thu, 03 Jun 2021 18:06:08 +0000
Message-ID: <80933.c854073525@nixpkgs.nixlore.dev>
In-Reply-To: <80933@nixpkgs.nixlore.dev>
References: <80933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-854073525
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried this:

```
  systemd.packages = [
    (pkgs.runCommandNoCC "machines" {
      preferLocalBuild = true;
      allowSubstitutes = false;
    } ''
      mkdir -p $out/etc/systemd/system/machines.target.wants/
      ln -s /etc/systemd/system/systemd-nspawn@.service $out/etc/systemd/system/machines.target.wants/systemd-nspawn@debian.service # fixed this line
      '')
  ];

```

where I put the symlink in `$out/etc/systemd/system/machines.target.wants/` instead of `$out/etc/systemd/system/` but then the symlink is correctly created in `/nix/store/*-machines/etc/systemd/system/machines.target.wants/systemd-nspawn@debian.service` but is not copied in the real `/etc`
