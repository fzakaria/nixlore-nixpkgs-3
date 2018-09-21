From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: update deps for 2.1.2
Date: Fri, 21 Sep 2018 09:22:10 +0000
Message-ID: <43620.rc219435538@nixpkgs.nixlore.dev>
In-Reply-To: <43620.patch.982f9d86162c@nixpkgs.nixlore.dev>
References: <43620@nixpkgs.nixlore.dev> <43620.patch.982f9d86162c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43620#discussion_r219435538
X-GitHub-Login: alyssais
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

@aneeshusa I was just looking into updating Vagrant again and saw this comment. What's the reason for not changing the existing Gemfile? It references an old version of Vagrant now, but presumably that was current at the time. Is there a reason that shouldn't be changed?
