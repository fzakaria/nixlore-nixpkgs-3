From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Fri, 20 May 2022 13:33:10 +0000
Message-ID: <54707.c1132907191@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1132907191
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `boot.tmpOnTmpfs = true`, but have a sizeable ZFS dataset for `/nix` I'd rather have builds take place in.
I've configured `nix-daemon` accordingly:
```nix
{
  systemd.services.nix-daemon = {
    environment.TMPDIR = "/nix/tmp";
  };

  systemd.tmpfiles.rules = [
    "d /nix/tmp 0755 root root 1d"
  ];
}
```
This seems to run builds in the right filesystem:
```
edef@jaguar ~> stat -c %d /tmp
53
edef@jaguar ~> stat -c %d /nix/tmp
30
edef@jaguar ~> cat (nix-build -E '(import <nixpkgs> {}).runCommand "stat" {} "stat -c %d . > $out"' 2>/dev/null)
30
```
Hopefully this ensures I can run parallel builds without them chewing through 32G of tmpfs (or ~64M inodes) and dying of `ENOSPC`.
