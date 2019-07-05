From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 02:32:16 +0000
Message-ID: <64319.rc300524765@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300513505@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300513505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300524765
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23051,6 +23051,8 @@ in
>  
>    ns-3 = callPackage ../development/libraries/science/networking/ns3 { };
>  
> +  cling = callPackage ../applications/science/misc/root/cling.nix { };

I'm not sure about the right place. I guess Cling is more general-purpose than ROOT itself. What do you think of putting it in `pkgs/development/interpreters/cling/cling.nix` ?
