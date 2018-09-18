From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 14:00:52 +0000
Message-ID: <46834.rc218444167@nixpkgs.nixlore.dev>
In-Reply-To: <46834.rc218440630@nixpkgs.nixlore.dev>
References: <46834@nixpkgs.nixlore.dev> <46834.rc218440630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46834#discussion_r218444167
X-GitHub-Login: edolstra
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

Please use camelCase, i.e. `remediateOutputsToUnknown, `expectedOutputs`, and `brokenOutputs`.
