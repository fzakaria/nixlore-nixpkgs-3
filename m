From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Wed, 22 Nov 2017 18:54:29 +0000
Message-ID: <31346.rc152651852@nixpkgs.nixlore.dev>
In-Reply-To: <31346.patch.863c2908f2a8@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.patch.863c2908f2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r152651852
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19014,6 +19014,10 @@ with pkgs;
>  
>    megam = callPackage ../applications/science/misc/megam { };
>  
> +  ns-3 = callPackage ../development/libraries/science/networking/ns3 {
> +    python=python3;

Is Python 3 required? If so, make the parameter `python3` instead of `python`. is it compatible with 2 and 3? Then just use `python`.
