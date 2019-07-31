From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: fix native messaging manifest path
Date: Wed, 31 Jul 2019 12:43:52 +0000
Message-ID: <65488.rc309197764@nixpkgs.nixlore.dev>
In-Reply-To: <65488.patch.c73ff37cd560@nixpkgs.nixlore.dev>
References: <65488@nixpkgs.nixlore.dev> <65488.patch.c73ff37cd560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65488#discussion_r309197764
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passff-host/default.nix b/pkgs/tools/security/passff-host/default.nix
> @@ -1,27 +1,41 @@
> [...]
>    buildInputs = [ python3 ];
> +  makeFlags = [ "VERSION=${version}" ];
>  
>    patchPhase = ''
>      sed -i 's#COMMAND = "pass"#COMMAND = "${pass}/bin/pass"#' src/passff.py
>    '';
>  
> +  nativeMessagingPaths = [

May seen rather nitpicky, but can we have the equivalent to this in `installPhase` as bash?
