From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Mon, 25 Feb 2019 00:45:47 +0000
Message-ID: <56227.c466836381@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466836381
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij 

> Nope, `mkUse`'s `extra` is exactly "late `apply`". It does exactly the same thing as `apply` but after the resulting `.config` was evaluated instead of after merging of values was completed.

Oh, so I misread something, I thought the following:

      wayland = mkUse {
        feature = "Wayland";
        default = !use.noGraphics;
        extra = whenDisabled {
          waylandSupport = false;
          withWayland = false;
        };
      };

would be an option definition that sets the options `waylandSupport` and `withWayland` when it's disabled, which is what one would expect, but that seems to actually not be the case. So it just creates an arbitrary attribute set (without any semantic meaning), dependent on the option value. I still don't think that's a good idea, but it's not as bad as I originally thought.
