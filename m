From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Fri, 10 Feb 2017 18:49:33 +0000
Message-ID: <22586.rc100598834@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc100583461@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc100583461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100598834
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -493,6 +511,80 @@ in
>          '';
>      };
>  
> +    networking.firewall.extraAllowed = mkOption {
> +      type = types.listOf (types.submodule { options = {
> +        sourceAddress = mkOption {
> +          type = types.nullOr types.string;

`string` has merge semantics that may differ from what you expect. If two modules declare values for an option `foo`, the final value is the concatenation of the two values, so if module A sets it to "foo" and B sets it to "bar" it'd end up as "foobar" in the final config object.
