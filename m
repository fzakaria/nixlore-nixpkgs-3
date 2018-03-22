From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Thu, 22 Mar 2018 09:33:36 +0000
Message-ID: <37608.rc176354546@nixpkgs.nixlore.dev>
In-Reply-To: <37608.patch.e215aef44365@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev> <37608.patch.e215aef44365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#discussion_r176354546
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -88,7 +92,7 @@ let
>  
>      hardeningDisable = [ "all" ];
>  
> -    bazelFlags = [ "--config=opt" ]
> +    bazelFlags = [ "--config=opt" "--config=monolithic" ]

Please leave a comment on why is this necessary; let's make it optional for Darwin to avoid static dependencies as much as possible.
