From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 13:52:24 +0000
Message-ID: <46834.rc218440630@nixpkgs.nixlore.dev>
In-Reply-To: <46834.patch.b80c9ce4a962@nixpkgs.nixlore.dev>
References: <46834@nixpkgs.nixlore.dev> <46834.patch.b80c9ce4a962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46834#discussion_r218440630
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -125,6 +126,20 @@ let
>  
>        '';
>  
> +  remediate_outputs_to_unknown = attrs: let
> +      expected_outputs = (attrs.meta or {}).outputsToInstall or [];

Suggest `attrs.meta.outputsToInstall or []` instead. It will only fail if attrs isn't an attrset or undefined (I think?), and the existing version will as well.
