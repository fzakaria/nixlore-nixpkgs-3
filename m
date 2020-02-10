From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 10 Feb 2020 19:49:19 +0000
Message-ID: <75389.rc377279643@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.d0d47d03e99c@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.d0d47d03e99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r377279643
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
> @@ -2,15 +2,147 @@
> [...]
> +    # installation CD.
> +    security.pam.services.slim = { allowNullPassword = true; startSession = true; };
> +
> +    # Allow slimlock to work.
> +    security.pam.services.slimlock = {};
> +
> +    environment.systemPackages = [ pkgs.slim ];
> +

add as maintainer
