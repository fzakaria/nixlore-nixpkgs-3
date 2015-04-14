From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Tue, 14 Apr 2015 10:06:30 +0000
Message-ID: <7370.c92736490@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-92736490
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it would be good to make this co-exist with the user data format used by NixOps (e.g., encode the `configuration.nix` data in some way), and only perform the nixos-rebuild if the user data contains a `configuration.nix`. That way, we don't need to create multiple AMIs.

It could be something like:

```
ec2-run-instances --user-data "NIXOS_CONFIGURATION: `base64 -w0 ./my-config.nix`"
```
