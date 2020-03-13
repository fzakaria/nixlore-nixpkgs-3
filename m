From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 20:26:51 +0000
Message-ID: <82461.rc392452680@nixpkgs.nixlore.dev>
In-Reply-To: <82461.rc392437439@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.rc392437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392452680
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -39,7 +40,81 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  checkMaintainer =
> +    let
> +      fetchId = github:
> +        let response = builtins.fetchurl "https://api.github.com/users/${github}";

Oh I didn't even see that code. GitHub collapses it because it's too big. Please don't mix code and data.
I recommend to check the ids without Nix. It can be made to work with fixed output derivations; it's a fun exercise, but not something to depend on.
