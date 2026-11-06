From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 06 Nov 2026 10:46:11 +0000
Message-ID: <579760.rc4491591501@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4491591501
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106104611.MakqN9iYaVQkmPavZtK5tFHRKYozMYr4XDvwgA50R0c@z>

> diff --git a/nixos/modules/system/service/systemd/identity.nix b/nixos/modules/system/service/systemd/identity.nix
> @@ -0,0 +1,231 @@
> [...]
> +          else if refIdentity != null then
> +            refIdentity.gids
> +          else
> +            [ ];
> +      };
> +    in
> +    {
> +      _class = "service";

I am not too sure to leave this as a `_class = "service";`, because there might be use-cases outside of just running it as a service. But I think this would be great to discuss in the next meeting. Which is today, because we missed the last one.
