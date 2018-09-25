From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: update deps for 2.1.2
Date: Tue, 25 Sep 2018 07:22:32 +0000
Message-ID: <43620.rc220082150@nixpkgs.nixlore.dev>
In-Reply-To: <43620.rc219435538@nixpkgs.nixlore.dev>
References: <43620@nixpkgs.nixlore.dev> <43620.rc219435538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43620#discussion_r220082150
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -1,6 +1,10 @@
>  { lib, fetchurl, buildRubyGem, bundlerEnv, ruby, libarchive }:
>  
>  let
> +  # NOTE: bumping the version and updating the hash is insufficient;
> +  # you must copy a fresh Gemfile.lock from the vagrant source,
> +  # and use bundix to generate a new gemset.nix.
> +  # Do not change the existing Gemfile.

@alyssais great question, I didn't realize this had changed! I made #47310 to change it back (and possibly find out why it was changed).
