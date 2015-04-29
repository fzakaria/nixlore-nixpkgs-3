From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Wed, 29 Apr 2015 05:34:16 +0000
Message-ID: <7370.c97311845@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-97311845
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is that the `/etc/nixos/configuration.nix` that I put _inside_ the image isn't the configuration.nix that built the the image. That's what I meant by "unstable". If you took the image and did nothing but `nixos-rebuild switch` on it, it would change.

So instead, I build the image from an "external" configuration.nix that specifies that I want the machine to reconfigure itself on startup. Then after it does that, it reconfigures itself to not reconfigure itself anymore (because presumably the user doesn't ask for it to keep reconfiguring itself, although that's certainly a possibility too)

It's a little subtle and there's a phasing thing going on that makes it tricky to think about, I think.
