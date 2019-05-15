From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Wed, 15 May 2019 08:49:24 +0000
Message-ID: <61114.rc284149045@nixpkgs.nixlore.dev>
In-Reply-To: <61114.rc283160446@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.rc283160446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r284149045
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/test.nix b/pkgs/development/ruby-modules/with-packages/test.nix
> @@ -0,0 +1,94 @@
> [...]
> +  lib = pkgs.lib;
> +  stdenv = pkgs.stdenv;
> +
> +  rubyVersions = with pkgs; [
> +    # ruby_2_4
> +    ruby_2_5
> +    # ruby_2_6
> +  ];

I still run this test manually, so I left it at this for a faster turnaround. 2.4 and 2.5 behave identical, so running 2.4 every time I changed something was a waste of time. But 2.6 has several failures due to the bug in rubygems. Once that is fixed I can uncomment them all, given that I'll only run this once more.

It would be nice to also run those tests via hydra, but I'm unsure how to best expose it.
