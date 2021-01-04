From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:59:48 +0000
Message-ID: <85827.rc551087242@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc551080995@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc551080995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551087242
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    lib.mapAttrsToList makeInvocation solutions;
> +
> +  self = (stdenv.mkDerivation ((removeAttrs attrs [ "solutions" ])
> +    // {
> +    inherit pname version src;
> +    buildInputs = [ resholve ];
> +
> +    #LOGLEVEL="INFO";

Intentional breadcrumb to make it obvious how Nix user can get extra debug context out of the piñata. I've added a comment making this clearer local.
