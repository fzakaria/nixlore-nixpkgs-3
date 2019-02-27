From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Wed, 27 Feb 2019 14:37:40 +0000
Message-ID: <55636.rc260777244@nixpkgs.nixlore.dev>
In-Reply-To: <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev> <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#discussion_r260777244
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -197,36 +193,65 @@ let
>        }
>      ) args; in self;
>  
> -in {
> -  ruby_2_3 = generic {
> -    version = rubyVersion "2" "3" "8" "";
> +in rec {
> +  mkRuby = { version ? null, versionNrs ? null, versionStr ? null, ... } @ args:

Could also add some documentation to `doc/languages-frameworks/ruby.xml` about this function?
