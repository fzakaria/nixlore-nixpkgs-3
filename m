From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Mon, 07 Oct 2019 22:58:37 +0000
Message-ID: <70535.rc332273449@nixpkgs.nixlore.dev>
In-Reply-To: <70535.rc331808421@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.rc331808421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r332273449
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -27,6 +37,7 @@ let
>          homepage = "https://geant4.web.cern.ch/support/download";
>          license = licenses.g4sl;
>          platforms = platforms.all;
> +        inherit priority;

It makes it so that the files that are named the same between the packages do not conflict.  Global default value is 5.   0 is highest priority.
