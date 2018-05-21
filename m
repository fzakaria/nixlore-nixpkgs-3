From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: strip /nixpkgs from nixpkgs channel
Date: Mon, 21 May 2018 21:28:44 +0000
Message-ID: <40016.c390788581@nixpkgs.nixlore.dev>
In-Reply-To: <40016@nixpkgs.nixlore.dev>
References: <40016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40016#issuecomment-390788581
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this commit (2cd7c1f19888ae73bf7ef0f41a45680cfb86334a) which actually creates the symlink in question has an explanation?
````
commit 2cd7c1f19888ae73bf7ef0f41a45680cfb86334a
Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
Date:   Wed Aug 5 17:29:08 2015 +0200

    Unify NixOS and Nixpkgs channel structure
    
    This is primarily to ensure that
    
      -I nixpkgs=https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz
    
    and
    
      -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz
    
    and
    
      -I nixpkgs=https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz
    
    behave consistently.
    
    It also allows installing packages via "nix-env -iA nixos.<pkg>"
    rather than "nixos.pkgs.<pkg>". It would be even better to allow
    "nixpkgs.<pkg>", but that requires a change to nix-channel.
````
