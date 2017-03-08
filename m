From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keras: depend on tensorflow
Date: Wed, 08 Mar 2017 09:55:43 +0000
Message-ID: <23595.rc104881481@nixpkgs.nixlore.dev>
In-Reply-To: <23595.patch.987fce98b77a@nixpkgs.nixlore.dev>
References: <23595@nixpkgs.nixlore.dev> <23595.patch.987fce98b77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23595#discussion_r104881481
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -7,10 +7,13 @@
> [...]
>  , Theano
> +, tensorflow ? null
> +, tensorflowWithCuda ? null
>  , pyyaml
>  }:
>  
> -buildPythonPackage rec {
> +let tf = if tensorflowWithCuda != null then tensorflowWithCuda else tensorflow;

so we won't need this anymore
