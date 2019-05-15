From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Wed, 15 May 2019 08:47:11 +0000
Message-ID: <61114.rc284148088@nixpkgs.nixlore.dev>
In-Reply-To: <61114.rc283160425@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.rc283160425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r284148088
X-GitHub-Login: manveru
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

It will most likely cause conflicts, since both are at default priority. So if you put both `ruby` and `ruby.withPackages` in there, it will conflict. I don't think that's a problem, because otherwise they're not usable anyway if the interpreter can't find them.
