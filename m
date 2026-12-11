From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Fri, 11 Dec 2026 09:26:37 +0000
Message-ID: <600487.rc4885761005@nixpkgs.nixlore.dev>
In-Reply-To: <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4885761005
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211092637.G0oH6XQe7NlZ7vp3L3Ffx5e_m_0x23NE3dBjgDLiY-M@z>

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -10,7 +10,63 @@ let
> [...]
> +    ];
> +    trusted_servers = [
> +      "federation"
> +      "keys"
> +      "trusted_servers"
> +    ];
> +  };
> +  pathsToRemove =

Could we add a comment that this removes the *new* paths if the *old* paths are present?  I was confused for a bit thinking it was doing some kind of automatic rename by replacing the *old* paths with the *new* ones.
