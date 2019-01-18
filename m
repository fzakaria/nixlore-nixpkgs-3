From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 9 -> 13.2.1
Date: Fri, 18 Jan 2019 09:50:51 +0000
Message-ID: <38964.rc248982323@nixpkgs.nixlore.dev>
In-Reply-To: <38964.patch.88098b14d4d5@nixpkgs.nixlore.dev>
References: <38964@nixpkgs.nixlore.dev> <38964.patch.88098b14d4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38964#discussion_r248982323
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,31 +1,31 @@
> [...]
>    };
> -  unpackPhase = "true";
>  
> -  buildInputs = [ unzip ];
> -  
> -  # Could use some more love
> -  # Maybe we can also preconfigure locations for vlc and the others.
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
