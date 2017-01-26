From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 11:37:59 +0000
Message-ID: <16654.rc97976794@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97976794
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/default.nix b/nixos/modules/security/permissions-wrappers/default.nix
> @@ -0,0 +1,198 @@
> [...]
> +  ###### implementation
> +  
> +  config = {
> +
> +    # Make sure our setcap-wrapper dir exports to the PATH env
> +    # variable when initializing the shell
> +    environment.extraInit = ''
> +    # The permissions wrappers override other bin directories.

nit: we usually indent by two when in `''` blocks
