From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:20:52 +0000
Message-ID: <82932.rc394922573@nixpkgs.nixlore.dev>
In-Reply-To: <82932.r377582544@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev> <82932.r377582544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r394922573
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -17,34 +16,36 @@
> [...]
>                      ".${lib.substring 0 8 self.lastModified}.${self.shortRev or "dirty"}";
>                    system.nixos.revision = lib.mkIf (self ? rev) self.rev;
>                  }
>                ];
> -          });
> -      };
> +            }
> +            );

these two should be collapsed. I think the rule is that if N containers are opened on the same line, then they should be closed on the same line as well
