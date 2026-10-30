From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 30 Oct 2026 15:14:44 +0000
Message-ID: <579760.rc4425190487@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4425190487
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030151444.MkKkpjKxDDOFj-nX45N4op_Ibke0bQMvy4djP9WaJr0@z>

> diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
> @@ -102,7 +182,456 @@ let
> [...]
> +  # Validate the identity interface in diverse scenarios: the portable
> +  # interface plus ./identity.nix, without NixOS, to check the resolution
> +  # rules directly.
> +  scenarioChecks =
> +    map
> +      (c: {
> +        name = c.name;
> +        holds = (builtins.tryEval c.v).success && c.v;

room for improvement on legibility as to what a `c.v` might be (in addition to roberth's comment on `tryEval`)
