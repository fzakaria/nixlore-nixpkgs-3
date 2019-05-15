From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Wed, 15 May 2019 09:01:32 +0000
Message-ID: <61114.rc284154323@nixpkgs.nixlore.dev>
In-Reply-To: <61114.rc283160508@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.rc283160508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r284154323
X-GitHub-Login: manveru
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

I'd rather not list them all, since it's 194 gems, and the exceptions are just 41 of them. But I'll use arrays of require names to make it easier to read :)
