From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Sun, 12 May 2019 23:43:10 +0000
Message-ID: <61114.rc283160508@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r283160508
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/test.nix b/pkgs/development/ruby-modules/with-packages/test.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  gemTests = (builtins.mapAttrs (name: gem:
> +    ''
> +      require "${name}"
> +    ''
> +  ) pkgs.ruby.gems) // {
> +    actioncable = "require 'action_cable'";
> +    actionmailer = "require 'action_mailer'";

Is this a list of gems with paths that don’t match their names? If so, since there are so many, I think we should drop the `require “${name}”` case and just list them all.
