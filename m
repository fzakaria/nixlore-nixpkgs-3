From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 30 Oct 2026 15:25:38 +0000
Message-ID: <579760.rc4425302943@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4425302943
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030152538.Co7G0sey5Oxo_G-i5g8ucN5F0iKnz7sEye1Egun7hnM@z>

> diff --git a/lib/services/identity.nix b/lib/services/identity.nix
> @@ -0,0 +1,147 @@
> [...]
> +    Any modular service configuration is a valid value: the built-in
> +    `absoluteServicePath` option serves as the tag that identifies it as one.
> +    This is the same idiom as nixops4's resource reference type, which checks
> +    for its `absoluteMemberPath` option.
> +  */
> +  modularService = lib.mkOptionType {
> +    name = "modular-service";
> +    description = "modular service reference";

what is so special about modular services in nixpkgs such that it introduces the need for such references?
