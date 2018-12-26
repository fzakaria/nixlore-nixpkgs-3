From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_2_6: init at 2.6.0
Date: Wed, 26 Dec 2018 08:59:40 +0000
Message-ID: <52860.rc243964841@nixpkgs.nixlore.dev>
In-Reply-To: <52860.patch.7d141ec3269d@nixpkgs.nixlore.dev>
References: <52860@nixpkgs.nixlore.dev> <52860.patch.7d141ec3269d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52860#discussion_r243964841
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
> @@ -16,4 +16,6 @@ rec {
>      "${patchSet}/patches/ruby/2.5/head/railsexpress/02-improve-gc-stats.patch"
>      "${patchSet}/patches/ruby/2.5/head/railsexpress/03-more-detailed-stacktrace.patch"
>    ];
> +  "2.6.0" = ops useRailsExpress [
> +  ];

Presumably this is here because Rails express patches aren’t available yet? If that’s the case, could we have a comment to that effect explaining the empty code?
