From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Sat, 12 Oct 2019 09:14:58 +0000
Message-ID: <67507.rc334228880@nixpkgs.nixlore.dev>
In-Reply-To: <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r334228880
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,460 @@
> [...]
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = "/etc/3proxy.conf";
> +      description = ''
> +        Ignore all other 3proxy options and load configuration from this file.
> +      '';
> +    };
> +    users = mkOption {

I don't like options like this because it promotes bad user behavior and serves as more examples to other nixos developers on why it is ok to store secrets in the nix store (hint: it is not).

You have a `usersFile` option which covers the required functionality in a relatively simple way. What I'm suggesting is that you remove the `users` option in favor of `usersFile`. People who are entirely insistent on storing secrets in the nix store (or just want to quickly test with dummy data) are still free to write out something like:
```
services._3proxy.usersFile = pkgs.writeText ''
  user aanderse:CL:test
'';
```

I want to make it very clear this is just my opinion and not required in order to have this PR merged.
