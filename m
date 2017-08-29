From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Tue, 29 Aug 2017 08:06:30 +0000
Message-ID: <28428.rc135720344@nixpkgs.nixlore.dev>
In-Reply-To: <28428.patch.bcdc77a73735@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.patch.bcdc77a73735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r135720344
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3093,6 +3086,17 @@ in {
>  
>    colorama = callPackage ../development/python-modules/colorama { };
>  
> +  # Needed by awscli and awsebcli.
> +  colorama_3_7 = self.colorama.overrideAttrs (oldAttrs: rec {

overridePythonAttrs
