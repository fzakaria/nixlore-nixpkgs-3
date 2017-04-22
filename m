From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm@0.9.6.1 -> 0.9.8.4, include built glm.pc
Date: Sat, 22 Apr 2017 23:04:54 +0000
Message-ID: <24129.rc112820865@nixpkgs.nixlore.dev>
In-Reply-To: <24129.patch.a40d752044fd@nixpkgs.nixlore.dev>
References: <24129@nixpkgs.nixlore.dev> <24129.patch.a40d752044fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24129#discussion_r112820865
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
> @@ -1,18 +1,29 @@
> [...]
>    };
>  
> -  buildInputs = [ unzip ];
> +  buildInputs = [ unzip cmake ];
>  
>    outputs = [ "out" "doc" ];
>  
> +  phases = [ "unpackPhase" "buildPhase" "installPhase" ];

Is there a particular reason why it is necessary to explictly set `phases` here?
