From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 22:05:12 +0000
Message-ID: <601808.rc4983848831@nixpkgs.nixlore.dev>
In-Reply-To: <601808.rc4983259114@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.rc4983259114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983848831
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nodes.machine = {
> +    services.rayfish = {
> +      enable = true;
> +      openFirewall = true;
> +    };
> +  };
> +
> +  testScript = ''

Done in e2e01861a84c

Added a two-node mesh SSH whitelist/blacklist test which verifies SSH is blocked when off, rejected at auth when enabled without an allow rule, permits non-root meshtest while denying root under default allow, and denies again after deny
