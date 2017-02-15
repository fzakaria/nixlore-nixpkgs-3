From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add optional pam_kwallet5 integration
Date: Wed, 15 Feb 2017 18:58:54 +0000
Message-ID: <22813.rc101355121@nixpkgs.nixlore.dev>
In-Reply-To: <22813.patch.463e90273fba@nixpkgs.nixlore.dev>
References: <22813@nixpkgs.nixlore.dev> <22813.patch.463e90273fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22813#discussion_r101355121
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -212,6 +212,15 @@ let
>          '';
>        };
>  
> +      enableKwallet = mkOption {

From the name of this option, it would seem necessary to enable it to use kwallet at all, which is not true. The description does not contradict that interpretation. Please either change the name or mention this in the description.
