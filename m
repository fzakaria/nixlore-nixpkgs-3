From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Wed, 06 Mar 2019 16:58:39 +0000
Message-ID: <56789.rc263038076@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262428599@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262428599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263038076
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -272,11 +272,30 @@ in
>    ###### implementation
>    config = mkMerge [
>  
> -    (mkIf cfg.enable {
> +    (mkIf cfg.enable (let
> +      apiserverPaths = [

Moved the remaining path units and usage in https://github.com/NixOS/nixpkgs/pull/56789/commits/ff382c18c8f8e3eba1fc3ff331b7146bcb3af674
