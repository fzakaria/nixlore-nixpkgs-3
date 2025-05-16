From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Fri, 16 May 2025 14:39:55 +0000
Message-ID: <78366.c2886917189@nixpkgs.nixlore.dev>
In-Reply-To: <78366@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#issuecomment-2886917189
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkaito @yorickvP Is there a reason why this doesn't also allow just a plain Nix `path`, e.g. `./myimage.tar`?

```nix
        imageFile = mkOption {
          type = with types; nullOr package;
```

The use location suggests that it should work:

https://github.com/NixOS/nixpkgs/blob/5d736263df906c5da72ab0f372427814de2f52f8/nixos/modules/virtualisation/oci-containers.nix#L315
