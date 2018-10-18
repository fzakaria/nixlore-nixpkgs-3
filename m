From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Openafs security updates
Date: Thu, 18 Oct 2018 08:29:36 +0000
Message-ID: <48571.c430921958@nixpkgs.nixlore.dev>
In-Reply-To: <48571@nixpkgs.nixlore.dev>
References: <48571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48571#issuecomment-430921958
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error comes from the nixos client module in `nixos/modules/services/network-filesystems/openafs/client.nix`:
```
module = mkOption {
          default = config.boot.kernelPackages.openafs;
          type = types.package;
          description = "OpenAFS kernel module package. MUST match the userland package!";
        };
```
nix-instantiate does not like the `default` assignment anymore. Replacing the package name with `null` fixes this particular issue but destroys the semantics...
