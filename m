From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Sat, 14 Mar 2020 13:10:52 +0000
Message-ID: <82461.rc392587368@nixpkgs.nixlore.dev>
In-Reply-To: <82461.rc392437439@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.rc392437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392587368
X-GitHub-Login: infinisil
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

The code here would only be executed for ones where it's missing, which after this PR should be only single digit numbers ever. But yeah that's another concern.
