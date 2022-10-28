From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is not overriding/specializing a systemd template unit file
Date: Fri, 28 Oct 2022 19:46:34 +0000
Message-ID: <80933.c1295396500@nixpkgs.nixlore.dev>
In-Reply-To: <80933@nixpkgs.nixlore.dev>
References: <80933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-1295396500
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR https://github.com/NixOS/nixpkgs/pull/186314 is now merged into master, which fixes this issue. A working example in case of a nspawn instance:

```nix
{
  systemd.services."systemd-nspawn@archlinux" = {
    wantedBy = [ "machines.target" ];
    overrideStrategy = "asDropin";
  };
}
```
