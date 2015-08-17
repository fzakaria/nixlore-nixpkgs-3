From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Mon, 17 Aug 2015 19:43:29 +0000
Message-ID: <8160.c131939938@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-131939938
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related thing that I got burned by today; specifically entering invalid stuff into `nix.extraOptions`:

```
Aug 17 22:31:09 kbuilder systemd[1]: Started Nix Daemon.
Aug 17 22:31:09 kbuilder nix-daemon[12307]: error: configuration option ‘build-cache-failure’ should be either ‘true’ or ‘false’, not ‘1’
Aug 17 22:31:09 kbuilder systemd[1]: nix-daemon.service: main process exited, code=exited, status=1/FAILURE
Aug 17 22:31:09 kbuilder systemd[1]: Unit nix-daemon.service entered failed state.
Aug 17 22:31:09 kbuilder systemd[1]: nix-daemon.service failed.
```

After this all/most nix commands stopped working, including `nixos-rebuild`. Though it's still not too hard to recover from this (the GRUB menu / running `switch-to-configuration` of old profile manually), it'd be nice to avoid that.
