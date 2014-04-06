From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create 'postgres' user and use pg_isready
Date: Sun, 06 Apr 2014 11:43:16 +0000
Message-ID: <2147.c39666216@nixpkgs.nixlore.dev>
In-Reply-To: <2147@nixpkgs.nixlore.dev>
References: <2147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2147#issuecomment-39666216
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by using the following `.nix` system configuration:

```
{ config, pkgs, ... }:
{
  services.postgresql.enable = true;
  services.postgresql.package = pkgs.postgresql92;
}
```

I build a VM from commit 2ea7c908^, which is just before I changed the `initdb` user. I then changed to the tip of this branch, and built a new VM. The VM has a `root` and a `postgres` user, and seems to start up successfully as expected.
