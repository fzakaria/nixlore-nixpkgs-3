From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] nixos/journald: add namespaces option
Date: Tue, 06 Oct 2026 15:22:39 +0000
Message-ID: <570239.rc4197154825@nixpkgs.nixlore.dev>
In-Reply-To: <570239.patch.f2e0a1ad94ad@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev> <570239.patch.f2e0a1ad94ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239#discussion_r4197154825
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006152239.rlHVUd-Sjwgvpm7yeY2ypXd8eq_UZ_vpSF3nxza1uh0@z>

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -60,9 +60,46 @@ in
> [...]
> +      );
> +    };
>    };
>  
>    config = {
> +    assertions = lib.mapAttrsToList (name: _: {
> +      assertion = builtins.match "[A-Za-z0-9:_.-]+" name != null;
> +      message = "services.journald.namespaces: `${name}` is not a valid journal namespace name.";

Please mention in this error what a valid namespace is, even if it's just repeating the regex. Otherwise that's not actionable for a user.
