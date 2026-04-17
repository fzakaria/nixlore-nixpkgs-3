From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Fri, 17 Apr 2026 12:51:54 +0000
Message-ID: <368449.c4268126461@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-4268126461
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260417125154.RY_uRsBhaJ-9Y4hli6DB2q_mtuA_0x9Oa3UQ5TRO1dg@z>

I occasionally stumbled over this issue while setting up new hosts. Today, I made my own solution using the structured nixpkgs tmpfiles functions. This allows selectively changing e.g. the permissions. Only downside: It may have a double slash (e.g. for `/` it's `//.snapshots`) that could be fixed.
I have chosen the `v` type, but it's probably wise to use the `Q` type for nixpkgs.
I also now see that I have chosen other permissions...

Only afterwards I was thinking about why this isn't in nixpkgs.
```nix
  systemd.tmpfiles.settings = {
    "snapper-subvolumes" = lib.mapAttrs' (_: value:
      lib.nameValuePair "${value.SUBVOLUME}/.snapshots" {
        v = {
          user = "root";
          group = "root";
          mode = "0700";
        };
      })
    config.services.snapper.configs;
  };
```
