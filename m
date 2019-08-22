From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 14.4.2269 -> 14.5.1691
Date: Thu, 22 Aug 2019 20:31:09 +0000
Message-ID: <67244.rc316872331@nixpkgs.nixlore.dev>
In-Reply-To: <67244.patch.1fc1fe7e6ad8@nixpkgs.nixlore.dev>
References: <67244@nixpkgs.nixlore.dev> <67244.patch.1fc1fe7e6ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67244#discussion_r316872331
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -1,21 +1,24 @@
> [...]
>  
>    unpackPhase = ''
>      ar x $src
>      tar xf data.tar.*
>    '';
>  
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapQtAppsHook ];

This hook gets added automatically to `nativeBuildInputs`
