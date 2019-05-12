From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Sun, 12 May 2019 23:41:19 +0000
Message-ID: <61114.rc283160425@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r283160425
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/default.nix b/pkgs/development/ruby-modules/with-packages/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +              --set GEM_HOME ${gemEnv}/${ruby.gemPath} \
> +              --set GEM_PATH ${gemEnv}/${ruby.gemPath}
> +          done
> +        '';
> +      };
> +    in buildEnv {
> +      name = "${ruby.name}-with-packages";
> +      paths = [ wrappedRuby ] ++ selected;

Will this mask other paths in Ruby that might be desirable if it were included, for example, in `environment.systemPackages`?
