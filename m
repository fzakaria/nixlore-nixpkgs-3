From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backports misc. fixes for the new ofborg eval time checks
Date: Fri, 19 Oct 2018 16:28:35 +0000
Message-ID: <48692.rc226706703@nixpkgs.nixlore.dev>
In-Reply-To: <48692.rc226552733@nixpkgs.nixlore.dev>
References: <48692@nixpkgs.nixlore.dev> <48692.rc226552733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48692#discussion_r226706703
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21963,11 +21962,6 @@ with pkgs;
>      callPackage ../applications/networking/cluster/terraform-providers {}
>    );
>  
> -  terraform-provider-libvirt = callPackage ../applications/networking/cluster/terraform-provider-libvirt {};
> -
> -  terraform-provider-ibm = callPackage ../applications/networking/cluster/terraform-provider-ibm {};
> -
> -

Hmm, overlooked when asking @ryantm 

This is verbatim from the cherry-picked commit.

They are in `terraform-providers` as `ibm` and `libvirt`; both already had an alias in `aliases.nix` as of `release-18.09` right now.
