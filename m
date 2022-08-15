From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Mon, 15 Aug 2022 12:11:40 +0000
Message-ID: <54707.c1214942652@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1214942652
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikiVanousek manually adding `/tmp` to `fileSystems` in `configuration.nix` maybe, and specifying the size explicitly as an option, e.g.
```nix
fileSystems."/tmp" = {
  device = "tmpfs";
  fsType = "tmpfs";
  options = ["noatime" "nodev" "size=8G"];
};
```
