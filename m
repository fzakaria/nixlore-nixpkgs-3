From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 12:35:17 +0000
Message-ID: <76063.rc360354541@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360354541
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,225 @@
> [...]
> +            '';
> +          }
> +        ];
> +        # We use uniq here because conflicting definitions of the list of timers should
> +        # be brought to the attention of the user.  Just appending one to the other
> +        # usually would not make sense and definitely should not be done implicitly and
> +        # silently.
> +        type = types.uniq (types.listOf (types.submodule {

In general, the list type should be avoided if possible. And in this case this can work well by just having to name the timers such that this can be `attrsOf submodule`. This then also won't clear timers specified with the compatibility options if users set them.
